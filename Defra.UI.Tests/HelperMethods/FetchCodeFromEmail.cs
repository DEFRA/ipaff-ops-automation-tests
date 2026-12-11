using System.Diagnostics;
using System.Net;
using System.Text.Json;
using System.Text.RegularExpressions;
using Defra.UI.Framework.Object;
using Reqnroll;

namespace Defra.UI.Tests.HelperMethods
{
    public interface IFetchCodeFromEmail
    {
        string DomainName { get; }
        Task<string> GetCodeFromEmail(string inboxIdToReadCode);
    }

    public class FetchCodeFromEmail : IFetchCodeFromEmail
    {
        private static readonly TimeSpan Timeout = TimeSpan.FromSeconds(90);
        private static readonly TimeSpan PollInterval = TimeSpan.FromSeconds(3);

        private const string ApiToken = "33805b1795e14f1c9af8272c25684f49";
        private static readonly HttpClient HttpClient = CreateHttpClient();

        public string DomainName { get; } = "team707045.testinator.com";

        public FetchCodeFromEmail(ScenarioContext scenarioContext)
        {
        }

        public async Task<string> GetCodeFromEmail(string inboxIdToReadCode)
        {
            var stopwatch = Stopwatch.StartNew();
            while (stopwatch.Elapsed < Timeout)
            {
                try
                {
                    var inboxPath = $"domains/{Uri.EscapeDataString(DomainName)}/inboxes/{Uri.EscapeDataString(inboxIdToReadCode)}";
                    using var inboxDoc = await GetJsonAsync($"{inboxPath}?skip=0&limit=10&sort=descending");

                    if (inboxDoc.RootElement.TryGetProperty("msgs", out var messages))
                    {
                        foreach (var message in messages.EnumerateArray())
                        {
                            var messageId = message.GetProperty("id").GetString();
                            using var messageDoc = await GetJsonAsync($"{inboxPath}/messages/{Uri.EscapeDataString(messageId!)}");

                            if (!messageDoc.RootElement.TryGetProperty("parts", out var parts))
                                continue;

                            foreach (var part in parts.EnumerateArray())
                            {
                                var body = part.TryGetProperty("body", out var b) ? b.GetString() : null;
                                var code = ExtractCode(body);
                                if (!string.IsNullOrEmpty(code))
                                    return code;
                            }
                        }
                    }
                }
                catch (Exception ex)
                {
                    Logger.LogMessage("While trying to read the message from Inbox... " + ex.Message);
                }

                await Task.Delay(PollInterval);
            }

            throw new TimeoutException($"No confirmation code was received for {inboxIdToReadCode}@{DomainName} within {Timeout.TotalSeconds} seconds.");
        }

        private static HttpClient CreateHttpClient()
        {
            var client = new HttpClient { BaseAddress = new Uri("https://api.mailinator.com/api/v2/") };
            client.DefaultRequestHeaders.TryAddWithoutValidation("Authorization", ApiToken);
            return client;
        }

        private static async Task<JsonDocument> GetJsonAsync(string relativeUrl)
        {
            using var response = await HttpClient.GetAsync(relativeUrl);
            response.EnsureSuccessStatusCode();
            await using var stream = await response.Content.ReadAsStreamAsync();
            return await JsonDocument.ParseAsync(stream);
        }

        private static string ExtractCode(string? rawBody)
        {
            if (string.IsNullOrEmpty(rawBody))
                return string.Empty;

            const string startMarker = "Your confirmation code is:";
            const string endMarker = "This code will expire";

            var body = WebUtility.HtmlDecode(Regex.Replace(rawBody, "<[^>]+>", " "));
            var start = body.IndexOf(startMarker, StringComparison.OrdinalIgnoreCase);
            if (start < 0)
                return string.Empty;

            start += startMarker.Length;
            var end = body.IndexOf(endMarker, start, StringComparison.OrdinalIgnoreCase);
            return end > start ? Regex.Replace(body[start..end], @"\s+", string.Empty) : string.Empty;
        }
    }
}
