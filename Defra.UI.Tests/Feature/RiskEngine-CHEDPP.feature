@RiskEngine @RiskEngine-CHEDPP
Feature: Risk Engine CHEDPP

Bulk upload, Update and Test rules with end-to-end validation for a CHEDPP notification

@SPS-9414 @BulkUpload
Scenario: Bulk upload initial load for CHEDPP - SPS-9414
	# ---------- Iteration 1: Start ----------
	# Upload the rules
	Given that I navigate to the Risk Engine application
	When I have provided the Risk Engine admin credentials and signed in
	Then the Risk Engine Home page should be displayed
	When the user clicks the 'Reports' link from the Risk Engine header menu
	Then the Risk Engine Reports page should be displayed
	When the user clicks the CHED-PP reports link
	Then the CHED-PP reports page should be displayed
	When the user clicks the PHSI imports commodity rules report link
	Then the View all PHSI (Import) Commodity Rules report page should be displayed
	When the user scrolls to the bottom of the View all PHSI (Import) Commodity Rules report page
	Then the count of PHSI import commodity rules is recorded as 'InitialRuleCount'
	When the user clicks the 'CHED-PP' link from the Risk Engine header menu
	Then the CHED-PP imports and exports page should be displayed
	When the user clicks the Bulk upload commodity rules link
	Then the Upload multiple commodity rules using a CSV file page should be displayed
	When the user clicks the Choose file button
	And the user navigates to and selects the bulk upload file 'SPS-8806_CHED-PP_BulkUploadRules.csv'
	Then the selected file name is displayed next to the Choose file button
	When the user clicks the Upload button on the bulk upload page
	Then the Check your file processing status page should be displayed
	When the user clicks the 'view the processing status of your file here' link
	Then the Submit multiple commodity rules using a CSV file page is displayed with the first record status 'Ready to submit'
	When the user clicks the Confirm and submit link for the first record in the list
	Then the 'Are the commodity rule changes correct?' page is displayed with the following upload details
		| Field                          | Value    |
		| CHED file type                 | CHED-PP  |
		| Replace existing rules?        | No       |
		| Incoming rules                 | 5        |
		| Existing rule IDs to be deleted| 0        |
		| Number of rules to be updated  | 0        |
		| Incoming rules to be added     | 5        |
	And the 'Are the commodity rule changes correct?' page should show Existing rules equal to 'InitialRuleCount'
	And the 'Are the commodity rule changes correct?' page should show Total rules 5 more than 'InitialRuleCount'
	When the user selects the 'Yes, submit changes to the risk engine' radio option
	And the user clicks the Submit button on the rule changes page
	Then the Uploading rule changes to the risk engine page should be displayed
	When the user clicks the Check file status link
	Then the Submit multiple commodity rules using a CSV file page is displayed with the first record status 'Completed'
	When the user clicks the View summary link for the first record in the list
	Then the CSV file details and status page is displayed with the following upload details
		| Field                          | Value    |
		| CHED file type                 | CHED-PP  |
		| Replace existing rules?        | No       |
		| Incoming rules                 | 5        |
		| Existing rule IDs to be deleted| 0        |
		| Number of rules to be updated  | 0        |
		| Incoming rules to be added     | 5        |	
	And the CSV file details and status page should show Existing rules equal to 'InitialRuleCount'
	And the CSV file details and status page should show Total rules 5 more than 'InitialRuleCount'
	When the user clicks the PHSI reporting link at the bottom of the summary page
	Then the View all PHSI (Import) Commodity Rules report page should be displayed in a new browser tab
	When the user scrolls to the bottom of the View all PHSI (Import) Commodity Rules report page
	Then the count of PHSI import commodity rules should be 5 more than 'InitialRuleCount'
	And the count of PHSI import commodity rules is recorded as 'FinalRuleCount'
	When the user enters '07020099' in the PHSI import commodity rules search field
	And the user sorts the PHSI import commodity rules table by Id descending
	Then the top PHSI import commodity rule row should match the following details
		| Field                  | Value    |
		| Description            | Other    |
		| Commodity code         | 07020099 |
		| Name                   |          |
		| Eppo                   |          |
		| Intended Use           | None     |
		| Type                   | None     |
		| Woody/Non-woody?       | None     |
		| Indoor use/Outdoor use?| None     |
		| Rate %                 | 25       |
		| Previous rate %        | 0        |
		| Permanent              | Yes      |
		| Start date             |          |
		| End date               |          |
		| Countries              | Djibouti |
		| Country groups         | None     |
		| Country exceptions     | None     |
		| Document check aligned | No       |
		| Reason                 | Reason 1 |
	And the user records the Id of the top PHSI import commodity rule row as 'Iteration_1_RuleId'
	# Submit a matching CHED-PP notification in IPAFFS (Djibouti / 0702009907)
	When I navigate to the IPAFF application
	Then I should see type of Gateway login page
	And I have selected "Sign in with Government Gateway" as login type
	When I click Continue button from How do you want to sign in page
	Then I should redirected to the IPAFF Sign in using Government Gateway page
	When I have provided the IPAFF Trader credentials and signin
	Then the user should be logged into Notification page
	When the user clicks Create a new notification
	Then the About the consignment/What are you importing? page should be displayed with radio buttons
	When the user chooses 'Plants, plant products and other objects' option
	And the user clicks Save and continue
	Then the Origin of the plants plant product or other objects page should be displayed
	When the user chooses "Djibouti" from the dropdown for Country of origin
	And the user clicks Save and continue
	Then the Origin of the import page should be displayed, showing "Djibouti" as the Country of origin and Country from where consigned
	When the user clicks Save and continue
	Then Description of the goods How do you want to add your commodity details page should be displayed
	When the user selects 'Manual entry' option to add commodity details
	And the user clicks Save and continue
	Then the Description of the goods/Commodity page should be displayed
	When the user clicks Commodity code search tab
	And the user searches for the commodity code '0702009907'
	Then the CHED PP commodity details should be populated '0702009907' 'Cherry tomatoes'
	When the user selects EPPO code 'LYPSS' checkbox
	And the user clicks Save and continue
	Then the Description of the goods Variety and class of commodity should be displayed
	When the user select 'Class I' class of EPPO code 'LYPSS'
	And the user selects 'Other than Solanum lycopersicum' variety of EPPO code 'LYPSS'
	And the user clicks Save and continue
	Then the selected commodity 'Cherry tomatoes' should be displayed with Commodity code '0702009907' and Genus 'Lycopersicon sp.' and EPPO code 'LYPSS' and Class 'Class I' and Variety 'Other than Solanum lycopersicum'
	When the user clicks Save and continue
	Then What is the main reason for importing the consignment? page should be displayed
	When The user selects 'Internal market' radio option
	And the user clicks Save and continue
	Then the Notification Hub page should be displayed
	When the user clicks the Commodity hyperlink
	Then the Description of the goods/Commodity page should be displayed
	When the user selects the check box for the commodity code '0702009907'
	And the user populates Number of packages as '10' for CHED PP commodity
	And the user selects type of package as 'Box' for CHED PP commodity
	And the user populates Quantity as '10' for CHED PP commodity
	And the user selects Quantity type as 'Kilograms' for CHED PP commodity
	And the user populates Net weight as '100' for CHED PP commodity
	And the user clicks Apply Button
	And the user clicks Save and continue
	Then the Additional details page should be displayed
	When the user enters the total gross weight '110'
	And the user clicks Save and continue
	Then Transport to the Border Control Post (BCP) page should be dislayed
	When the user populates the transport to the BCP details 'Heathrow Airport - GBLHR4PP' 'Eurobip' 'Road vehicle' 'YY10 KTP' 'No' 'Doc23456'
	And the user clicks Save and continue
	Then the Goods movement services page should be displayed
	When the user selects "No" for Are you using the Common Transit Convention (CTC)?
	And the user selects 'No' for Will the transport use the Goods Vehicle Movement Service (GVMS)?
	And the user clicks Save and continue
	Then the Contact details page should be displayed, pre-populated with the user's details
	When the user clicks Save and continue
	Then the Nominated contacts page should be displayed
	When the user clicks Save and continue
	Then the Accompanying documents page should be displayed
	When the user selects Document type 'Phytosanitary certificate'
	And the user enters Document reference 'PHYTOCERT123'
	And the user enters date of issue from last week
	And the user clicks on Add attachment link
	And the user uploads the document 'IPAFFS Test Document' in the format '.docx'
	Then the document 'IPAFFS Test Document' '.docx' is uploaded successfully
	When the user clicks Save and continue
	Then Importer, Packer, Delivery address and Consignor page should be displayed
	When the user verifies Importer details 'IPAFFS IDM Test' is pre-filled
	And the user clicks Add a delivery address link
	Then Search for an existing delivery address page should be displayed
	When the user selects one of the displayed delivery address "DEFRA"
	Then the chosen delivery address "DEFRA" should be displayed on the Traders page
	When the user clicks Add a consignor or exporter
	Then the Search for an existing consignor or exporter page should be displayed
	When the user selects a consignor or exporter "DEFRA"
	Then the chosen consignor or exporter should be displayed
	When the user clicks Save and continue
	Then the Review your notification page should be displayed
	When the user clicks Save and continue
	Then the Declaration page should be displayed
	When the user ticks the checkbox to declare that the information is true and correct
	And the user clicks Submit notification
	Then the Confirmation page should be displayed with the initial risk assessment
	And the user records the CHED Reference for 'Iteration_1'
	# Validate via Risk Decision Report
	When I navigate to the Risk Engine application
	Then the Risk Engine Home page should be displayed
	When the user clicks the 'Reports' link from the Risk Engine header menu
	Then the Risk Engine Reports page should be displayed
	When the user clicks the CHED-PP reports link
	Then the CHED-PP reports page should be displayed
	When the user clicks the Risk decision report link
	Then the Risk decision report page should be displayed
	When the user enters the recorded CHED Reference for 'Iteration_1' in the Risk decision search box and clicks Search
	Then the Risk decision report returns one matching record
	When the user clicks the Expand button for the CHED Reference of 'Iteration_1'
	And the user clicks the Requests details link
	Then the Requests section is expanded with details from IPAFFS
	When the user clicks the Decision details link
	Then the Decision section contains a DecisionRule matching the recorded 'Iteration_1_RuleId' with the following values
		| Field          | Value         |
		| RuleType       | CommodityRule |
		| RegulatorType  | PHSIImport    |
		| Rate           | 25            |
		| Total          | 1             |
		| Triggered      | 1             |
		| IsTriggered    | true          |
	# Update bulk-update CSV with the new rule Id for commodity 07020099
	When the user updates the bulk update CSV 'SPS-8834_CHED-PP_BulkUploadRules_UpdatedRules.csv' setting the Id for commodity code '07020099' to the recorded 'Iteration_1_RuleId'
	Then the bulk update CSV row for commodity code '07020099' should contain the recorded 'Iteration_1_RuleId'
	And 'Iteration_1' is complete
	# ---------- Iteration 1: Complete ----------
	# ---------- Iteration 2: Start ----------
	# Locate and record the new rule for commodity 12099130
	When the user clicks the 'Reports' link from the Risk Engine header menu
	Then the Risk Engine Reports page should be displayed
	When the user clicks the CHED-PP reports link
	Then the CHED-PP reports page should be displayed
	When the user clicks the PHSI imports commodity rules report link
	Then the View all PHSI (Import) Commodity Rules report page should be displayed
	When the user enters '12099130' in the PHSI import commodity rules search field
	And the user sorts the PHSI import commodity rules table by Id descending
	Then the top PHSI import commodity rule row should match the following details
		| Field                  | Value                                                           |
		| Description            | Salad beet seed or beetroot seed (Beta vulgaris var. conditiva) |
		| Commodity code         | 12099130                                                        |
		| Name                   | Beta sp.                                                        |
		| Eppo                   | BEASS                                                           |
		| Intended Use           | Not Test/Trial                                                  |
		| Type                   | Seed                                                            |
		| Woody/Non-woody?       | None                                                            |
		| Indoor use/Outdoor use?| None                                                            |
		| Rate %                 | 1                                                               |
		| Previous rate %        | 0                                                               |
		| Permanent              | No                                                              |
		| Start date             |                                                                 |
		| End date               | 01/01/2027                                                      |
		| Countries              | None                                                            |
		| Country groups         | EU Member States                                                |
		| Country exceptions     | None                                                            |
		| Document check aligned | Yes                                                             |
		| Reason                 |                                                                 |
	And the user records the Id of the top PHSI import commodity rule row as 'Iteration_2_RuleId'
	# Submit TWO matching CHED-PP notifications in IPAFFS (Italy / 12099130)
	When I navigate to the IPAFF application
	Then the Your import notifications page is displayed
	# --- APP-A ---
	When the user clicks Create a new notification
	Then the About the consignment/What are you importing? page should be displayed with radio buttons
	When the user chooses 'Plants, plant products and other objects' option
	And the user clicks Save and continue
	Then the Origin of the plants plant product or other objects page should be displayed
	When the user chooses "Italy" from the dropdown for Country of origin
	And the user clicks Save and continue
	Then the Origin of the import page should be displayed, showing "Italy" as the Country of origin and Country from where consigned
	When the user clicks Save and continue
	Then Description of the goods How do you want to add your commodity details page should be displayed
	When the user selects 'Manual entry' option to add commodity details
	And the user clicks Save and continue
	Then the Description of the goods/Commodity page should be displayed
	When the user clicks Commodity code search tab
	And the user searches for the commodity code '12099130'
	Then the CHED PP commodity details should be populated '12099130' 'Salad beet seed or beetroot seed (Beta vulgaris var. conditiva)'
	When the user selects EPPO code 'BEASS' checkbox
	And the user clicks Save and continue
	Then What is the main reason for importing the consignment? page should be displayed
	When The user selects 'Internal market' radio option
	And the user clicks Save and continue
	Then the Notification Hub page should be displayed
	When the user clicks the Commodity hyperlink
	Then the Description of the goods/Commodity page should be displayed
	When the user selects the check box for the commodity code '12099130'
	And the user populates Number of packages as '10' for CHED PP commodity
	And the user selects type of package as 'Box' for CHED PP commodity
	And the user populates Quantity as '10' for CHED PP commodity
	And the user selects Quantity type as 'Kilograms' for CHED PP commodity
	And the user populates Net weight as '100' for CHED PP commodity
	And the user clicks Apply Button
	And the user clicks Save and continue
	Then the Additional details page should be displayed
	When the user enters the total gross weight '110'
	And the user clicks Save and continue
	Then Transport to the Border Control Post (BCP) page should be dislayed
	When the user populates the transport to the BCP details 'Heathrow Airport - GBLHR4PP' 'Eurobip' 'Road vehicle' 'YY10 KTP' 'No' 'Doc23456'
	And the user clicks Save and continue
	Then the Goods movement services page should be displayed
	When the user selects "No" for Are you using the Common Transit Convention (CTC)?
	And the user selects 'No' for Will the transport use the Goods Vehicle Movement Service (GVMS)?
	And the user clicks Save and continue
	Then the Contact details page should be displayed, pre-populated with the user's details
	When the user clicks Save and continue
	Then the Nominated contacts page should be displayed
	When the user clicks Save and continue
	Then the Accompanying documents page should be displayed
	When the user selects Document type 'Phytosanitary certificate'
	And the user enters Document reference 'PHYTOCERT123'
	And the user enters date of issue from last week
	And the user clicks on Add attachment link
	And the user uploads the document 'IPAFFS Test Document' in the format '.docx'
	Then the document 'IPAFFS Test Document' '.docx' is uploaded successfully
	When the user clicks Save and continue
	Then Importer, Packer, Delivery address and Consignor page should be displayed
	When the user verifies Importer details 'IPAFFS IDM Test' is pre-filled
	And the user clicks Add a delivery address link
	Then Search for an existing delivery address page should be displayed
	When the user selects one of the displayed delivery address "DEFRA"
	Then the chosen delivery address "DEFRA" should be displayed on the Traders page
	When the user clicks Add a consignor or exporter
	Then the Search for an existing consignor or exporter page should be displayed
	When the user selects a consignor or exporter "DEFRA"
	Then the chosen consignor or exporter should be displayed
	When the user clicks Save and continue
	Then the Review your notification page should be displayed
	When the user clicks Save and continue
	Then the Declaration page should be displayed
	When the user ticks the checkbox to declare that the information is true and correct
	And the user clicks Submit notification
	Then the Confirmation page should be displayed with the initial risk assessment
	And the user records the CHED Reference for 'Iteration_2A'
	# --- APP-B ---
	When the user clicks Return to your dashboard
	Then the Your import notifications page is displayed
	When the user clicks Create a new notification
	Then the About the consignment/What are you importing? page should be displayed with radio buttons
	When the user chooses 'Plants, plant products and other objects' option
	And the user clicks Save and continue
	Then the Origin of the plants plant product or other objects page should be displayed
	When the user chooses "Italy" from the dropdown for Country of origin
	And the user clicks Save and continue
	Then the Origin of the import page should be displayed, showing "Italy" as the Country of origin and Country from where consigned
	When the user clicks Save and continue
	Then Description of the goods How do you want to add your commodity details page should be displayed
	When the user selects 'Manual entry' option to add commodity details
	And the user clicks Save and continue
	Then the Description of the goods/Commodity page should be displayed
	When the user clicks Commodity code search tab
	And the user searches for the commodity code '12099130'
	Then the CHED PP commodity details should be populated '12099130' 'Salad beet seed or beetroot seed (Beta vulgaris var. conditiva)'
	When the user selects EPPO code 'BEASS' checkbox
	And the user clicks Save and continue
	Then What is the main reason for importing the consignment? page should be displayed
	When The user selects 'Internal market' radio option
	And the user clicks Save and continue
	Then the Notification Hub page should be displayed
	When the user clicks the Commodity hyperlink
	Then the Description of the goods/Commodity page should be displayed
	When the user selects the check box for the commodity code '12099130'
	And the user populates Number of packages as '10' for CHED PP commodity
	And the user selects type of package as 'Box' for CHED PP commodity
	And the user populates Quantity as '10' for CHED PP commodity
	And the user selects Quantity type as 'Kilograms' for CHED PP commodity
	And the user populates Net weight as '100' for CHED PP commodity
	And the user clicks Apply Button
	And the user clicks Save and continue
	Then the Additional details page should be displayed
	When the user enters the total gross weight '110'
	And the user clicks Save and continue
	Then Transport to the Border Control Post (BCP) page should be dislayed
	When the user populates the transport to the BCP details 'Heathrow Airport - GBLHR4PP' 'Eurobip' 'Road vehicle' 'YY10 KTP' 'No' 'Doc23456'
	And the user clicks Save and continue
	Then the Goods movement services page should be displayed
	When the user selects "No" for Are you using the Common Transit Convention (CTC)?
	And the user selects 'No' for Will the transport use the Goods Vehicle Movement Service (GVMS)?
	And the user clicks Save and continue
	Then the Contact details page should be displayed, pre-populated with the user's details
	When the user clicks Save and continue
	Then the Nominated contacts page should be displayed
	When the user clicks Save and continue
	Then the Accompanying documents page should be displayed
	When the user selects Document type 'Phytosanitary certificate'
	And the user enters Document reference 'PHYTOCERT123'
	And the user enters date of issue from last week
	And the user clicks on Add attachment link
	And the user uploads the document 'IPAFFS Test Document' in the format '.docx'
	Then the document 'IPAFFS Test Document' '.docx' is uploaded successfully
	When the user clicks Save and continue
	Then Importer, Packer, Delivery address and Consignor page should be displayed
	When the user verifies Importer details 'IPAFFS IDM Test' is pre-filled
	And the user clicks Add a delivery address link
	Then Search for an existing delivery address page should be displayed
	When the user selects one of the displayed delivery address "DEFRA"
	Then the chosen delivery address "DEFRA" should be displayed on the Traders page
	When the user clicks Add a consignor or exporter
	Then the Search for an existing consignor or exporter page should be displayed
	When the user selects a consignor or exporter "DEFRA"
	Then the chosen consignor or exporter should be displayed
	When the user clicks Save and continue
	Then the Review your notification page should be displayed
	When the user clicks Save and continue
	Then the Declaration page should be displayed
	When the user ticks the checkbox to declare that the information is true and correct
	And the user clicks Submit notification
	Then the Confirmation page should be displayed with the initial risk assessment
	And the user records the CHED Reference for 'Iteration_2B'
	# Validate via Risk Decision Report - APP-A first (Total=1, Triggered=0)
	When I navigate to the Risk Engine application
	Then the Risk Engine Home page should be displayed
	When the user clicks the 'Reports' link from the Risk Engine header menu
	Then the Risk Engine Reports page should be displayed
	When the user clicks the CHED-PP reports link
	Then the CHED-PP reports page should be displayed
	When the user clicks the Risk decision report link
	Then the Risk decision report page should be displayed
	When the user enters the recorded CHED Reference for 'Iteration_2A' in the Risk decision search box and clicks Search
	Then the Risk decision report returns one matching record
	When the user clicks the Expand button for the CHED Reference of 'Iteration_2A'
	And the user clicks the Requests details link
	Then the Requests section is expanded with details from IPAFFS
	When the user clicks the Decision details link
	Then the Decision section contains a DecisionRule matching the recorded 'Iteration_2_RuleId' with the following values
		| Field          | Value         |
		| RuleType       | CommodityRule |
		| RegulatorType  | PHSIImport    |
		| Rate           | 1             |
		| Total          | 1             |
		| Triggered      | 0             |
		| IsTriggered    | false         |
	# Validate via Risk Decision Report - APP-B (Total=2, Triggered=1)
	When the user enters the recorded CHED Reference for 'Iteration_2B' in the Risk decision search box and clicks Search
	Then the Risk decision report returns one matching record
	When the user clicks the Expand button for the CHED Reference of 'Iteration_2B'
	And the user clicks the Requests details link
	Then the Requests section is expanded with details from IPAFFS
	When the user clicks the Decision details link
	Then the Decision section contains a DecisionRule matching the recorded 'Iteration_2_RuleId' with the following values
		| Field          | Value         |
		| RuleType       | CommodityRule |
		| RegulatorType  | PHSIImport    |
		| Rate           | 1             |
		| Total          | 2             |
		| Triggered      | 1             |
		| IsTriggered    | true          |
	# Update bulk-update CSV with the new rule Id for commodity 12099130
	When the user updates the bulk update CSV 'SPS-8834_CHED-PP_BulkUploadRules_UpdatedRules.csv' setting the Id for commodity code '12099130' to the recorded 'Iteration_2_RuleId'
	Then the bulk update CSV row for commodity code '12099130' should contain the recorded 'Iteration_2_RuleId'
	And 'Iteration_2' is complete
	# ---------- Iteration 2: Complete ----------
	# ---------- Iteration 3: Start ----------
	# Locate and record the new rule for commodity 060120
	When the user clicks the 'Reports' link from the Risk Engine header menu
	Then the Risk Engine Reports page should be displayed
	When the user clicks the CHED-PP reports link
	Then the CHED-PP reports page should be displayed
	When the user clicks the PHSI imports commodity rules report link
	Then the View all PHSI (Import) Commodity Rules report page should be displayed
	When the user enters '060120' in the PHSI import commodity rules search field
	And the user sorts the PHSI import commodity rules table by Id descending
	Then the top PHSI import commodity rule row should match the following details
		| Field                  | Value                                                                                                       |
		| Description            | Bulbs, tubers, tuberous roots, corms, crowns and rhizomes, in growth or in flower; chicory plants and roots |
		| Commodity code         | 060120                                                                                                      |
		| Name                   |                                                                                                             |
		| Eppo                   |                                                                                                             |
		| Intended Use           | Intended for final users                                                                                    |
		| Type                   | Plant                                                                                                       |
		| Woody/Non-woody?       | Non-woody                                                                                                   |
		| Indoor use/Outdoor use?| Outdoor use                                                                                                 |
		| Rate %                 | 30                                                                                                          |
		| Previous rate %        | 0                                                                                                           |
		| Permanent              | Yes                                                                                                         |
		| Start date             |                                                                                                             |
		| End date               |                                                                                                             |
		| Countries              | None                                                                                                        |
		| Country groups         | European Countries, Euro-Mediterranean Area, Third Countries                                                |
		| Country exceptions     | None                                                                                                        |
		| Document check aligned | No                                                                                                          |
		| Reason                 | Reason 3                                                                                                    |
	And the user records the Id of the top PHSI import commodity rule row as 'Iteration_3_RuleId'
	# Submit a matching CHED-PP notification in IPAFFS (Monaco / 06012010 / Intended for final users)
	When I navigate to the IPAFF application
	Then the Your import notifications page is displayed
	When the user clicks Create a new notification
	Then the About the consignment/What are you importing? page should be displayed with radio buttons
	When the user chooses 'Plants, plant products and other objects' option
	And the user clicks Save and continue
	Then the Origin of the plants plant product or other objects page should be displayed
	When the user chooses "Monaco" from the dropdown for Country of origin
	And the user clicks Save and continue
	Then the Origin of the import page should be displayed, showing "Monaco" as the Country of origin and Country from where consigned
	When the user clicks Save and continue
	Then Description of the goods How do you want to add your commodity details page should be displayed
	When the user selects 'Manual entry' option to add commodity details
	And the user clicks Save and continue
	Then the Description of the goods/Commodity page should be displayed
	When the user clicks Commodity code search tab
	And the user searches for the commodity code '06012010'
	Then the CHED PP commodity details should be populated '06012010' 'Chicory plants and roots'
	When the user searches for EPPO code 'CICCA' and clicks add link
	Then Genus (and Species) 'Cichorium calvum' and EPPO code 'CICCA' should be populated in commodity page
	When the user clicks Save and continue
	Then What is the main reason for importing the consignment? page should be displayed
	When The user selects 'Internal market' radio option
	And the user clicks Save and continue
	Then the Notification Hub page should be displayed
	When the user clicks the Commodity hyperlink
	Then the Description of the goods/Commodity page should be displayed
	When the user selects the check box for the commodity code '06012010'
	And the user populates Number of packages as '10' for CHED PP commodity
	And the user selects type of package as 'Box' for CHED PP commodity
	And the user populates Quantity as '10' for CHED PP commodity
	And the user selects Quantity type as 'Kilograms' for CHED PP commodity
	And the user populates Net weight as '100' for CHED PP commodity
	And the user clicks Apply Button
	And the user selects Intended for final users as 'Yes' for CHED PP commodity '06012010'
	And the user clicks Save and continue
	Then the Additional details page should be displayed
	When the user enters the total gross weight '110'
	And the user clicks Save and continue
	Then Transport to the Border Control Post (BCP) page should be dislayed
	When the user populates the transport to the BCP details 'Heathrow Airport - GBLHR4PP' 'Eurobip' 'Road vehicle' 'YY10 KTP' 'No' 'Doc23456'
	And the user clicks Save and continue
	Then the Goods movement services page should be displayed
	When the user selects "No" for Are you using the Common Transit Convention (CTC)?
	And the user selects 'No' for Will the transport use the Goods Vehicle Movement Service (GVMS)?
	And the user clicks Save and continue
	Then the Contact details page should be displayed, pre-populated with the user's details
	When the user clicks Save and continue
	Then the Nominated contacts page should be displayed
	When the user clicks Save and continue
	Then the Accompanying documents page should be displayed
	When the user selects Document type 'Phytosanitary certificate'
	And the user enters Document reference 'PHYTOCERT123'
	And the user enters date of issue from last week
	And the user clicks on Add attachment link
	And the user uploads the document 'IPAFFS Test Document' in the format '.docx'
	Then the document 'IPAFFS Test Document' '.docx' is uploaded successfully
	When the user clicks Save and continue
	Then Importer, Packer, Delivery address and Consignor page should be displayed
	When the user verifies Importer details 'IPAFFS IDM Test' is pre-filled
	And the user clicks Add a delivery address link
	Then Search for an existing delivery address page should be displayed
	When the user selects one of the displayed delivery address "DEFRA"
	Then the chosen delivery address "DEFRA" should be displayed on the Traders page
	When the user clicks Add a consignor or exporter
	Then the Search for an existing consignor or exporter page should be displayed
	When the user selects a consignor or exporter "DEFRA"
	Then the chosen consignor or exporter should be displayed
	When the user clicks Save and continue
	Then the Review your notification page should be displayed
	When the user clicks Save and continue
	Then the Declaration page should be displayed
	When the user ticks the checkbox to declare that the information is true and correct
	And the user clicks Submit notification
	Then the Confirmation page should be displayed with the initial risk assessment
	And the user records the CHED Reference for 'Iteration_3'
	# Validate via Risk Decision Report
	When I navigate to the Risk Engine application
	Then the Risk Engine Home page should be displayed
	When the user clicks the 'Reports' link from the Risk Engine header menu
	Then the Risk Engine Reports page should be displayed
	When the user clicks the CHED-PP reports link
	Then the CHED-PP reports page should be displayed
	When the user clicks the Risk decision report link
	Then the Risk decision report page should be displayed
	When the user enters the recorded CHED Reference for 'Iteration_3' in the Risk decision search box and clicks Search
	Then the Risk decision report returns one matching record
	When the user clicks the Expand button for the CHED Reference of 'Iteration_3'
	And the user clicks the Requests details link
	Then the Requests section is expanded with details from IPAFFS
	When the user clicks the Decision details link
	Then the Decision section contains a DecisionRule matching the recorded 'Iteration_3_RuleId' with the following values
		| Field          | Value         |
		| RuleType       | CommodityRule |
		| RegulatorType  | PHSIImport    |
		| Rate           | 30            |
		| Total          | 1             |
		| Triggered      | 1             |
		| IsTriggered    | true          |
	# Update bulk-update CSV with the new rule Id for commodity 060120
	When the user updates the bulk update CSV 'SPS-8834_CHED-PP_BulkUploadRules_UpdatedRules.csv' setting the Id for commodity code '060120' to the recorded 'Iteration_3_RuleId'
	Then the bulk update CSV row for commodity code '060120' should contain the recorded 'Iteration_3_RuleId'
	And 'Iteration_3' is complete
	# ---------- Iteration 3: Complete ----------
	# ---------- Iteration 4: Start ----------
	# Locate and record the new rule for commodity 08094090
	When the user clicks the 'Reports' link from the Risk Engine header menu
	Then the Risk Engine Reports page should be displayed
	When the user clicks the CHED-PP reports link
	Then the CHED-PP reports page should be displayed
	When the user clicks the PHSI imports commodity rules report link
	Then the View all PHSI (Import) Commodity Rules report page should be displayed
	When the user enters '08094090' in the PHSI import commodity rules search field
	And the user sorts the PHSI import commodity rules table by Id descending
	Then the top PHSI import commodity rule row should match the following details
		| Field                  | Value            |
		| Description            | Sloes            |
		| Commodity code         | 08094090         |
		| Name                   |                  |
		| Eppo                   |                  |
		| Intended Use           | None             |
		| Type                   | None             |
		| Woody/Non-woody?       | None             |
		| Indoor use/Outdoor use?| None             |
		| Rate %                 | 5                |
		| Previous rate %        | 0                |
		| Permanent              | Yes              |
		| Start date             |                  |
		| End date               |                  |
		| Countries              | Montserrat       |
		| Country groups         | EU Member States |
		| Country exceptions     | France, Germany  |
		| Document check aligned | Yes              |
		| Reason                 |                  |
	And the user records the Id of the top PHSI import commodity rule row as 'Iteration_4_RuleId'
	# Submit a matching CHED-PP notification in IPAFFS (Montserrat / 08094090)
	When I navigate to the IPAFF application
	Then the Your import notifications page is displayed
	When the user clicks Create a new notification
	Then the About the consignment/What are you importing? page should be displayed with radio buttons
	When the user chooses 'Plants, plant products and other objects' option
	And the user clicks Save and continue
	Then the Origin of the plants plant product or other objects page should be displayed
	When the user chooses "Montserrat" from the dropdown for Country of origin
	And the user clicks Save and continue
	Then the Origin of the import page should be displayed, showing "Montserrat" as the Country of origin and Country from where consigned
	When the user clicks Save and continue
	Then Description of the goods How do you want to add your commodity details page should be displayed
	When the user selects 'Manual entry' option to add commodity details
	And the user clicks Save and continue
	Then the Description of the goods/Commodity page should be displayed
	When the user clicks Commodity code search tab
	And the user searches for the commodity code '08094090'
	Then the CHED PP commodity details should be populated '08094090' 'Sloes'
	When the user searches for EPPO code 'PRNAF' and clicks add link
	Then Genus (and Species) 'Prunus africana' and EPPO code 'PRNAF' should be populated in commodity page
	When the user clicks Save and continue
	Then What is the main reason for importing the consignment? page should be displayed
	When The user selects 'Internal market' radio option
	And the user clicks Save and continue
	Then the Notification Hub page should be displayed
	When the user clicks the Commodity hyperlink
	Then the Description of the goods/Commodity page should be displayed
	When the user selects the check box for the commodity code '08094090'
	And the user populates Number of packages as '10' for CHED PP commodity
	And the user selects type of package as 'Box' for CHED PP commodity
	And the user populates Quantity as '10' for CHED PP commodity
	And the user selects Quantity type as 'Kilograms' for CHED PP commodity
	And the user populates Net weight as '100' for CHED PP commodity
	And the user clicks Apply Button
	And the user clicks Save and continue
	Then the Additional details page should be displayed
	When the user enters the total gross weight '110'
	And the user clicks Save and continue
	Then Transport to the Border Control Post (BCP) page should be dislayed
	When the user populates the transport to the BCP details 'Heathrow Airport - GBLHR4PP' 'Eurobip' 'Road vehicle' 'YY10 KTP' 'No' 'Doc23456'
	And the user clicks Save and continue
	Then the Goods movement services page should be displayed
	When the user selects "No" for Are you using the Common Transit Convention (CTC)?
	And the user selects 'No' for Will the transport use the Goods Vehicle Movement Service (GVMS)?
	And the user clicks Save and continue
	Then the Contact details page should be displayed, pre-populated with the user's details
	When the user clicks Save and continue
	Then the Nominated contacts page should be displayed
	When the user clicks Save and continue
	Then the Accompanying documents page should be displayed
	When the user selects Document type 'Phytosanitary certificate'
	And the user enters Document reference 'PHYTOCERT123'
	And the user enters date of issue from last week
	And the user clicks on Add attachment link
	And the user uploads the document 'IPAFFS Test Document' in the format '.docx'
	Then the document 'IPAFFS Test Document' '.docx' is uploaded successfully
	When the user clicks Save and continue
	Then Importer, Packer, Delivery address and Consignor page should be displayed
	When the user verifies Importer details 'IPAFFS IDM Test' is pre-filled
	And the user clicks Add a delivery address link
	Then Search for an existing delivery address page should be displayed
	When the user selects one of the displayed delivery address "DEFRA"
	Then the chosen delivery address "DEFRA" should be displayed on the Traders page
	When the user clicks Add a consignor or exporter
	Then the Search for an existing consignor or exporter page should be displayed
	When the user selects a consignor or exporter "DEFRA"
	Then the chosen consignor or exporter should be displayed
	When the user clicks Save and continue
	Then the Review your notification page should be displayed
	When the user clicks Save and continue
	Then the Declaration page should be displayed
	When the user ticks the checkbox to declare that the information is true and correct
	And the user clicks Submit notification
	Then the Confirmation page should be displayed with the initial risk assessment
	And the user records the CHED Reference for 'Iteration_4'
	# Validate via Risk Decision Report
	When I navigate to the Risk Engine application
	Then the Risk Engine Home page should be displayed
	When the user clicks the 'Reports' link from the Risk Engine header menu
	Then the Risk Engine Reports page should be displayed
	When the user clicks the CHED-PP reports link
	Then the CHED-PP reports page should be displayed
	When the user clicks the Risk decision report link
	Then the Risk decision report page should be displayed
	When the user enters the recorded CHED Reference for 'Iteration_4' in the Risk decision search box and clicks Search
	Then the Risk decision report returns one matching record
	When the user clicks the Expand button for the CHED Reference of 'Iteration_4'
	And the user clicks the Requests details link
	Then the Requests section is expanded with details from IPAFFS
	When the user clicks the Decision details link
	Then the Decision section contains a DecisionRule matching the recorded 'Iteration_4_RuleId' with the following values
		| Field          | Value         |
		| RuleType       | CommodityRule |
		| RegulatorType  | PHSIImport    |
		| Rate           | 5             |
		| Total          | 1             |
		| Triggered      | 1             |
		| IsTriggered    | true          |
	# Update bulk-update CSV with the new rule Id for commodity 08094090
	When the user updates the bulk update CSV 'SPS-8834_CHED-PP_BulkUploadRules_UpdatedRules.csv' setting the Id for commodity code '08094090' to the recorded 'Iteration_4_RuleId'
	Then the bulk update CSV row for commodity code '08094090' should contain the recorded 'Iteration_4_RuleId'
	And 'Iteration_4' is complete
	# ---------- Iteration 4: Complete ----------
	# ---------- Iteration 5: Start ----------
	# Locate and record the new rule for commodity 12040010
	When the user clicks the 'Reports' link from the Risk Engine header menu
	Then the Risk Engine Reports page should be displayed
	When the user clicks the CHED-PP reports link
	Then the CHED-PP reports page should be displayed
	When the user clicks the PHSI imports commodity rules report link
	Then the View all PHSI (Import) Commodity Rules report page should be displayed
	When the user enters '12040010' in the PHSI import commodity rules search field
	And the user sorts the PHSI import commodity rules table by Id descending
	Then the top PHSI import commodity rule row should match the following details
		| Field                  | Value               |
		| Description            | For sowing          |
		| Commodity code         | 12040010            |
		| Name                   | Linum usitatissimum |
		| Eppo                   | LIUUT               |
		| Intended Use           | Not Test/Trial      |
		| Type                   | Seed                |
		| Woody/Non-woody?       | None                |
		| Indoor use/Outdoor use?| None                |
		| Rate %                 | 10                  |
		| Previous rate %        | 0                   |
		| Permanent              | Yes                 |
		| Start date             |                     |
		| End date               |                     |
		| Countries              | Togo                |
		| Country groups         | None                |
		| Country exceptions     | None                |
		| Document check aligned | No                  |
		| Reason                 |                     |
	And the user records the Id of the top PHSI import commodity rule row as 'Iteration_5_RuleId'
	# Submit a matching CHED-PP notification in IPAFFS (Togo / 12040010 / LIUUT)
	When I navigate to the IPAFF application
	Then the Your import notifications page is displayed
	When the user clicks Create a new notification
	Then the About the consignment/What are you importing? page should be displayed with radio buttons
	When the user chooses 'Plants, plant products and other objects' option
	And the user clicks Save and continue
	Then the Origin of the plants plant product or other objects page should be displayed
	When the user chooses "Togo" from the dropdown for Country of origin
	And the user clicks Save and continue
	Then the Origin of the import page should be displayed, showing "Togo" as the Country of origin and Country from where consigned
	When the user clicks Save and continue
	Then Description of the goods How do you want to add your commodity details page should be displayed
	When the user selects 'Manual entry' option to add commodity details
	And the user clicks Save and continue
	Then the Description of the goods/Commodity page should be displayed
	When the user clicks Commodity code search tab
	And the user searches for the commodity code '12040010'
	Then the CHED PP commodity details should be populated '12040010' 'For sowing'
	When the user selects EPPO code 'LIUUT' checkbox
	And the user clicks Save and continue
	Then What is the main reason for importing the consignment? page should be displayed
	When The user selects 'Internal market' radio option
	And the user clicks Save and continue
	Then the Notification Hub page should be displayed
	When the user clicks the Commodity hyperlink
	Then the Description of the goods/Commodity page should be displayed
	When the user selects the check box for the commodity code '12040010'
	And the user populates Number of packages as '10' for CHED PP commodity
	And the user selects type of package as 'Box' for CHED PP commodity
	And the user populates Quantity as '10' for CHED PP commodity
	And the user selects Quantity type as 'Kilograms' for CHED PP commodity
	And the user populates Net weight as '100' for CHED PP commodity
	And the user clicks Apply Button
	And the user clicks Save and continue
	Then the Additional details page should be displayed
	When the user enters the total gross weight '110'
	And the user clicks Save and continue
	Then Transport to the Border Control Post (BCP) page should be dislayed
	When the user populates the transport to the BCP details 'Heathrow Airport - GBLHR4PP' 'Eurobip' 'Road vehicle' 'YY10 KTP' 'No' 'Doc23456'
	And the user clicks Save and continue
	Then the Goods movement services page should be displayed
	When the user selects "No" for Are you using the Common Transit Convention (CTC)?
	And the user selects 'No' for Will the transport use the Goods Vehicle Movement Service (GVMS)?
	And the user clicks Save and continue
	Then the Contact details page should be displayed, pre-populated with the user's details
	When the user clicks Save and continue
	Then the Nominated contacts page should be displayed
	When the user clicks Save and continue
	Then the Accompanying documents page should be displayed
	When the user selects Document type 'Phytosanitary certificate'
	And the user enters Document reference 'PHYTOCERT123'
	And the user enters date of issue from last week
	And the user clicks on Add attachment link
	And the user uploads the document 'IPAFFS Test Document' in the format '.docx'
	Then the document 'IPAFFS Test Document' '.docx' is uploaded successfully
	When the user clicks Save and continue
	Then Importer, Packer, Delivery address and Consignor page should be displayed
	When the user verifies Importer details 'IPAFFS IDM Test' is pre-filled
	And the user clicks Add a delivery address link
	Then Search for an existing delivery address page should be displayed
	When the user selects one of the displayed delivery address "DEFRA"
	Then the chosen delivery address "DEFRA" should be displayed on the Traders page
	When the user clicks Add a consignor or exporter
	Then the Search for an existing consignor or exporter page should be displayed
	When the user selects a consignor or exporter "DEFRA"
	Then the chosen consignor or exporter should be displayed
	When the user clicks Save and continue
	Then the Review your notification page should be displayed
	When the user clicks Save and continue
	Then the Declaration page should be displayed
	When the user ticks the checkbox to declare that the information is true and correct
	And the user clicks Submit notification
	Then the Confirmation page should be displayed with the initial risk assessment
	And the user records the CHED Reference for 'Iteration_5'
	# Validate via Risk Decision Report
	When I navigate to the Risk Engine application
	Then the Risk Engine Home page should be displayed
	When the user clicks the 'Reports' link from the Risk Engine header menu
	Then the Risk Engine Reports page should be displayed
	When the user clicks the CHED-PP reports link
	Then the CHED-PP reports page should be displayed
	When the user clicks the Risk decision report link
	Then the Risk decision report page should be displayed
	When the user enters the recorded CHED Reference for 'Iteration_5' in the Risk decision search box and clicks Search
	Then the Risk decision report returns one matching record
	When the user clicks the Expand button for the CHED Reference of 'Iteration_5'
	And the user clicks the Requests details link
	Then the Requests section is expanded with details from IPAFFS
	When the user clicks the Decision details link
	Then the Decision section contains a DecisionRule matching the recorded 'Iteration_5_RuleId' with the following values
		| Field          | Value         |
		| RuleType       | CommodityRule |
		| RegulatorType  | PHSIImport    |
		| Rate           | 10            |
		| Total          | 1             |
		| Triggered      | 1             |
		| IsTriggered    | true          |
	# Update bulk-update CSV with the new rule Id for commodity 12040010
	When the user updates the bulk update CSV 'SPS-8834_CHED-PP_BulkUploadRules_UpdatedRules.csv' setting the Id for commodity code '12040010' to the recorded 'Iteration_5_RuleId'
	Then the bulk update CSV row for commodity code '12040010' should contain the recorded 'Iteration_5_RuleId'
	And the user copies the updated bulk update CSV back to the source data directory
	And 'Iteration_5' is complete
	# ---------- Iteration 5: Complete ----------	

@SPS-9415 @BulkUpload
Scenario: Bulk upload update existing rules for CHEDPP - SPS-9415
	# ---------- Iteration 1: Start ----------
	# Upload the updated rules
	Given that I navigate to the Risk Engine application
	When I have provided the Risk Engine admin credentials and signed in
	Then the Risk Engine Home page should be displayed
	When the user clicks the 'Reports' link from the Risk Engine header menu
	Then the Risk Engine Reports page should be displayed
	When the user clicks the CHED-PP reports link
	Then the CHED-PP reports page should be displayed
	When the user clicks the PHSI imports commodity rules report link
	Then the View all PHSI (Import) Commodity Rules report page should be displayed
	When the user scrolls to the bottom of the View all PHSI (Import) Commodity Rules report page
	Then the count of PHSI import commodity rules is recorded as 'InitialRuleCount'
	When the user clicks the 'CHED-PP' link from the Risk Engine header menu
	Then the CHED-PP imports and exports page should be displayed
	When the user clicks the Bulk upload commodity rules link
	Then the Upload multiple commodity rules using a CSV file page should be displayed
	When the user clicks the Choose file button
	And the user navigates to and selects the bulk upload file 'SPS-8834_CHED-PP_BulkUploadRules_UpdatedRules.csv'
	Then the selected file name is displayed next to the Choose file button
	When the user clicks the Upload button on the bulk upload page
	Then the Check your file processing status page should be displayed
	When the user clicks the 'view the processing status of your file here' link
	Then the Submit multiple commodity rules using a CSV file page is displayed with the first record status 'Ready to submit'
	When the user clicks the Confirm and submit link for the first record in the list
	Then the 'Are the commodity rule changes correct?' page is displayed with the following upload details
		| Field                          | Value    |
		| CHED file type                 | CHED-PP  |
		| Replace existing rules?        | No       |
		| Incoming rules                 | 5        |
		| Existing rule IDs to be deleted| 0        |
		| Number of rules to be updated  | 5        |
		| Incoming rules to be added     | 0        |
	And the 'Are the commodity rule changes correct?' page should show Existing rules equal to 'InitialRuleCount'
	And the 'Are the commodity rule changes correct?' page should show Total rules 0 more than 'InitialRuleCount'
	When the user selects the 'Yes, submit changes to the risk engine' radio option
	And the user clicks the Submit button on the rule changes page
	Then the Uploading rule changes to the risk engine page should be displayed
	When the user clicks the Check file status link
	Then the Submit multiple commodity rules using a CSV file page is displayed with the first record status 'Completed'
	When the user clicks the View summary link for the first record in the list
	Then the CSV file details and status page is displayed with the following upload details
		| Field                          | Value    |
		| CHED file type                 | CHED-PP  |
		| Replace existing rules?        | No       |
		| Incoming rules                 | 5        |
		| Existing rule IDs to be deleted| 0        |
		| Number of rules to be updated  | 5        |
		| Incoming rules to be added     | 0        |
	And the CSV file details and status page should show Existing rules equal to 'InitialRuleCount'
	And the CSV file details and status page should show Total rules 0 more than 'InitialRuleCount'
	When the user clicks the PHSI reporting link at the bottom of the summary page
	Then the View all PHSI (Import) Commodity Rules report page should be displayed in a new browser tab
	When the user scrolls to the bottom of the View all PHSI (Import) Commodity Rules report page
	Then the count of PHSI import commodity rules should equal the recorded 'InitialRuleCount'
	# Locate and record the updated rule for commodity 07020099
	When the user enters '07020099' in the PHSI import commodity rules search field
	And the user sorts the PHSI import commodity rules table by Id descending
	Then the top PHSI import commodity rule row should match the following details
		| Field                  | Value     |
		| Description            | Other     |
		| Commodity code         | 07020099  |
		| Name                   |           |
		| Eppo                   |           |
		| Intended Use           | None      |
		| Type                   | None      |
		| Woody/Non-woody?       | None      |
		| Indoor use/Outdoor use?| None      |
		| Rate %                 | 100       |
		| Previous rate %        | 25        |
		| Permanent              | Yes       |
		| Start date             |           |
		| End date               |           |
		| Countries              | Djibouti  |
		| Country groups         | None      |
		| Country exceptions     | None      |
		| Document check aligned | No        |
		| Reason                 | Reason 1b |
	And the user records the Id of the top PHSI import commodity rule row as 'Iteration_1_RuleId'
	# Submit a matching CHED-PP notification in IPAFFS (Djibouti / 0702009907)
	When I navigate to the IPAFF application
	Then I should see type of Gateway login page
	And I have selected "Sign in with Government Gateway" as login type
	When I click Continue button from How do you want to sign in page
	Then I should redirected to the IPAFF Sign in using Government Gateway page
	When I have provided the IPAFF Trader credentials and signin
	Then the user should be logged into Notification page
	When the user clicks Create a new notification
	Then the About the consignment/What are you importing? page should be displayed with radio buttons
	When the user chooses 'Plants, plant products and other objects' option
	And the user clicks Save and continue
	Then the Origin of the plants plant product or other objects page should be displayed
	When the user chooses "Djibouti" from the dropdown for Country of origin
	And the user clicks Save and continue
	Then the Origin of the import page should be displayed, showing "Djibouti" as the Country of origin and Country from where consigned
	When the user clicks Save and continue
	Then Description of the goods How do you want to add your commodity details page should be displayed
	When the user selects 'Manual entry' option to add commodity details
	And the user clicks Save and continue
	Then the Description of the goods/Commodity page should be displayed
	When the user clicks Commodity code search tab
	And the user searches for the commodity code '0702009907'
	Then the CHED PP commodity details should be populated '0702009907' 'Cherry tomatoes'
	When the user selects EPPO code 'LYPSS' checkbox
	And the user clicks Save and continue
	Then the Description of the goods Variety and class of commodity should be displayed
	When the user select 'Class I' class of EPPO code 'LYPSS'
	And the user selects 'Other than Solanum lycopersicum' variety of EPPO code 'LYPSS'
	And the user clicks Save and continue
	Then the selected commodity 'Cherry tomatoes' should be displayed with Commodity code '0702009907' and Genus 'Lycopersicon sp.' and EPPO code 'LYPSS' and Class 'Class I' and Variety 'Other than Solanum lycopersicum'
	When the user clicks Save and continue
	Then What is the main reason for importing the consignment? page should be displayed
	When The user selects 'Internal market' radio option
	And the user clicks Save and continue
	Then the Notification Hub page should be displayed
	When the user clicks the Commodity hyperlink
	Then the Description of the goods/Commodity page should be displayed
	When the user selects the check box for the commodity code '0702009907'
	And the user populates Number of packages as '10' for CHED PP commodity
	And the user selects type of package as 'Box' for CHED PP commodity
	And the user populates Quantity as '10' for CHED PP commodity
	And the user selects Quantity type as 'Kilograms' for CHED PP commodity
	And the user populates Net weight as '100' for CHED PP commodity
	And the user clicks Apply Button
	And the user clicks Save and continue
	Then the Additional details page should be displayed
	When the user enters the total gross weight '110'
	And the user clicks Save and continue
	Then Transport to the Border Control Post (BCP) page should be dislayed
	When the user populates the transport to the BCP details 'Heathrow Airport - GBLHR4PP' 'Eurobip' 'Road vehicle' 'YY10 KTP' 'No' 'Doc23456'
	And the user clicks Save and continue
	Then the Goods movement services page should be displayed
	When the user selects "No" for Are you using the Common Transit Convention (CTC)?
	And the user selects 'No' for Will the transport use the Goods Vehicle Movement Service (GVMS)?
	And the user clicks Save and continue
	Then the Contact details page should be displayed, pre-populated with the user's details
	When the user clicks Save and continue
	Then the Nominated contacts page should be displayed
	When the user clicks Save and continue
	Then the Accompanying documents page should be displayed
	When the user selects Document type 'Phytosanitary certificate'
	And the user enters Document reference 'PHYTOCERT123'
	And the user enters date of issue from last week
	And the user clicks on Add attachment link
	And the user uploads the document 'IPAFFS Test Document' in the format '.docx'
	Then the document 'IPAFFS Test Document' '.docx' is uploaded successfully
	When the user clicks Save and continue
	Then Importer, Packer, Delivery address and Consignor page should be displayed
	When the user verifies Importer details 'IPAFFS IDM Test' is pre-filled
	And the user clicks Add a delivery address link
	Then Search for an existing delivery address page should be displayed
	When the user selects one of the displayed delivery address "DEFRA"
	Then the chosen delivery address "DEFRA" should be displayed on the Traders page
	When the user clicks Add a consignor or exporter
	Then the Search for an existing consignor or exporter page should be displayed
	When the user selects a consignor or exporter "DEFRA"
	Then the chosen consignor or exporter should be displayed
	When the user clicks Save and continue
	Then the Review your notification page should be displayed
	When the user clicks Save and continue
	Then the Declaration page should be displayed
	When the user ticks the checkbox to declare that the information is true and correct
	And the user clicks Submit notification
	Then the Confirmation page should be displayed with the initial risk assessment
	And the user records the CHED Reference for 'Iteration_1'
	# Validate via Risk Decision Report
	When I navigate to the Risk Engine application
	Then the Risk Engine Home page should be displayed
	When the user clicks the 'Reports' link from the Risk Engine header menu
	Then the Risk Engine Reports page should be displayed
	When the user clicks the CHED-PP reports link
	Then the CHED-PP reports page should be displayed
	When the user clicks the Risk decision report link
	Then the Risk decision report page should be displayed
	When the user enters the recorded CHED Reference for 'Iteration_1' in the Risk decision search box and clicks Search
	Then the Risk decision report returns one matching record
	When the user clicks the Expand button for the CHED Reference of 'Iteration_1'
	And the user clicks the Requests details link
	Then the Requests section is expanded with details from IPAFFS
	When the user clicks the Decision details link
	Then the Decision section contains a DecisionRule matching the recorded 'Iteration_1_RuleId' with the following values
		| Field          | Value         |
		| RuleType       | CommodityRule |
		| RegulatorType  | PHSIImport    |
		| Rate           | 100           |
		| Total          | 1             |
		| Triggered      | 1             |
		| IsTriggered    | true          |
	And 'Iteration_1' is complete
	# ---------- Iteration 1: Complete ----------
	# ---------- Iteration 2: Start ----------
	# Locate and record the updated rule for commodity 12099130
	When the user clicks the 'Reports' link from the Risk Engine header menu
	Then the Risk Engine Reports page should be displayed
	When the user clicks the CHED-PP reports link
	Then the CHED-PP reports page should be displayed
	When the user clicks the PHSI imports commodity rules report link
	Then the View all PHSI (Import) Commodity Rules report page should be displayed
	When the user enters '12099130' in the PHSI import commodity rules search field
	And the user sorts the PHSI import commodity rules table by Id descending
	Then the top PHSI import commodity rule row should match the following details
		| Field                  | Value                                                           |
		| Description            | Salad beet seed or beetroot seed (Beta vulgaris var. conditiva) |
		| Commodity code         | 12099130                                                        |
		| Name                   | Beta sp.                                                        |
		| Eppo                   | BEASS                                                           |
		| Intended Use           | Not Test/Trial                                                  |
		| Type                   | Seed                                                            |
		| Woody/Non-woody?       | None                                                            |
		| Indoor use/Outdoor use?| None                                                            |
		| Rate %                 | 1                                                               |
		| Previous rate %        | 0                                                               |
		| Permanent              | Yes                                                             |
		| Start date             |                                                                 |
		| End date               |                                                                 |
		| Countries              | None                                                            |
		| Country groups         | EU Member States                                                |
		| Country exceptions     | None                                                            |
		| Document check aligned | Yes                                                             |
		| Reason                 | Reason 2                                                        |
	And the user records the Id of the top PHSI import commodity rule row as 'Iteration_2_RuleId'
	# Submit TWO matching CHED-PP notifications in IPAFFS (Spain then Italy / 12099130)
	When I navigate to the IPAFF application
	Then the Your import notifications page is displayed
	# --- APP-A (Spain) ---
	When the user clicks Create a new notification
	Then the About the consignment/What are you importing? page should be displayed with radio buttons
	When the user chooses 'Plants, plant products and other objects' option
	And the user clicks Save and continue
	Then the Origin of the plants plant product or other objects page should be displayed
	When the user chooses "Spain" from the dropdown for Country of origin
	And the user clicks Save and continue
	Then the Origin of the import page should be displayed, showing "Spain" as the Country of origin and Country from where consigned
	When the user clicks Save and continue
	Then Description of the goods How do you want to add your commodity details page should be displayed
	When the user selects 'Manual entry' option to add commodity details
	And the user clicks Save and continue
	Then the Description of the goods/Commodity page should be displayed
	When the user clicks Commodity code search tab
	And the user searches for the commodity code '12099130'
	Then the CHED PP commodity details should be populated '12099130' 'Salad beet seed or beetroot seed (Beta vulgaris var. conditiva)'
	When the user selects EPPO code 'BEASS' checkbox
	And the user clicks Save and continue
	Then What is the main reason for importing the consignment? page should be displayed
	When The user selects 'Internal market' radio option
	And the user clicks Save and continue
	Then the Notification Hub page should be displayed
	When the user clicks the Commodity hyperlink
	Then the Description of the goods/Commodity page should be displayed
	When the user selects the check box for the commodity code '12099130'
	And the user populates Number of packages as '10' for CHED PP commodity
	And the user selects type of package as 'Box' for CHED PP commodity
	And the user populates Quantity as '10' for CHED PP commodity
	And the user selects Quantity type as 'Kilograms' for CHED PP commodity
	And the user populates Net weight as '100' for CHED PP commodity
	And the user clicks Apply Button
	And the user clicks Save and continue
	Then the Additional details page should be displayed
	When the user enters the total gross weight '110'
	And the user clicks Save and continue
	Then Transport to the Border Control Post (BCP) page should be dislayed
	When the user populates the transport to the BCP details 'Heathrow Airport - GBLHR4PP' 'Eurobip' 'Road vehicle' 'YY10 KTP' 'No' 'Doc23456'
	And the user clicks Save and continue
	Then the Goods movement services page should be displayed
	When the user selects "No" for Are you using the Common Transit Convention (CTC)?
	And the user selects 'No' for Will the transport use the Goods Vehicle Movement Service (GVMS)?
	And the user clicks Save and continue
	Then the Contact details page should be displayed, pre-populated with the user's details
	When the user clicks Save and continue
	Then the Nominated contacts page should be displayed
	When the user clicks Save and continue
	Then the Accompanying documents page should be displayed
	When the user selects Document type 'Phytosanitary certificate'
	And the user enters Document reference 'PHYTOCERT123'
	And the user enters date of issue from last week
	And the user clicks on Add attachment link
	And the user uploads the document 'IPAFFS Test Document' in the format '.docx'
	Then the document 'IPAFFS Test Document' '.docx' is uploaded successfully
	When the user clicks Save and continue
	Then Importer, Packer, Delivery address and Consignor page should be displayed
	When the user verifies Importer details 'IPAFFS IDM Test' is pre-filled
	And the user clicks Add a delivery address link
	Then Search for an existing delivery address page should be displayed
	When the user selects one of the displayed delivery address "DEFRA"
	Then the chosen delivery address "DEFRA" should be displayed on the Traders page
	When the user clicks Add a consignor or exporter
	Then the Search for an existing consignor or exporter page should be displayed
	When the user selects a consignor or exporter "DEFRA"
	Then the chosen consignor or exporter should be displayed
	When the user clicks Save and continue
	Then the Review your notification page should be displayed
	When the user clicks Save and continue
	Then the Declaration page should be displayed
	When the user ticks the checkbox to declare that the information is true and correct
	And the user clicks Submit notification
	Then the Confirmation page should be displayed with the initial risk assessment
	And the user records the CHED Reference for 'Iteration_2A'
	# --- APP-B (Italy) ---
	When the user clicks Return to your dashboard
	Then the Your import notifications page is displayed
	When the user clicks Create a new notification
	Then the About the consignment/What are you importing? page should be displayed with radio buttons
	When the user chooses 'Plants, plant products and other objects' option
	And the user clicks Save and continue
	Then the Origin of the plants plant product or other objects page should be displayed
	When the user chooses "Italy" from the dropdown for Country of origin
	And the user clicks Save and continue
	Then the Origin of the import page should be displayed, showing "Italy" as the Country of origin and Country from where consigned
	When the user clicks Save and continue
	Then Description of the goods How do you want to add your commodity details page should be displayed
	When the user selects 'Manual entry' option to add commodity details
	And the user clicks Save and continue
	Then the Description of the goods/Commodity page should be displayed
	When the user clicks Commodity code search tab
	And the user searches for the commodity code '12099130'
	Then the CHED PP commodity details should be populated '12099130' 'Salad beet seed or beetroot seed (Beta vulgaris var. conditiva)'
	When the user selects EPPO code 'BEASS' checkbox
	And the user clicks Save and continue
	Then What is the main reason for importing the consignment? page should be displayed
	When The user selects 'Internal market' radio option
	And the user clicks Save and continue
	Then the Notification Hub page should be displayed
	When the user clicks the Commodity hyperlink
	Then the Description of the goods/Commodity page should be displayed
	When the user selects the check box for the commodity code '12099130'
	And the user populates Number of packages as '10' for CHED PP commodity
	And the user selects type of package as 'Box' for CHED PP commodity
	And the user populates Quantity as '10' for CHED PP commodity
	And the user selects Quantity type as 'Kilograms' for CHED PP commodity
	And the user populates Net weight as '100' for CHED PP commodity
	And the user clicks Apply Button
	And the user clicks Save and continue
	Then the Additional details page should be displayed
	When the user enters the total gross weight '110'
	And the user clicks Save and continue
	Then Transport to the Border Control Post (BCP) page should be dislayed
	When the user populates the transport to the BCP details 'Heathrow Airport - GBLHR4PP' 'Eurobip' 'Road vehicle' 'YY10 KTP' 'No' 'Doc23456'
	And the user clicks Save and continue
	Then the Goods movement services page should be displayed
	When the user selects "No" for Are you using the Common Transit Convention (CTC)?
	And the user selects 'No' for Will the transport use the Goods Vehicle Movement Service (GVMS)?
	And the user clicks Save and continue
	Then the Contact details page should be displayed, pre-populated with the user's details
	When the user clicks Save and continue
	Then the Nominated contacts page should be displayed
	When the user clicks Save and continue
	Then the Accompanying documents page should be displayed
	When the user selects Document type 'Phytosanitary certificate'
	And the user enters Document reference 'PHYTOCERT123'
	And the user enters date of issue from last week
	And the user clicks on Add attachment link
	And the user uploads the document 'IPAFFS Test Document' in the format '.docx'
	Then the document 'IPAFFS Test Document' '.docx' is uploaded successfully
	When the user clicks Save and continue
	Then Importer, Packer, Delivery address and Consignor page should be displayed
	When the user verifies Importer details 'IPAFFS IDM Test' is pre-filled
	And the user clicks Add a delivery address link
	Then Search for an existing delivery address page should be displayed
	When the user selects one of the displayed delivery address "DEFRA"
	Then the chosen delivery address "DEFRA" should be displayed on the Traders page
	When the user clicks Add a consignor or exporter
	Then the Search for an existing consignor or exporter page should be displayed
	When the user selects a consignor or exporter "DEFRA"
	Then the chosen consignor or exporter should be displayed
	When the user clicks Save and continue
	Then the Review your notification page should be displayed
	When the user clicks Save and continue
	Then the Declaration page should be displayed
	When the user ticks the checkbox to declare that the information is true and correct
	And the user clicks Submit notification
	Then the Confirmation page should be displayed with the initial risk assessment
	And the user records the CHED Reference for 'Iteration_2B'
	# Validate via Risk Decision Report - APP-A (Total=1, Triggered=0)
	When I navigate to the Risk Engine application
	Then the Risk Engine Home page should be displayed
	When the user clicks the 'Reports' link from the Risk Engine header menu
	Then the Risk Engine Reports page should be displayed
	When the user clicks the CHED-PP reports link
	Then the CHED-PP reports page should be displayed
	When the user clicks the Risk decision report link
	Then the Risk decision report page should be displayed
	When the user enters the recorded CHED Reference for 'Iteration_2A' in the Risk decision search box and clicks Search
	Then the Risk decision report returns one matching record
	When the user clicks the Expand button for the CHED Reference of 'Iteration_2A'
	And the user clicks the Requests details link
	Then the Requests section is expanded with details from IPAFFS
	When the user clicks the Decision details link
	Then the Decision section contains a DecisionRule matching the recorded 'Iteration_2_RuleId' with the following values
		| Field          | Value         |
		| RuleType       | CommodityRule |
		| RegulatorType  | PHSIImport    |
		| Rate           | 1             |
		| Total          | 1             |
		| Triggered      | 0             |
		| IsTriggered    | false         |
	# Validate via Risk Decision Report - APP-B (Total=2, Triggered=1)
	When the user enters the recorded CHED Reference for 'Iteration_2B' in the Risk decision search box and clicks Search
	Then the Risk decision report returns one matching record
	When the user clicks the Expand button for the CHED Reference of 'Iteration_2B'
	And the user clicks the Requests details link
	Then the Requests section is expanded with details from IPAFFS
	When the user clicks the Decision details link
	Then the Decision section contains a DecisionRule matching the recorded 'Iteration_2_RuleId' with the following values
		| Field          | Value         |
		| RuleType       | CommodityRule |
		| RegulatorType  | PHSIImport    |
		| Rate           | 1             |
		| Total          | 2             |
		| Triggered      | 1             |
		| IsTriggered    | true          |
	And 'Iteration_2' is complete
	# ---------- Iteration 2: Complete ----------
	# ---------- Iteration 3: Start ----------
	# Locate and record the updated rule for commodity 060120
	When the user clicks the 'Reports' link from the Risk Engine header menu
	Then the Risk Engine Reports page should be displayed
	When the user clicks the CHED-PP reports link
	Then the CHED-PP reports page should be displayed
	When the user clicks the PHSI imports commodity rules report link
	Then the View all PHSI (Import) Commodity Rules report page should be displayed
	When the user enters '060120' in the PHSI import commodity rules search field
	And the user sorts the PHSI import commodity rules table by Id descending
	Then the top PHSI import commodity rule row should match the following details
		| Field                  | Value                                                                                                       |
		| Description            | Bulbs, tubers, tuberous roots, corms, crowns and rhizomes, in growth or in flower; chicory plants and roots |
		| Commodity code         | 060120                                                                                                      |
		| Name                   |                                                                                                             |
		| Eppo                   |                                                                                                             |
		| Intended Use           | Intended for final users                                                                                    |
		| Type                   | Plant                                                                                                       |
		| Woody/Non-woody?       | Non-woody                                                                                                   |
		| Indoor use/Outdoor use?| Outdoor use                                                                                                 |
		| Rate %                 | 30                                                                                                          |
		| Previous rate %        | 0                                                                                                           |
		| Permanent              | Yes                                                                                                         |
		| Start date             |                                                                                                             |
		| End date               |                                                                                                             |
		| Countries              | None                                                                                                        |
		| Country groups         | European Countries, Euro-Mediterranean Area, Third Countries                                                |
		| Country exceptions     | Djibouti                                                                                                    |
		| Document check aligned | No                                                                                                          |
		| Reason                 |                                                                                                             |
	And the user records the Id of the top PHSI import commodity rule row as 'Iteration_3_RuleId'
	# Submit a matching CHED-PP notification in IPAFFS (Monaco / 06012010 / Intended for final users)
	When I navigate to the IPAFF application
	Then the Your import notifications page is displayed
	When the user clicks Create a new notification
	Then the About the consignment/What are you importing? page should be displayed with radio buttons
	When the user chooses 'Plants, plant products and other objects' option
	And the user clicks Save and continue
	Then the Origin of the plants plant product or other objects page should be displayed
	When the user chooses "Monaco" from the dropdown for Country of origin
	And the user clicks Save and continue
	Then the Origin of the import page should be displayed, showing "Monaco" as the Country of origin and Country from where consigned
	When the user clicks Save and continue
	Then Description of the goods How do you want to add your commodity details page should be displayed
	When the user selects 'Manual entry' option to add commodity details
	And the user clicks Save and continue
	Then the Description of the goods/Commodity page should be displayed
	When the user clicks Commodity code search tab
	And the user searches for the commodity code '06012010'
	Then the CHED PP commodity details should be populated '06012010' 'Chicory plants and roots'
	When the user searches for EPPO code 'CICCA' and clicks add link
	Then Genus (and Species) 'Cichorium calvum' and EPPO code 'CICCA' should be populated in commodity page
	When the user clicks Save and continue
	Then What is the main reason for importing the consignment? page should be displayed
	When The user selects 'Internal market' radio option
	And the user clicks Save and continue
	Then the Notification Hub page should be displayed
	When the user clicks the Commodity hyperlink
	Then the Description of the goods/Commodity page should be displayed
	When the user selects the check box for the commodity code '06012010'
	And the user populates Number of packages as '10' for CHED PP commodity
	And the user selects type of package as 'Box' for CHED PP commodity
	And the user populates Quantity as '10' for CHED PP commodity
	And the user selects Quantity type as 'Kilograms' for CHED PP commodity
	And the user populates Net weight as '100' for CHED PP commodity
	And the user clicks Apply Button
	And the user selects Intended for final users as 'Yes' for CHED PP commodity '06012010'
	And the user clicks Save and continue
	Then the Additional details page should be displayed
	When the user enters the total gross weight '110'
	And the user clicks Save and continue
	Then Transport to the Border Control Post (BCP) page should be dislayed
	When the user populates the transport to the BCP details 'Heathrow Airport - GBLHR4PP' 'Eurobip' 'Road vehicle' 'YY10 KTP' 'No' 'Doc23456'
	And the user clicks Save and continue
	Then the Goods movement services page should be displayed
	When the user selects "No" for Are you using the Common Transit Convention (CTC)?
	And the user selects 'No' for Will the transport use the Goods Vehicle Movement Service (GVMS)?
	And the user clicks Save and continue
	Then the Contact details page should be displayed, pre-populated with the user's details
	When the user clicks Save and continue
	Then the Nominated contacts page should be displayed
	When the user clicks Save and continue
	Then the Accompanying documents page should be displayed
	When the user selects Document type 'Phytosanitary certificate'
	And the user enters Document reference 'PHYTOCERT123'
	And the user enters date of issue from last week
	And the user clicks on Add attachment link
	And the user uploads the document 'IPAFFS Test Document' in the format '.docx'
	Then the document 'IPAFFS Test Document' '.docx' is uploaded successfully
	When the user clicks Save and continue
	Then Importer, Packer, Delivery address and Consignor page should be displayed
	When the user verifies Importer details 'IPAFFS IDM Test' is pre-filled
	And the user clicks Add a delivery address link
	Then Search for an existing delivery address page should be displayed
	When the user selects one of the displayed delivery address "DEFRA"
	Then the chosen delivery address "DEFRA" should be displayed on the Traders page
	When the user clicks Add a consignor or exporter
	Then the Search for an existing consignor or exporter page should be displayed
	When the user selects a consignor or exporter "DEFRA"
	Then the chosen consignor or exporter should be displayed
	When the user clicks Save and continue
	Then the Review your notification page should be displayed
	When the user clicks Save and continue
	Then the Declaration page should be displayed
	When the user ticks the checkbox to declare that the information is true and correct
	And the user clicks Submit notification
	Then the Confirmation page should be displayed with the initial risk assessment
	And the user records the CHED Reference for 'Iteration_3'
	# Validate via Risk Decision Report
	When I navigate to the Risk Engine application
	Then the Risk Engine Home page should be displayed
	When the user clicks the 'Reports' link from the Risk Engine header menu
	Then the Risk Engine Reports page should be displayed
	When the user clicks the CHED-PP reports link
	Then the CHED-PP reports page should be displayed
	When the user clicks the Risk decision report link
	Then the Risk decision report page should be displayed
	When the user enters the recorded CHED Reference for 'Iteration_3' in the Risk decision search box and clicks Search
	Then the Risk decision report returns one matching record
	When the user clicks the Expand button for the CHED Reference of 'Iteration_3'
	And the user clicks the Requests details link
	Then the Requests section is expanded with details from IPAFFS
	When the user clicks the Decision details link
	Then the Decision section contains a DecisionRule matching the recorded 'Iteration_3_RuleId' with the following values
		| Field          | Value         |
		| RuleType       | CommodityRule |
		| RegulatorType  | PHSIImport    |
		| Rate           | 30            |
		| Total          | 1             |
		| Triggered      | 1             |
		| IsTriggered    | true          |
	And 'Iteration_3' is complete
	# ---------- Iteration 3: Complete ----------
	# ---------- Iteration 4: Start ----------
	# Locate and record the updated rule for commodity 08094090
	When the user clicks the 'Reports' link from the Risk Engine header menu
	Then the Risk Engine Reports page should be displayed
	When the user clicks the CHED-PP reports link
	Then the CHED-PP reports page should be displayed
	When the user clicks the PHSI imports commodity rules report link
	Then the View all PHSI (Import) Commodity Rules report page should be displayed
	When the user enters '08094090' in the PHSI import commodity rules search field
	And the user sorts the PHSI import commodity rules table by Id descending
	Then the top PHSI import commodity rule row should match the following details
		| Field                  | Value            |
		| Description            | Sloes            |
		| Commodity code         | 08094090         |
		| Name                   |                  |
		| Eppo                   |                  |
		| Intended Use           | None             |
		| Type                   | None             |
		| Woody/Non-woody?       | None             |
		| Indoor use/Outdoor use?| None             |
		| Rate %                 | 5                |
		| Previous rate %        | 0                |
		| Permanent              | Yes              |
		| Start date             |                  |
		| End date               |                  |
		| Countries              | Montserrat       |
		| Country groups         | EU Member States |
		| Country exceptions     | France, Germany  |
		| Document check aligned | Yes              |
		| Reason                 |                  |
	And the user records the Id of the top PHSI import commodity rule row as 'Iteration_4_RuleId'
	# Submit a matching CHED-PP notification in IPAFFS (Spain / 08094090)
	When I navigate to the IPAFF application
	Then the Your import notifications page is displayed
	When the user clicks Create a new notification
	Then the About the consignment/What are you importing? page should be displayed with radio buttons
	When the user chooses 'Plants, plant products and other objects' option
	And the user clicks Save and continue
	Then the Origin of the plants plant product or other objects page should be displayed
	When the user chooses "Spain" from the dropdown for Country of origin
	And the user clicks Save and continue
	Then the Origin of the import page should be displayed, showing "Spain" as the Country of origin and Country from where consigned
	When the user clicks Save and continue
	Then Description of the goods How do you want to add your commodity details page should be displayed
	When the user selects 'Manual entry' option to add commodity details
	And the user clicks Save and continue
	Then the Description of the goods/Commodity page should be displayed
	When the user clicks Commodity code search tab
	And the user searches for the commodity code '08094090'
	Then the CHED PP commodity details should be populated '08094090' 'Sloes'
	When the user searches for EPPO code 'PRNAF' and clicks add link
	Then Genus (and Species) 'Prunus africana' and EPPO code 'PRNAF' should be populated in commodity page
	When the user clicks Save and continue
	Then What is the main reason for importing the consignment? page should be displayed
	When The user selects 'Internal market' radio option
	And the user clicks Save and continue
	Then the Notification Hub page should be displayed
	When the user clicks the Commodity hyperlink
	Then the Description of the goods/Commodity page should be displayed
	When the user selects the check box for the commodity code '08094090'
	And the user populates Number of packages as '10' for CHED PP commodity
	And the user selects type of package as 'Box' for CHED PP commodity
	And the user populates Quantity as '10' for CHED PP commodity
	And the user selects Quantity type as 'Kilograms' for CHED PP commodity
	And the user populates Net weight as '100' for CHED PP commodity
	And the user clicks Apply Button
	And the user clicks Save and continue
	Then the Additional details page should be displayed
	When the user enters the total gross weight '110'
	And the user clicks Save and continue
	Then Transport to the Border Control Post (BCP) page should be dislayed
	When the user populates the transport to the BCP details 'Heathrow Airport - GBLHR4PP' 'Eurobip' 'Road vehicle' 'YY10 KTP' 'No' 'Doc23456'
	And the user clicks Save and continue
	Then the Goods movement services page should be displayed
	When the user selects "No" for Are you using the Common Transit Convention (CTC)?
	And the user selects 'No' for Will the transport use the Goods Vehicle Movement Service (GVMS)?
	And the user clicks Save and continue
	Then the Contact details page should be displayed, pre-populated with the user's details
	When the user clicks Save and continue
	Then the Nominated contacts page should be displayed
	When the user clicks Save and continue
	Then the Accompanying documents page should be displayed
	When the user selects Document type 'Phytosanitary certificate'
	And the user enters Document reference 'PHYTOCERT123'
	And the user enters date of issue from last week
	And the user clicks on Add attachment link
	And the user uploads the document 'IPAFFS Test Document' in the format '.docx'
	Then the document 'IPAFFS Test Document' '.docx' is uploaded successfully
	When the user clicks Save and continue
	Then Importer, Packer, Delivery address and Consignor page should be displayed
	When the user verifies Importer details 'IPAFFS IDM Test' is pre-filled
	And the user clicks Add a delivery address link
	Then Search for an existing delivery address page should be displayed
	When the user selects one of the displayed delivery address "DEFRA"
	Then the chosen delivery address "DEFRA" should be displayed on the Traders page
	When the user clicks Add a consignor or exporter
	Then the Search for an existing consignor or exporter page should be displayed
	When the user selects a consignor or exporter "DEFRA"
	Then the chosen consignor or exporter should be displayed
	When the user clicks Save and continue
	Then the Review your notification page should be displayed
	When the user clicks Save and continue
	Then the Declaration page should be displayed
	When the user ticks the checkbox to declare that the information is true and correct
	And the user clicks Submit notification
	Then the Confirmation page should be displayed with the initial risk assessment
	And the user records the CHED Reference for 'Iteration_4'
	# Validate via Risk Decision Report
	When I navigate to the Risk Engine application
	Then the Risk Engine Home page should be displayed
	When the user clicks the 'Reports' link from the Risk Engine header menu
	Then the Risk Engine Reports page should be displayed
	When the user clicks the CHED-PP reports link
	Then the CHED-PP reports page should be displayed
	When the user clicks the Risk decision report link
	Then the Risk decision report page should be displayed
	When the user enters the recorded CHED Reference for 'Iteration_4' in the Risk decision search box and clicks Search
	Then the Risk decision report returns one matching record
	When the user clicks the Expand button for the CHED Reference of 'Iteration_4'
	And the user clicks the Requests details link
	Then the Requests section is expanded with details from IPAFFS
	When the user clicks the Decision details link
	Then the Decision section contains a DecisionRule matching the recorded 'Iteration_4_RuleId' with the following values
		| Field          | Value         |
		| RuleType       | CommodityRule |
		| RegulatorType  | PHSIImport    |
		| Rate           | 5             |
		| Total          | 1             |
		| Triggered      | 1             |
		| IsTriggered    | true          |
	And 'Iteration_4' is complete
	# ---------- Iteration 4: Complete ----------
	# ---------- Iteration 5: Start ----------
	# Locate and record the updated rule for commodity 12040010
	When the user clicks the 'Reports' link from the Risk Engine header menu
	Then the Risk Engine Reports page should be displayed
	When the user clicks the CHED-PP reports link
	Then the CHED-PP reports page should be displayed
	When the user clicks the PHSI imports commodity rules report link
	Then the View all PHSI (Import) Commodity Rules report page should be displayed
	When the user enters '12040010' in the PHSI import commodity rules search field
	And the user sorts the PHSI import commodity rules table by Id descending
	Then the top PHSI import commodity rule row should match the following details
		| Field                  | Value               |
		| Description            | For sowing          |
		| Commodity code         | 12040010            |
		| Name                   | Linum usitatissimum |
		| Eppo                   | LIUUT               |
		| Intended Use           | Not Test/Trial      |
		| Type                   | Seed                |
		| Woody/Non-woody?       | None                |
		| Indoor use/Outdoor use?| None                |
		| Rate %                 | 0                   |
		| Previous rate %        | 10                  |
		| Permanent              | Yes                 |
		| Start date             |                     |
		| End date               |                     |
		| Countries              | Togo                |
		| Country groups         | None                |
		| Country exceptions     | None                |
		| Document check aligned | No                  |
		| Reason                 |                     |
	And the user records the Id of the top PHSI import commodity rule row as 'Iteration_5_RuleId'
	# Submit a matching CHED-PP notification in IPAFFS (Togo / 12040010 / LIUUT)
	When I navigate to the IPAFF application
	Then the Your import notifications page is displayed
	When the user clicks Create a new notification
	Then the About the consignment/What are you importing? page should be displayed with radio buttons
	When the user chooses 'Plants, plant products and other objects' option
	And the user clicks Save and continue
	Then the Origin of the plants plant product or other objects page should be displayed
	When the user chooses "Togo" from the dropdown for Country of origin
	And the user clicks Save and continue
	Then the Origin of the import page should be displayed, showing "Togo" as the Country of origin and Country from where consigned
	When the user clicks Save and continue
	Then Description of the goods How do you want to add your commodity details page should be displayed
	When the user selects 'Manual entry' option to add commodity details
	And the user clicks Save and continue
	Then the Description of the goods/Commodity page should be displayed
	When the user clicks Commodity code search tab
	And the user searches for the commodity code '12040010'
	Then the CHED PP commodity details should be populated '12040010' 'For sowing'
	When the user selects EPPO code 'LIUUT' checkbox
	And the user clicks Save and continue
	Then What is the main reason for importing the consignment? page should be displayed
	When The user selects 'Internal market' radio option
	And the user clicks Save and continue
	Then the Notification Hub page should be displayed
	When the user clicks the Commodity hyperlink
	Then the Description of the goods/Commodity page should be displayed
	When the user selects the check box for the commodity code '12040010'
	And the user populates Number of packages as '10' for CHED PP commodity
	And the user selects type of package as 'Box' for CHED PP commodity
	And the user populates Quantity as '10' for CHED PP commodity
	And the user selects Quantity type as 'Kilograms' for CHED PP commodity
	And the user populates Net weight as '100' for CHED PP commodity
	And the user clicks Apply Button
	And the user clicks Save and continue
	Then the Additional details page should be displayed
	When the user enters the total gross weight '110'
	And the user clicks Save and continue
	Then Transport to the Border Control Post (BCP) page should be dislayed
	When the user populates the transport to the BCP details 'Heathrow Airport - GBLHR4PP' 'Eurobip' 'Road vehicle' 'YY10 KTP' 'No' 'Doc23456'
	And the user clicks Save and continue
	Then the Goods movement services page should be displayed
	When the user selects "No" for Are you using the Common Transit Convention (CTC)?
	And the user selects 'No' for Will the transport use the Goods Vehicle Movement Service (GVMS)?
	And the user clicks Save and continue
	Then the Contact details page should be displayed, pre-populated with the user's details
	When the user clicks Save and continue
	Then the Nominated contacts page should be displayed
	When the user clicks Save and continue
	Then the Accompanying documents page should be displayed
	When the user selects Document type 'Phytosanitary certificate'
	And the user enters Document reference 'PHYTOCERT123'
	And the user enters date of issue from last week
	And the user clicks on Add attachment link
	And the user uploads the document 'IPAFFS Test Document' in the format '.docx'
	Then the document 'IPAFFS Test Document' '.docx' is uploaded successfully
	When the user clicks Save and continue
	Then Importer, Packer, Delivery address and Consignor page should be displayed
	When the user verifies Importer details 'IPAFFS IDM Test' is pre-filled
	And the user clicks Add a delivery address link
	Then Search for an existing delivery address page should be displayed
	When the user selects one of the displayed delivery address "DEFRA"
	Then the chosen delivery address "DEFRA" should be displayed on the Traders page
	When the user clicks Add a consignor or exporter
	Then the Search for an existing consignor or exporter page should be displayed
	When the user selects a consignor or exporter "DEFRA"
	Then the chosen consignor or exporter should be displayed
	When the user clicks Save and continue
	Then the Review your notification page should be displayed
	When the user clicks Save and continue
	Then the Declaration page should be displayed
	When the user ticks the checkbox to declare that the information is true and correct
	And the user clicks Submit notification
	Then the Confirmation page should be displayed with the initial risk assessment
	And the user records the CHED Reference for 'Iteration_5'
	# Validate via Risk Decision Report (Rate 0 - rule must still appear; IsTriggered false)
	When I navigate to the Risk Engine application
	Then the Risk Engine Home page should be displayed
	When the user clicks the 'Reports' link from the Risk Engine header menu
	Then the Risk Engine Reports page should be displayed
	When the user clicks the CHED-PP reports link
	Then the CHED-PP reports page should be displayed
	When the user clicks the Risk decision report link
	Then the Risk decision report page should be displayed
	When the user enters the recorded CHED Reference for 'Iteration_5' in the Risk decision search box and clicks Search
	Then the Risk decision report returns one matching record
	When the user clicks the Expand button for the CHED Reference of 'Iteration_5'
	And the user clicks the Requests details link
	Then the Requests section is expanded with details from IPAFFS
	When the user clicks the Decision details link
	Then the Decision section contains a DecisionRule matching the recorded 'Iteration_5_RuleId' with the following values
		| Field          | Value         |
		| RuleType       | CommodityRule |
		| RegulatorType  | PHSIImport    |
		| Rate           | 0             |
		| Total          | 1             |
		| Triggered      | 0             |
		| IsTriggered    | false         |
	And 'Iteration_5' is complete
	# ---------- Iteration 5: Complete ----------
	# Delete the 5 rules created by the initial bulk upload
	When the user clicks the 'Reports' link from the Risk Engine header menu
	Then the Risk Engine Reports page should be displayed
	When the user clicks the CHED-PP reports link
	Then the CHED-PP reports page should be displayed
	When the user clicks the PHSI imports commodity rules report link
	Then the View all PHSI (Import) Commodity Rules report page should be displayed
	And the PHSI import commodity rules table Id column should be sorted in descending order
	When the user ticks the Select to Delete checkbox for PHSI import commodity rule Id recorded as 'Iteration_1_RuleId'
	And the user ticks the Select to Delete checkbox for PHSI import commodity rule Id recorded as 'Iteration_2_RuleId'
	And the user ticks the Select to Delete checkbox for PHSI import commodity rule Id recorded as 'Iteration_3_RuleId'
	And the user ticks the Select to Delete checkbox for PHSI import commodity rule Id recorded as 'Iteration_4_RuleId'
	And the user ticks the Select to Delete checkbox for PHSI import commodity rule Id recorded as 'Iteration_5_RuleId'
	Then the info banner should display '5 rules selected across all pages' on the View all PHSI (Import) Commodity Rules report page
	When the user clicks the Delete Rules button on the View all PHSI (Import) Commodity Rules report page
	Then the Confirm rule deletion dialog should be displayed with 5 rules selected for deletion on the View all PHSI (Import) Commodity Rules report page
	When the user clicks the Delete rules button on the confirmation dialog on the View all PHSI (Import) Commodity Rules report page
	Then the Confirm rule deletion dialog should be closed on the View all PHSI (Import) Commodity Rules report page
	And the PHSI import commodity rule Id recorded as 'Iteration_1_RuleId' should no longer be present in the rules table
	And the PHSI import commodity rule Id recorded as 'Iteration_2_RuleId' should no longer be present in the rules table
	And the PHSI import commodity rule Id recorded as 'Iteration_3_RuleId' should no longer be present in the rules table
	And the PHSI import commodity rule Id recorded as 'Iteration_4_RuleId' should no longer be present in the rules table
	And the PHSI import commodity rule Id recorded as 'Iteration_5_RuleId' should no longer be present in the rules table
	And the PHSI import commodity rules search field should be empty
	And the PHSI import commodity rules table Id column should be sorted in descending order
	When the user scrolls to the bottom of the View all PHSI (Import) Commodity Rules report page
	Then the count of PHSI import commodity rules should be 5 less than 'InitialRuleCount'

@SPS-9449
Scenario: New HMI import commodity rule for CHEDPP - SPS-9449
	# Create a new HMI import commodity rule
	Given that I navigate to the Risk Engine application
	When I have provided the Risk Engine admin credentials and signed in
	Then the Risk Engine Home page should be displayed
	When the user clicks the 'CHED-PP' link from the Risk Engine header menu
	Then the CHED-PP imports and exports page should be displayed
	When the user clicks the HMI import commodity rules link
	Then the HMI (Import) - Commodity Rules page should be displayed
	When the user selects 'Zambia' from the country dropdown on the HMI import commodity rules page
	And the user searches for commodity '07096010' with name 'Capsicum annuum' on the HMI import commodity rules page
	And the user sets the inspection rate to 50 on the HMI import commodity rules page
	And the user ensures the Permanent checkbox is checked on the HMI import commodity rules page
	And the user clicks the Confirm and send button on the HMI import commodity rules page
	Then the Confirmation of rate change page should be displayed with the following details
		| Field                | Value            |
		| From                 | 0%               |
		| To                   | 50%              |
		| Name                 | Capsicum annuum  |
		| Class name           | N/A              |
		| Description          | Sweet peppers    |
		| Commodity code       | 0709601000       |
		| IPAFFS code          | 07096010         |
		| EPPO code            | CPSAN            |
		| Visible in IPAFFS    | Yes              |
		| Selectable in IPAFFS | Yes              |
	When the user clicks the Confirm and send button on the confirmation of rate change page
	Then the Rule change complete page should be displayed
	# Verify the rule in the HMI imports commodity rules report
	When the user clicks the 'Reports' link from the Risk Engine header menu
	Then the Risk Engine Reports page should be displayed
	When the user clicks the CHED-PP reports link
	Then the CHED-PP reports page should be displayed
	When the user clicks the HMI imports commodity rules report link
	Then the View all HMI (Import) Commodity Rules report page should be displayed
	When the user scrolls to the bottom of the HMI (Import) Commodity Rules report page
	Then the HMI import commodity rule count is recorded as 'HMIRuleCount'
	When the user enters '07096010' in the HMI import commodity rules search field
	And the user sorts the HMI import commodity rules table by Id descending
	Then the top HMI import commodity rule row should match the following details
		| Field           | Value         |
		| Description     | Sweet peppers |
		| EPPO            | CPSAN         |
		| Commodity code  | 07096010      |
		| Rate %          | 50            |
		| Previous rate % | 0             |
		| Countries       | Zambia        |
		| Permanent       | Yes           |
		| Start date      |               |
		| End date        |               |
	And the user records the Id of the top HMI import commodity rule row as 'NewHMIRuleId'
	# Submit 4 matching CHED-PP notifications in IPAFFS (Zambia / 07096010 / Sweet peppers / CPSAN / Capsicum annuum)
	# --- APP-A ---
	When I navigate to the IPAFF application
	Then I should see type of Gateway login page
	And I have selected "Sign in with Government Gateway" as login type
	When I click Continue button from How do you want to sign in page
	Then I should redirected to the IPAFF Sign in using Government Gateway page
	When I have provided the IPAFF Trader credentials and signin
	Then the user should be logged into Notification page
	When the user clicks Create a new notification
	Then the About the consignment/What are you importing? page should be displayed with radio buttons
	When the user chooses 'Plants, plant products and other objects' option
	And the user clicks Save and continue
	Then the Origin of the plants plant product or other objects page should be displayed
	When the user chooses "Zambia" from the dropdown for Country of origin
	And the user clicks Save and continue
	Then the Origin of the import page should be displayed, showing "Zambia" as the Country of origin and Country from where consigned
	When the user clicks Save and continue
	Then Description of the goods How do you want to add your commodity details page should be displayed
	When the user selects 'Manual entry' option to add commodity details
	And the user clicks Save and continue
	Then the Description of the goods/Commodity page should be displayed
	When the user clicks Commodity code search tab
	And the user searches for the commodity code '07096010'
	Then the CHED PP commodity details should be populated '07096010' 'Sweet peppers'
	When the user selects EPPO code 'CPSAN' checkbox
	And the user clicks Save and continue
	Then the Description of the goods Variety and class of commodity should be displayed
	When the user select 'Class I' class of EPPO code 'CPSAN'
	And the user clicks Save and continue
	Then the selected commodity 'Sweet peppers' should be displayed with Commodity code '07096010' and Genus 'Capsicum annuum' and EPPO code 'CPSAN' and Class 'Class I' and Variety 'None'
	When the user clicks Save and continue
	Then What is the main reason for importing the consignment? page should be displayed
	When The user selects 'Internal market' radio option
	And the user clicks Save and continue
	Then the Notification Hub page should be displayed
	When the user clicks the Commodity hyperlink
	Then the Description of the goods/Commodity page should be displayed
	When the user selects the check box for the commodity code '07096010'
	And the user populates Number of packages as '10' for CHED PP commodity
	And the user selects type of package as 'Box' for CHED PP commodity
	And the user populates Quantity as '10' for CHED PP commodity
	And the user selects Quantity type as 'Kilograms' for CHED PP commodity
	And the user populates Net weight as '100' for CHED PP commodity
	And the user clicks Apply Button
	And the user clicks Save and continue
	Then the Additional details page should be displayed
	When the user enters the total gross weight '110'
	And the user clicks Save and continue
	Then Transport to the Border Control Post (BCP) page should be dislayed
	When the user populates the transport to the BCP details 'Heathrow Airport - GBLHR4PP' 'Eurobip' 'Road vehicle' 'YY10 KTP' 'No' 'Doc23456'
	And the user clicks Save and continue
	Then the Goods movement services page should be displayed
	When the user selects "No" for Are you using the Common Transit Convention (CTC)?
	And the user selects 'No' for Will the transport use the Goods Vehicle Movement Service (GVMS)?
	And the user clicks Save and continue
	Then the Contact details page should be displayed, pre-populated with the user's details
	When the user clicks Save and continue
	Then the Nominated contacts page should be displayed
	When the user clicks Save and continue
	Then the Accompanying documents page should be displayed
	When the user selects Document type 'Phytosanitary certificate'
	And the user enters Document reference 'PHYTOCERT123'
	And the user enters date of issue from last week
	And the user clicks on Add attachment link
	And the user uploads the document 'IPAFFS Test Document' in the format '.docx'
	Then the document 'IPAFFS Test Document' '.docx' is uploaded successfully
	When the user clicks Save and continue
	Then Importer, Packer, Delivery address and Consignor page should be displayed
	When the user verifies Importer details 'IPAFFS IDM Test' is pre-filled
	And the user clicks Add a delivery address link
	Then Search for an existing delivery address page should be displayed
	When the user selects one of the displayed delivery address "DEFRA"
	Then the chosen delivery address "DEFRA" should be displayed on the Traders page
	When the user clicks Add a consignor or exporter
	Then the Search for an existing consignor or exporter page should be displayed
	When the user selects a consignor or exporter "DEFRA"
	Then the chosen consignor or exporter should be displayed
	When the user clicks Save and continue
	Then the Review your notification page should be displayed
	When the user clicks Save and continue
	Then the Declaration page should be displayed
	When the user ticks the checkbox to declare that the information is true and correct
	And the user clicks Submit notification
	Then the Confirmation page should be displayed with the initial risk assessment
	And the user records the CHED Reference for 'APP_A'
	# --- APP-B ---
	When I navigate to the IPAFF application
	Then the Your import notifications page is displayed
	When the user clicks Create a new notification	
	Then the About the consignment/What are you importing? page should be displayed with radio buttons
	When the user chooses 'Plants, plant products and other objects' option
	And the user clicks Save and continue
	Then the Origin of the plants plant product or other objects page should be displayed
	When the user chooses "Zambia" from the dropdown for Country of origin
	And the user clicks Save and continue
	Then the Origin of the import page should be displayed, showing "Zambia" as the Country of origin and Country from where consigned
	When the user clicks Save and continue
	Then Description of the goods How do you want to add your commodity details page should be displayed
	When the user selects 'Manual entry' option to add commodity details
	And the user clicks Save and continue
	Then the Description of the goods/Commodity page should be displayed
	When the user clicks Commodity code search tab
	And the user searches for the commodity code '07096010'
	Then the CHED PP commodity details should be populated '07096010' 'Sweet peppers'
	When the user selects EPPO code 'CPSAN' checkbox
	And the user clicks Save and continue
	Then the Description of the goods Variety and class of commodity should be displayed
	When the user select 'Class I' class of EPPO code 'CPSAN'
	And the user clicks Save and continue
	Then the selected commodity 'Sweet peppers' should be displayed with Commodity code '07096010' and Genus 'Capsicum annuum' and EPPO code 'CPSAN' and Class 'Class I' and Variety 'None'
	When the user clicks Save and continue
	Then What is the main reason for importing the consignment? page should be displayed
	When The user selects 'Internal market' radio option
	And the user clicks Save and continue
	Then the Notification Hub page should be displayed
	When the user clicks the Commodity hyperlink
	Then the Description of the goods/Commodity page should be displayed
	When the user selects the check box for the commodity code '07096010'
	And the user populates Number of packages as '10' for CHED PP commodity
	And the user selects type of package as 'Box' for CHED PP commodity
	And the user populates Quantity as '10' for CHED PP commodity
	And the user selects Quantity type as 'Kilograms' for CHED PP commodity
	And the user populates Net weight as '100' for CHED PP commodity
	And the user clicks Apply Button
	And the user clicks Save and continue
	Then the Additional details page should be displayed
	When the user enters the total gross weight '110'
	And the user clicks Save and continue
	Then Transport to the Border Control Post (BCP) page should be dislayed
	When the user populates the transport to the BCP details 'Heathrow Airport - GBLHR4PP' 'Eurobip' 'Road vehicle' 'YY10 KTP' 'No' 'Doc23456'
	And the user clicks Save and continue
	Then the Goods movement services page should be displayed
	When the user selects "No" for Are you using the Common Transit Convention (CTC)?
	And the user selects 'No' for Will the transport use the Goods Vehicle Movement Service (GVMS)?
	And the user clicks Save and continue
	Then the Contact details page should be displayed, pre-populated with the user's details
	When the user clicks Save and continue
	Then the Nominated contacts page should be displayed
	When the user clicks Save and continue
	Then the Accompanying documents page should be displayed
	When the user selects Document type 'Phytosanitary certificate'
	And the user enters Document reference 'PHYTOCERT123'
	And the user enters date of issue from last week
	And the user clicks on Add attachment link
	And the user uploads the document 'IPAFFS Test Document' in the format '.docx'
	Then the document 'IPAFFS Test Document' '.docx' is uploaded successfully
	When the user clicks Save and continue
	Then Importer, Packer, Delivery address and Consignor page should be displayed
	When the user verifies Importer details 'IPAFFS IDM Test' is pre-filled
	And the user clicks Add a delivery address link
	Then Search for an existing delivery address page should be displayed
	When the user selects one of the displayed delivery address "DEFRA"
	Then the chosen delivery address "DEFRA" should be displayed on the Traders page
	When the user clicks Add a consignor or exporter
	Then the Search for an existing consignor or exporter page should be displayed
	When the user selects a consignor or exporter "DEFRA"
	Then the chosen consignor or exporter should be displayed
	When the user clicks Save and continue
	Then the Review your notification page should be displayed
	When the user clicks Save and continue
	Then the Declaration page should be displayed
	When the user ticks the checkbox to declare that the information is true and correct
	And the user clicks Submit notification
	Then the Confirmation page should be displayed with the initial risk assessment
	And the user records the CHED Reference for 'APP_B'
	# --- APP-C ---
	When I navigate to the IPAFF application
	Then the Your import notifications page is displayed
	When the user clicks Create a new notification	
	Then the About the consignment/What are you importing? page should be displayed with radio buttons
	When the user chooses 'Plants, plant products and other objects' option
	And the user clicks Save and continue
	Then the Origin of the plants plant product or other objects page should be displayed
	When the user chooses "Zambia" from the dropdown for Country of origin
	And the user clicks Save and continue
	Then the Origin of the import page should be displayed, showing "Zambia" as the Country of origin and Country from where consigned
	When the user clicks Save and continue
	Then Description of the goods How do you want to add your commodity details page should be displayed
	When the user selects 'Manual entry' option to add commodity details
	And the user clicks Save and continue
	Then the Description of the goods/Commodity page should be displayed
	When the user clicks Commodity code search tab
	And the user searches for the commodity code '07096010'
	Then the CHED PP commodity details should be populated '07096010' 'Sweet peppers'
	When the user selects EPPO code 'CPSAN' checkbox
	And the user clicks Save and continue
	Then the Description of the goods Variety and class of commodity should be displayed
	When the user select 'Class I' class of EPPO code 'CPSAN'
	And the user clicks Save and continue
	Then the selected commodity 'Sweet peppers' should be displayed with Commodity code '07096010' and Genus 'Capsicum annuum' and EPPO code 'CPSAN' and Class 'Class I' and Variety 'None'
	When the user clicks Save and continue
	Then What is the main reason for importing the consignment? page should be displayed
	When The user selects 'Internal market' radio option
	And the user clicks Save and continue
	Then the Notification Hub page should be displayed
	When the user clicks the Commodity hyperlink
	Then the Description of the goods/Commodity page should be displayed
	When the user selects the check box for the commodity code '07096010'
	And the user populates Number of packages as '10' for CHED PP commodity
	And the user selects type of package as 'Box' for CHED PP commodity
	And the user populates Quantity as '10' for CHED PP commodity
	And the user selects Quantity type as 'Kilograms' for CHED PP commodity
	And the user populates Net weight as '100' for CHED PP commodity
	And the user clicks Apply Button
	And the user clicks Save and continue
	Then the Additional details page should be displayed
	When the user enters the total gross weight '110'
	And the user clicks Save and continue
	Then Transport to the Border Control Post (BCP) page should be dislayed
	When the user populates the transport to the BCP details 'Heathrow Airport - GBLHR4PP' 'Eurobip' 'Road vehicle' 'YY10 KTP' 'No' 'Doc23456'
	And the user clicks Save and continue
	Then the Goods movement services page should be displayed
	When the user selects "No" for Are you using the Common Transit Convention (CTC)?
	And the user selects 'No' for Will the transport use the Goods Vehicle Movement Service (GVMS)?
	And the user clicks Save and continue
	Then the Contact details page should be displayed, pre-populated with the user's details
	When the user clicks Save and continue
	Then the Nominated contacts page should be displayed
	When the user clicks Save and continue
	Then the Accompanying documents page should be displayed
	When the user selects Document type 'Phytosanitary certificate'
	And the user enters Document reference 'PHYTOCERT123'
	And the user enters date of issue from last week
	And the user clicks on Add attachment link
	And the user uploads the document 'IPAFFS Test Document' in the format '.docx'
	Then the document 'IPAFFS Test Document' '.docx' is uploaded successfully
	When the user clicks Save and continue
	Then Importer, Packer, Delivery address and Consignor page should be displayed
	When the user verifies Importer details 'IPAFFS IDM Test' is pre-filled
	And the user clicks Add a delivery address link
	Then Search for an existing delivery address page should be displayed
	When the user selects one of the displayed delivery address "DEFRA"
	Then the chosen delivery address "DEFRA" should be displayed on the Traders page
	When the user clicks Add a consignor or exporter
	Then the Search for an existing consignor or exporter page should be displayed
	When the user selects a consignor or exporter "DEFRA"
	Then the chosen consignor or exporter should be displayed
	When the user clicks Save and continue
	Then the Review your notification page should be displayed
	When the user clicks Save and continue
	Then the Declaration page should be displayed
	When the user ticks the checkbox to declare that the information is true and correct
	And the user clicks Submit notification
	Then the Confirmation page should be displayed with the initial risk assessment
	And the user records the CHED Reference for 'APP_C'
	# --- APP-D ---
	When I navigate to the IPAFF application
	Then the Your import notifications page is displayed
	When the user clicks Create a new notification	
	Then the About the consignment/What are you importing? page should be displayed with radio buttons
	When the user chooses 'Plants, plant products and other objects' option
	And the user clicks Save and continue
	Then the Origin of the plants plant product or other objects page should be displayed
	When the user chooses "Zambia" from the dropdown for Country of origin
	And the user clicks Save and continue
	Then the Origin of the import page should be displayed, showing "Zambia" as the Country of origin and Country from where consigned
	When the user clicks Save and continue
	Then Description of the goods How do you want to add your commodity details page should be displayed
	When the user selects 'Manual entry' option to add commodity details
	And the user clicks Save and continue
	Then the Description of the goods/Commodity page should be displayed
	When the user clicks Commodity code search tab
	And the user searches for the commodity code '07096010'
	Then the CHED PP commodity details should be populated '07096010' 'Sweet peppers'
	When the user selects EPPO code 'CPSAN' checkbox
	And the user clicks Save and continue
	Then the Description of the goods Variety and class of commodity should be displayed
	When the user select 'Class I' class of EPPO code 'CPSAN'
	And the user clicks Save and continue
	Then the selected commodity 'Sweet peppers' should be displayed with Commodity code '07096010' and Genus 'Capsicum annuum' and EPPO code 'CPSAN' and Class 'Class I' and Variety 'None'
	When the user clicks Save and continue
	Then What is the main reason for importing the consignment? page should be displayed
	When The user selects 'Internal market' radio option
	And the user clicks Save and continue
	Then the Notification Hub page should be displayed
	When the user clicks the Commodity hyperlink
	Then the Description of the goods/Commodity page should be displayed
	When the user selects the check box for the commodity code '07096010'
	And the user populates Number of packages as '10' for CHED PP commodity
	And the user selects type of package as 'Box' for CHED PP commodity
	And the user populates Quantity as '10' for CHED PP commodity
	And the user selects Quantity type as 'Kilograms' for CHED PP commodity
	And the user populates Net weight as '100' for CHED PP commodity
	And the user clicks Apply Button
	And the user clicks Save and continue
	Then the Additional details page should be displayed
	When the user enters the total gross weight '110'
	And the user clicks Save and continue
	Then Transport to the Border Control Post (BCP) page should be dislayed
	When the user populates the transport to the BCP details 'Heathrow Airport - GBLHR4PP' 'Eurobip' 'Road vehicle' 'YY10 KTP' 'No' 'Doc23456'
	And the user clicks Save and continue
	Then the Goods movement services page should be displayed
	When the user selects "No" for Are you using the Common Transit Convention (CTC)?
	And the user selects 'No' for Will the transport use the Goods Vehicle Movement Service (GVMS)?
	And the user clicks Save and continue
	Then the Contact details page should be displayed, pre-populated with the user's details
	When the user clicks Save and continue
	Then the Nominated contacts page should be displayed
	When the user clicks Save and continue
	Then the Accompanying documents page should be displayed
	When the user selects Document type 'Phytosanitary certificate'
	And the user enters Document reference 'PHYTOCERT123'
	And the user enters date of issue from last week
	And the user clicks on Add attachment link
	And the user uploads the document 'IPAFFS Test Document' in the format '.docx'
	Then the document 'IPAFFS Test Document' '.docx' is uploaded successfully
	When the user clicks Save and continue
	Then Importer, Packer, Delivery address and Consignor page should be displayed
	When the user verifies Importer details 'IPAFFS IDM Test' is pre-filled
	And the user clicks Add a delivery address link
	Then Search for an existing delivery address page should be displayed
	When the user selects one of the displayed delivery address "DEFRA"
	Then the chosen delivery address "DEFRA" should be displayed on the Traders page
	When the user clicks Add a consignor or exporter
	Then the Search for an existing consignor or exporter page should be displayed
	When the user selects a consignor or exporter "DEFRA"
	Then the chosen consignor or exporter should be displayed
	When the user clicks Save and continue
	Then the Review your notification page should be displayed
	When the user clicks Save and continue
	Then the Declaration page should be displayed
	When the user ticks the checkbox to declare that the information is true and correct
	And the user clicks Submit notification
	Then the Confirmation page should be displayed with the initial risk assessment
	And the user records the CHED Reference for 'APP_D'
	# Validate via Risk Decision Report - APP-A (Total=1, Triggered=1, IsTriggered=true)
	When I navigate to the Risk Engine application
	Then the Risk Engine Home page should be displayed
	When the user clicks the 'Reports' link from the Risk Engine header menu
	Then the Risk Engine Reports page should be displayed
	When the user clicks the CHED-PP reports link
	Then the CHED-PP reports page should be displayed
	When the user clicks the Risk decision report link
	Then the Risk decision report page should be displayed
	When the user enters the recorded CHED Reference for 'APP_A' in the Risk decision search box and clicks Search
	Then the Risk decision report returns one matching record
	When the user clicks the Expand button for the CHED Reference of 'APP_A'
	And the user clicks the Requests details link
	Then the Requests section is expanded with details from IPAFFS
	When the user clicks the Decision details link
	Then the Decision section contains a DecisionRule matching the recorded 'NewHMIRuleId' with the following values
		| Field          | Value         |
		| RuleType       | CommodityRule |
		| RegulatorType  | HMIImport     |
		| Rate           | 50            |
		| Total          | 1             |
		| Triggered      | 1             |
		| IsTriggered    | true          |
	And 'APP_A' is complete
	# Validate via Risk Decision Report - APP-B (Total=2, Triggered=1, IsTriggered=false)
	When the user enters the recorded CHED Reference for 'APP_B' in the Risk decision search box and clicks Search
	Then the Risk decision report returns one matching record
	When the user clicks the Expand button for the CHED Reference of 'APP_B'
	And the user clicks the Requests details link
	Then the Requests section is expanded with details from IPAFFS
	When the user clicks the Decision details link
	Then the Decision section contains a DecisionRule matching the recorded 'NewHMIRuleId' with the following values
		| Field          | Value         |
		| RuleType       | CommodityRule |
		| RegulatorType  | HMIImport     |
		| Rate           | 50            |
		| Total          | 2             |
		| Triggered      | 1             |
		| IsTriggered    | false         |
	And 'APP_B' is complete
	# Validate via Risk Decision Report - APP-C (Total=3, Triggered=1, IsTriggered=false)
	When the user enters the recorded CHED Reference for 'APP_C' in the Risk decision search box and clicks Search
	Then the Risk decision report returns one matching record
	When the user clicks the Expand button for the CHED Reference of 'APP_C'
	And the user clicks the Requests details link
	Then the Requests section is expanded with details from IPAFFS
	When the user clicks the Decision details link
	Then the Decision section contains a DecisionRule matching the recorded 'NewHMIRuleId' with the following values
		| Field          | Value         |
		| RuleType       | CommodityRule |
		| RegulatorType  | HMIImport     |
		| Rate           | 50            |
		| Total          | 3             |
		| Triggered      | 1             |
		| IsTriggered    | false         |
	And 'APP_C' is complete
	# Validate via Risk Decision Report - APP-D (Total=4, Triggered=2, IsTriggered=true)
	When the user enters the recorded CHED Reference for 'APP_D' in the Risk decision search box and clicks Search
	Then the Risk decision report returns one matching record
	When the user clicks the Expand button for the CHED Reference of 'APP_D'
	And the user clicks the Requests details link
	Then the Requests section is expanded with details from IPAFFS
	When the user clicks the Decision details link
	Then the Decision section contains a DecisionRule matching the recorded 'NewHMIRuleId' with the following values
		| Field          | Value         |
		| RuleType       | CommodityRule |
		| RegulatorType  | HMIImport     |
		| Rate           | 50            |
		| Total          | 4             |
		| Triggered      | 2             |
		| IsTriggered    | true          |
	And 'APP_D' is complete
	# Delete the rule created by this test
	When the user clicks the 'Reports' link from the Risk Engine header menu
	Then the Risk Engine Reports page should be displayed
	When the user clicks the CHED-PP reports link
	Then the CHED-PP reports page should be displayed
	When the user clicks the HMI imports commodity rules report link
	Then the View all HMI (Import) Commodity Rules report page should be displayed
	When the user enters '07096010' in the HMI import commodity rules search field
	And the user sorts the HMI import commodity rules table by Id descending
	And the user ticks the Select to Delete checkbox for HMI import commodity rule Id recorded as 'NewHMIRuleId'
	Then the info banner should display '1 rule selected across all pages' on the View all HMI (Import) Commodity Rules page
	When the user clicks the Delete Rules button on the View all HMI (Import) Commodity Rules page
	Then the Confirm rule deletion dialog should be displayed with 1 rules selected for deletion on the View all HMI (Import) Commodity Rules page
	When the user clicks the Delete rules button on the confirmation dialog on the View all HMI (Import) Commodity Rules page
	Then the Confirm rule deletion dialog should be closed on the View all HMI (Import) Commodity Rules page
	And the HMI import commodity rule Id recorded as 'NewHMIRuleId' should no longer be present in the rules table
	When the user scrolls to the bottom of the HMI (Import) Commodity Rules report page
	Then the HMI import commodity rule count should be 1 less than 'HMIRuleCount'

@SPS-9450
Scenario: New PHSI import commodity rule for CHEDPP - SPS-9450
	# Create a new PHSI import commodity rule
	Given that I navigate to the Risk Engine application
	When I have provided the Risk Engine admin credentials and signed in
	Then the Risk Engine Home page should be displayed
	When the user clicks the 'CHED-PP' link from the Risk Engine header menu
	Then the CHED-PP imports and exports page should be displayed
	When the user clicks the PHSI individual commodity rules link
	Then the PHSI (Import) Commodity Rules page should be displayed
	When the user searches for commodity '06042020' with name 'Abies alba' on the PHSI import commodity rules page
	And the user selects 'Zambia' from the Countries dropdown on the PHSI import commodity rules page
	And the user sets the inspection rate to 50 on the PHSI import commodity rules page
	And the user ensures the Permanent checkbox is checked on the PHSI import commodity rules page
	And the user ensures the Alignment of inspections checkbox is checked on the PHSI import commodity rules page
	And the user clicks the Confirm and send button on the PHSI import commodity rules page
	Then the Confirmation of rate change page should be displayed with the following details
		| Field                | Value           |
		| From                 | 0%              |
		| To                   | 50%             |
		| Name                 | Abies alba      |
		| Class name           | N/A             |
		| Description          | Christmas trees |
		| Commodity code       | 0604202000      |
		| IPAFFS code          | 06042020        |
		| EPPO code            | ABIAL           |
		| Visible in IPAFFS    | Yes             |
		| Selectable in IPAFFS | Yes             |
	When the user clicks the Confirm and send button on the confirmation of rate change page
	Then the Rule change complete page should be displayed
	# Verify the rule in the PHSI imports commodity rules report
	When the user clicks the 'Reports' link from the Risk Engine header menu
	Then the Risk Engine Reports page should be displayed
	When the user clicks the CHED-PP reports link
	Then the CHED-PP reports page should be displayed
	When the user clicks the PHSI imports commodity rules report link
	Then the View all PHSI (Import) Commodity Rules report page should be displayed
	When the user scrolls to the bottom of the View all PHSI (Import) Commodity Rules report page
	Then the count of PHSI import commodity rules is recorded as 'PHSIRuleCount'
	When the user enters '06042020' in the PHSI import commodity rules search field
	And the user sorts the PHSI import commodity rules table by Id descending
	Then the top PHSI import commodity rule row should match the following details
		| Field                   | Value           |
		| Description             | Christmas trees |
		| Commodity code          | 06042020        |
		| Name                    | Abies alba      |
		| Eppo                    | ABIAL           |
		| Intended Use            | None            |
		| Type                    | None            |
		| Woody/Non-woody?        | None            |
		| Indoor use/Outdoor use? | None            |
		| Rate %                  | 50              |
		| Previous rate %         | 0               |
		| Permanent               | Yes             |
		| Start date              |                 |
		| End date                |                 |
		| Countries               | Zambia          |
		| Country groups          | None            |
		| Country exceptions      | None            |
		| Document check aligned  | Yes             |
		| Reason                  |                 |
	And the user records the Id of the top PHSI import commodity rule row as 'NewPHSIRuleId'
	# Submit 4 matching CHED-PP notifications in IPAFFS (Zambia / 06042020 / Christmas trees / ABIAL)
	# --- APP-A ---
	When I navigate to the IPAFF application
	Then I should see type of Gateway login page
	And I have selected "Sign in with Government Gateway" as login type
	When I click Continue button from How do you want to sign in page
	Then I should redirected to the IPAFF Sign in using Government Gateway page
	When I have provided the IPAFF Trader credentials and signin
	Then the user should be logged into Notification page
	When the user clicks Create a new notification
	Then the About the consignment/What are you importing? page should be displayed with radio buttons
	When the user chooses 'Plants, plant products and other objects' option
	And the user clicks Save and continue
	Then the Origin of the plants plant product or other objects page should be displayed
	When the user chooses "Zambia" from the dropdown for Country of origin
	And the user clicks Save and continue
	Then the Origin of the import page should be displayed, showing "Zambia" as the Country of origin and Country from where consigned
	When the user clicks Save and continue
	Then Description of the goods How do you want to add your commodity details page should be displayed
	When the user selects 'Manual entry' option to add commodity details
	And the user clicks Save and continue
	Then the Description of the goods/Commodity page should be displayed
	When the user clicks Commodity code search tab
	And the user searches for the commodity code '06042020'
	Then the CHED PP commodity details should be populated '06042020' 'Christmas trees'
	When the user searches for EPPO code 'ABIAL' and clicks add link
	Then Genus (and Species) 'Abies alba' and EPPO code 'ABIAL' should be populated in commodity page
	When the user clicks Save and continue
	Then What is the main reason for importing the consignment? page should be displayed
	When The user selects 'Internal market' radio option
	And the user clicks Save and continue
	Then the Notification Hub page should be displayed
	When the user clicks the Commodity hyperlink
	Then the Description of the goods/Commodity page should be displayed
	When the user selects the check box for the commodity code '06042020'
	And the user populates Number of packages as '10' for CHED PP commodity
	And the user selects type of package as 'Box' for CHED PP commodity
	And the user populates Quantity as '10' for CHED PP commodity
	And the user selects Quantity type as 'Kilograms' for CHED PP commodity
	And the user populates Net weight as '100' for CHED PP commodity
	And the user clicks Apply Button
	And the user clicks Save and continue
	Then the Additional details page should be displayed
	When the user enters the total gross weight '110'
	And the user clicks Save and continue
	Then Transport to the Border Control Post (BCP) page should be dislayed
	When the user populates the transport to the BCP details 'Heathrow Airport - GBLHR4PP' 'Eurobip' 'Road vehicle' 'YY10 KTP' 'No' 'Doc23456'
	And the user clicks Save and continue
	Then the Goods movement services page should be displayed
	When the user selects "No" for Are you using the Common Transit Convention (CTC)?
	And the user selects 'No' for Will the transport use the Goods Vehicle Movement Service (GVMS)?
	And the user clicks Save and continue
	Then the Contact details page should be displayed, pre-populated with the user's details
	When the user clicks Save and continue
	Then the Nominated contacts page should be displayed
	When the user clicks Save and continue
	Then the Accompanying documents page should be displayed
	When the user selects Document type 'Phytosanitary certificate'
	And the user enters Document reference 'PHYTOCERT123'
	And the user enters date of issue from last week
	And the user clicks on Add attachment link
	And the user uploads the document 'IPAFFS Test Document' in the format '.docx'
	Then the document 'IPAFFS Test Document' '.docx' is uploaded successfully
	When the user clicks Save and continue
	Then Importer, Packer, Delivery address and Consignor page should be displayed
	When the user verifies Importer details 'IPAFFS IDM Test' is pre-filled
	And the user clicks Add a delivery address link
	Then Search for an existing delivery address page should be displayed
	When the user selects one of the displayed delivery address "DEFRA"
	Then the chosen delivery address "DEFRA" should be displayed on the Traders page
	When the user clicks Add a consignor or exporter
	Then the Search for an existing consignor or exporter page should be displayed
	When the user selects a consignor or exporter "DEFRA"
	Then the chosen consignor or exporter should be displayed
	When the user clicks Save and continue
	Then the Review your notification page should be displayed
	When the user clicks Save and continue
	Then the Declaration page should be displayed
	When the user ticks the checkbox to declare that the information is true and correct
	And the user clicks Submit notification
	Then the Confirmation page should be displayed with the initial risk assessment
	And the user records the CHED Reference for 'APP_A'
	# --- APP-B ---
	When I navigate to the IPAFF application
	Then the Your import notifications page is displayed
	When the user clicks Create a new notification
	Then the About the consignment/What are you importing? page should be displayed with radio buttons
	When the user chooses 'Plants, plant products and other objects' option
	And the user clicks Save and continue
	Then the Origin of the plants plant product or other objects page should be displayed
	When the user chooses "Zambia" from the dropdown for Country of origin
	And the user clicks Save and continue
	Then the Origin of the import page should be displayed, showing "Zambia" as the Country of origin and Country from where consigned
	When the user clicks Save and continue
	Then Description of the goods How do you want to add your commodity details page should be displayed
	When the user selects 'Manual entry' option to add commodity details
	And the user clicks Save and continue
	Then the Description of the goods/Commodity page should be displayed
	When the user clicks Commodity code search tab
	And the user searches for the commodity code '06042020'
	Then the CHED PP commodity details should be populated '06042020' 'Christmas trees'
	When the user searches for EPPO code 'ABIAL' and clicks add link
	Then Genus (and Species) 'Abies alba' and EPPO code 'ABIAL' should be populated in commodity page
	When the user clicks Save and continue
	Then What is the main reason for importing the consignment? page should be displayed
	When The user selects 'Internal market' radio option
	And the user clicks Save and continue
	Then the Notification Hub page should be displayed
	When the user clicks the Commodity hyperlink
	Then the Description of the goods/Commodity page should be displayed
	When the user selects the check box for the commodity code '06042020'
	And the user populates Number of packages as '10' for CHED PP commodity
	And the user selects type of package as 'Box' for CHED PP commodity
	And the user populates Quantity as '10' for CHED PP commodity
	And the user selects Quantity type as 'Kilograms' for CHED PP commodity
	And the user populates Net weight as '100' for CHED PP commodity
	And the user clicks Apply Button
	And the user clicks Save and continue
	Then the Additional details page should be displayed
	When the user enters the total gross weight '110'
	And the user clicks Save and continue
	Then Transport to the Border Control Post (BCP) page should be dislayed
	When the user populates the transport to the BCP details 'Heathrow Airport - GBLHR4PP' 'Eurobip' 'Road vehicle' 'YY10 KTP' 'No' 'Doc23456'
	And the user clicks Save and continue
	Then the Goods movement services page should be displayed
	When the user selects "No" for Are you using the Common Transit Convention (CTC)?
	And the user selects 'No' for Will the transport use the Goods Vehicle Movement Service (GVMS)?
	And the user clicks Save and continue
	Then the Contact details page should be displayed, pre-populated with the user's details
	When the user clicks Save and continue
	Then the Nominated contacts page should be displayed
	When the user clicks Save and continue
	Then the Accompanying documents page should be displayed
	When the user selects Document type 'Phytosanitary certificate'
	And the user enters Document reference 'PHYTOCERT123'
	And the user enters date of issue from last week
	And the user clicks on Add attachment link
	And the user uploads the document 'IPAFFS Test Document' in the format '.docx'
	Then the document 'IPAFFS Test Document' '.docx' is uploaded successfully
	When the user clicks Save and continue
	Then Importer, Packer, Delivery address and Consignor page should be displayed
	When the user verifies Importer details 'IPAFFS IDM Test' is pre-filled
	And the user clicks Add a delivery address link
	Then Search for an existing delivery address page should be displayed
	When the user selects one of the displayed delivery address "DEFRA"
	Then the chosen delivery address "DEFRA" should be displayed on the Traders page
	When the user clicks Add a consignor or exporter
	Then the Search for an existing consignor or exporter page should be displayed
	When the user selects a consignor or exporter "DEFRA"
	Then the chosen consignor or exporter should be displayed
	When the user clicks Save and continue
	Then the Review your notification page should be displayed
	When the user clicks Save and continue
	Then the Declaration page should be displayed
	When the user ticks the checkbox to declare that the information is true and correct
	And the user clicks Submit notification
	Then the Confirmation page should be displayed with the initial risk assessment
	And the user records the CHED Reference for 'APP_B'
	# --- APP-C ---
	When I navigate to the IPAFF application
	Then the Your import notifications page is displayed
	When the user clicks Create a new notification
	Then the About the consignment/What are you importing? page should be displayed with radio buttons
	When the user chooses 'Plants, plant products and other objects' option
	And the user clicks Save and continue
	Then the Origin of the plants plant product or other objects page should be displayed
	When the user chooses "Zambia" from the dropdown for Country of origin
	And the user clicks Save and continue
	Then the Origin of the import page should be displayed, showing "Zambia" as the Country of origin and Country from where consigned
	When the user clicks Save and continue
	Then Description of the goods How do you want to add your commodity details page should be displayed
	When the user selects 'Manual entry' option to add commodity details
	And the user clicks Save and continue
	Then the Description of the goods/Commodity page should be displayed
	When the user clicks Commodity code search tab
	And the user searches for the commodity code '06042020'
	Then the CHED PP commodity details should be populated '06042020' 'Christmas trees'
	When the user searches for EPPO code 'ABIAL' and clicks add link
	Then Genus (and Species) 'Abies alba' and EPPO code 'ABIAL' should be populated in commodity page
	When the user clicks Save and continue
	Then What is the main reason for importing the consignment? page should be displayed
	When The user selects 'Internal market' radio option
	And the user clicks Save and continue
	Then the Notification Hub page should be displayed
	When the user clicks the Commodity hyperlink
	Then the Description of the goods/Commodity page should be displayed
	When the user selects the check box for the commodity code '06042020'
	And the user populates Number of packages as '10' for CHED PP commodity
	And the user selects type of package as 'Box' for CHED PP commodity
	And the user populates Quantity as '10' for CHED PP commodity
	And the user selects Quantity type as 'Kilograms' for CHED PP commodity
	And the user populates Net weight as '100' for CHED PP commodity
	And the user clicks Apply Button
	And the user clicks Save and continue
	Then the Additional details page should be displayed
	When the user enters the total gross weight '110'
	And the user clicks Save and continue
	Then Transport to the Border Control Post (BCP) page should be dislayed
	When the user populates the transport to the BCP details 'Heathrow Airport - GBLHR4PP' 'Eurobip' 'Road vehicle' 'YY10 KTP' 'No' 'Doc23456'
	And the user clicks Save and continue
	Then the Goods movement services page should be displayed
	When the user selects "No" for Are you using the Common Transit Convention (CTC)?
	And the user selects 'No' for Will the transport use the Goods Vehicle Movement Service (GVMS)?
	And the user clicks Save and continue
	Then the Contact details page should be displayed, pre-populated with the user's details
	When the user clicks Save and continue
	Then the Nominated contacts page should be displayed
	When the user clicks Save and continue
	Then the Accompanying documents page should be displayed
	When the user selects Document type 'Phytosanitary certificate'
	And the user enters Document reference 'PHYTOCERT123'
	And the user enters date of issue from last week
	And the user clicks on Add attachment link
	And the user uploads the document 'IPAFFS Test Document' in the format '.docx'
	Then the document 'IPAFFS Test Document' '.docx' is uploaded successfully
	When the user clicks Save and continue
	Then Importer, Packer, Delivery address and Consignor page should be displayed
	When the user verifies Importer details 'IPAFFS IDM Test' is pre-filled
	And the user clicks Add a delivery address link
	Then Search for an existing delivery address page should be displayed
	When the user selects one of the displayed delivery address "DEFRA"
	Then the chosen delivery address "DEFRA" should be displayed on the Traders page
	When the user clicks Add a consignor or exporter
	Then the Search for an existing consignor or exporter page should be displayed
	When the user selects a consignor or exporter "DEFRA"
	Then the chosen consignor or exporter should be displayed
	When the user clicks Save and continue
	Then the Review your notification page should be displayed
	When the user clicks Save and continue
	Then the Declaration page should be displayed
	When the user ticks the checkbox to declare that the information is true and correct
	And the user clicks Submit notification
	Then the Confirmation page should be displayed with the initial risk assessment
	And the user records the CHED Reference for 'APP_C'
	# --- APP-D ---
	When I navigate to the IPAFF application
	Then the Your import notifications page is displayed
	When the user clicks Create a new notification
	Then the About the consignment/What are you importing? page should be displayed with radio buttons
	When the user chooses 'Plants, plant products and other objects' option
	And the user clicks Save and continue
	Then the Origin of the plants plant product or other objects page should be displayed
	When the user chooses "Zambia" from the dropdown for Country of origin
	And the user clicks Save and continue
	Then the Origin of the import page should be displayed, showing "Zambia" as the Country of origin and Country from where consigned
	When the user clicks Save and continue
	Then Description of the goods How do you want to add your commodity details page should be displayed
	When the user selects 'Manual entry' option to add commodity details
	And the user clicks Save and continue
	Then the Description of the goods/Commodity page should be displayed
	When the user clicks Commodity code search tab
	And the user searches for the commodity code '06042020'
	Then the CHED PP commodity details should be populated '06042020' 'Christmas trees'
	When the user searches for EPPO code 'ABIAL' and clicks add link
	Then Genus (and Species) 'Abies alba' and EPPO code 'ABIAL' should be populated in commodity page
	When the user clicks Save and continue
	Then What is the main reason for importing the consignment? page should be displayed
	When The user selects 'Internal market' radio option
	And the user clicks Save and continue
	Then the Notification Hub page should be displayed
	When the user clicks the Commodity hyperlink
	Then the Description of the goods/Commodity page should be displayed
	When the user selects the check box for the commodity code '06042020'
	And the user populates Number of packages as '10' for CHED PP commodity
	And the user selects type of package as 'Box' for CHED PP commodity
	And the user populates Quantity as '10' for CHED PP commodity
	And the user selects Quantity type as 'Kilograms' for CHED PP commodity
	And the user populates Net weight as '100' for CHED PP commodity
	And the user clicks Apply Button
	And the user clicks Save and continue
	Then the Additional details page should be displayed
	When the user enters the total gross weight '110'
	And the user clicks Save and continue
	Then Transport to the Border Control Post (BCP) page should be dislayed
	When the user populates the transport to the BCP details 'Heathrow Airport - GBLHR4PP' 'Eurobip' 'Road vehicle' 'YY10 KTP' 'No' 'Doc23456'
	And the user clicks Save and continue
	Then the Goods movement services page should be displayed
	When the user selects "No" for Are you using the Common Transit Convention (CTC)?
	And the user selects 'No' for Will the transport use the Goods Vehicle Movement Service (GVMS)?
	And the user clicks Save and continue
	Then the Contact details page should be displayed, pre-populated with the user's details
	When the user clicks Save and continue
	Then the Nominated contacts page should be displayed
	When the user clicks Save and continue
	Then the Accompanying documents page should be displayed
	When the user selects Document type 'Phytosanitary certificate'
	And the user enters Document reference 'PHYTOCERT123'
	And the user enters date of issue from last week
	And the user clicks on Add attachment link
	And the user uploads the document 'IPAFFS Test Document' in the format '.docx'
	Then the document 'IPAFFS Test Document' '.docx' is uploaded successfully
	When the user clicks Save and continue
	Then Importer, Packer, Delivery address and Consignor page should be displayed
	When the user verifies Importer details 'IPAFFS IDM Test' is pre-filled
	And the user clicks Add a delivery address link
	Then Search for an existing delivery address page should be displayed
	When the user selects one of the displayed delivery address "DEFRA"
	Then the chosen delivery address "DEFRA" should be displayed on the Traders page
	When the user clicks Add a consignor or exporter
	Then the Search for an existing consignor or exporter page should be displayed
	When the user selects a consignor or exporter "DEFRA"
	Then the chosen consignor or exporter should be displayed
	When the user clicks Save and continue
	Then the Review your notification page should be displayed
	When the user clicks Save and continue
	Then the Declaration page should be displayed
	When the user ticks the checkbox to declare that the information is true and correct
	And the user clicks Submit notification
	Then the Confirmation page should be displayed with the initial risk assessment
	And the user records the CHED Reference for 'APP_D'
	# Validate via Risk Decision Report - APP-A (Total=1, Triggered=1, IsTriggered=true)
	When I navigate to the Risk Engine application
	Then the Risk Engine Home page should be displayed
	When the user clicks the 'Reports' link from the Risk Engine header menu
	Then the Risk Engine Reports page should be displayed
	When the user clicks the CHED-PP reports link
	Then the CHED-PP reports page should be displayed
	When the user clicks the Risk decision report link
	Then the Risk decision report page should be displayed
	When the user enters the recorded CHED Reference for 'APP_A' in the Risk decision search box and clicks Search
	Then the Risk decision report returns one matching record
	When the user clicks the Expand button for the CHED Reference of 'APP_A'
	And the user clicks the Requests details link
	Then the Requests section is expanded with details from IPAFFS
	When the user clicks the Decision details link
	Then the Decision section contains a DecisionRule matching the recorded 'NewPHSIRuleId' with the following values
		| Field          | Value         |
		| RuleType       | CommodityRule |
		| RegulatorType  | PHSIImport    |
		| Rate           | 50            |
		| Total          | 1             |
		| Triggered      | 1             |
		| IsTriggered    | true          |
	And 'APP_A' is complete
	# Validate via Risk Decision Report - APP-B (Total=2, Triggered=1, IsTriggered=false)
	When the user enters the recorded CHED Reference for 'APP_B' in the Risk decision search box and clicks Search
	Then the Risk decision report returns one matching record
	When the user clicks the Expand button for the CHED Reference of 'APP_B'
	And the user clicks the Requests details link
	Then the Requests section is expanded with details from IPAFFS
	When the user clicks the Decision details link
	Then the Decision section contains a DecisionRule matching the recorded 'NewPHSIRuleId' with the following values
		| Field          | Value         |
		| RuleType       | CommodityRule |
		| RegulatorType  | PHSIImport    |
		| Rate           | 50            |
		| Total          | 2             |
		| Triggered      | 1             |
		| IsTriggered    | false         |
	And 'APP_B' is complete
	# Validate via Risk Decision Report - APP-C (Total=3, Triggered=1, IsTriggered=false)
	When the user enters the recorded CHED Reference for 'APP_C' in the Risk decision search box and clicks Search
	Then the Risk decision report returns one matching record
	When the user clicks the Expand button for the CHED Reference of 'APP_C'
	And the user clicks the Requests details link
	Then the Requests section is expanded with details from IPAFFS
	When the user clicks the Decision details link
	Then the Decision section contains a DecisionRule matching the recorded 'NewPHSIRuleId' with the following values
		| Field          | Value         |
		| RuleType       | CommodityRule |
		| RegulatorType  | PHSIImport    |
		| Rate           | 50            |
		| Total          | 3             |
		| Triggered      | 1             |
		| IsTriggered    | false         |
	And 'APP_C' is complete
	# Validate via Risk Decision Report - APP-D (Total=4, Triggered=2, IsTriggered=true)
	When the user enters the recorded CHED Reference for 'APP_D' in the Risk decision search box and clicks Search
	Then the Risk decision report returns one matching record
	When the user clicks the Expand button for the CHED Reference of 'APP_D'
	And the user clicks the Requests details link
	Then the Requests section is expanded with details from IPAFFS
	When the user clicks the Decision details link
	Then the Decision section contains a DecisionRule matching the recorded 'NewPHSIRuleId' with the following values
		| Field          | Value         |
		| RuleType       | CommodityRule |
		| RegulatorType  | PHSIImport    |
		| Rate           | 50            |
		| Total          | 4             |
		| Triggered      | 2             |
		| IsTriggered    | true          |
	And 'APP_D' is complete
	# Delete the rule created by this test
	When the user clicks the 'Reports' link from the Risk Engine header menu
	Then the Risk Engine Reports page should be displayed
	When the user clicks the CHED-PP reports link
	Then the CHED-PP reports page should be displayed
	When the user clicks the PHSI imports commodity rules report link
	Then the View all PHSI (Import) Commodity Rules report page should be displayed
	When the user enters '06042020' in the PHSI import commodity rules search field
	And the user sorts the PHSI import commodity rules table by Id descending
	And the user ticks the Select to Delete checkbox for PHSI import commodity rule Id recorded as 'NewPHSIRuleId'
	Then the info banner should display '1 rule selected across all pages' on the View all PHSI (Import) Commodity Rules report page
	When the user clicks the Delete Rules button on the View all PHSI (Import) Commodity Rules report page
	Then the Confirm rule deletion dialog should be displayed with 1 rules selected for deletion on the View all PHSI (Import) Commodity Rules report page
	When the user clicks the Delete rules button on the confirmation dialog on the View all PHSI (Import) Commodity Rules report page
	Then the Confirm rule deletion dialog should be closed on the View all PHSI (Import) Commodity Rules report page
	And the PHSI import commodity rule Id recorded as 'NewPHSIRuleId' should no longer be present in the rules table
	When the user scrolls to the bottom of the View all PHSI (Import) Commodity Rules report page
	Then the count of PHSI import commodity rules should be 1 less than 'PHSIRuleCount'

@SPS-9507
Scenario: New HMI import country rule for CHEDPP - SPS-9507
	# Create a new HMI import country rule
	Given that I navigate to the Risk Engine application
	When I have provided the Risk Engine admin credentials and signed in
	Then the Risk Engine Home page should be displayed
	When the user clicks the 'CHED-PP' link from the Risk Engine header menu
	Then the CHED-PP imports and exports page should be displayed
	When the user clicks the Country rules link under the HMI imports and exports rules header
	Then the HMI (Import) Country Rules page should be displayed
	When the user selects 'Yemen' from the country dropdown on the HMI import country rules page
	And the user sets the inspection rate to 50 on the HMI import country rules page
	And the user ensures the Approved Inspection Service checkbox is not checked on the HMI import country rules page
	And the user ensures the Permanent checkbox is checked on the HMI import country rules page
	And the user clicks the Confirm and send button on the HMI import country rules page
	Then the Confirmation of country rate change page should be displayed with the following details
		| Field                | Value            |
		| From                 | 0%               |
		| To                   | 50%              |
	When the user clicks the Confirm and send button on the confirmation of country rate change page
	Then the Rule change complete page should be displayed
	# Verify the rule in the HMI import country rules report
	When the user clicks the 'Reports' link from the Risk Engine header menu
	Then the Risk Engine Reports page should be displayed
	When the user clicks the CHED-PP reports link
	Then the CHED-PP reports page should be displayed
	When the user clicks the Country rules report link under the HMI reports header
	Then the View rules for all countries page should be displayed
	When the user scrolls to the bottom of the View rules for all countries page
	Then the HMI import country rule count is recorded as 'HMIRuleCount'
	When the user enters 'Yemen' in the HMI import country rules search field
	And the user sorts the HMI import country rules table by Id descending
	Then the top HMI import country rule row should match the following details
		| Field                       | Value |
		| Country                     | Yemen |
		| Rate %                      | 50    |
		| Previous rate %             | 0     |
		| Approved Inspection Service | NO    |
		| Permanent rule              | YES   |
		| Start Date                  |       |
		| End Date                    |       |
	And the top HMI import country rule row should have Last Updated date as today's date
	And the top HMI import country rule row should have Created date as today's date
	And the user records the Id of the top HMI import country rule row as 'NewHMIRuleId'
	# Submit 4 matching CHED-PP notifications in IPAFFS (Yemen / 08107000)
	# --- APP-A ---
	When I navigate to the IPAFF application
	Then I should see type of Gateway login page
	And I have selected "Sign in with Government Gateway" as login type
	When I click Continue button from How do you want to sign in page
	Then I should redirected to the IPAFF Sign in using Government Gateway page
	When I have provided the IPAFF Trader credentials and signin
	Then the user should be logged into Notification page
	When the user clicks Create a new notification
	Then the About the consignment/What are you importing? page should be displayed with radio buttons
	When the user chooses 'Plants, plant products and other objects' option
	And the user clicks Save and continue
	Then the Origin of the plants plant product or other objects page should be displayed
	When the user chooses "Yemen" from the dropdown for Country of origin
	And the user clicks Save and continue
	Then the Origin of the import page should be displayed, showing "Yemen" as the Country of origin and Country from where consigned
	When the user clicks Save and continue
	Then Description of the goods How do you want to add your commodity details page should be displayed
	When the user selects 'Manual entry' option to add commodity details
	And the user clicks Save and continue
	Then the Description of the goods/Commodity page should be displayed
	When the user clicks Commodity code search tab
	And the user searches for the commodity code '08107000'
	Then the CHED PP commodity details should be populated '08107000' 'Persimmons'
	When the user searches for EPPO code 'DOSAR' and clicks add link
	Then Genus (and Species) 'Diospyros armata' and EPPO code 'DOSAR' should be populated in commodity page
	When the user clicks Save and continue
	Then What is the main reason for importing the consignment? page should be displayed
	When The user selects 'Internal market' radio option
	And the user clicks Save and continue
	Then the Notification Hub page should be displayed
	When the user clicks the Commodity hyperlink
	Then the Description of the goods/Commodity page should be displayed
	When the user selects the check box for the commodity code '08107000'
	And the user populates Number of packages as '10' for CHED PP commodity
	And the user selects type of package as 'Box' for CHED PP commodity
	And the user populates Quantity as '10' for CHED PP commodity
	And the user selects Quantity type as 'Kilograms' for CHED PP commodity
	And the user populates Net weight as '100' for CHED PP commodity
	And the user clicks Apply Button
	And the user clicks Save and continue
	Then the Additional details page should be displayed
	When the user enters the total gross weight '110'
	And the user clicks Save and continue
	Then the Confirmation to declare GMS page should be displayed
	When the user selects 'Yes' confirmation option
	And the user clicks Save and continue
	Then Transport to the Border Control Post (BCP) page should be dislayed
	When the user populates the transport to the BCP details 'Heathrow Airport - GBLHR4PP' 'Eurobip' 'Road vehicle' 'YY10 KTP' 'No' 'Doc23456'
	And the user clicks Save and continue
	Then the Goods movement services page should be displayed
	When the user selects "No" for Are you using the Common Transit Convention (CTC)?
	And the user selects 'No' for Will the transport use the Goods Vehicle Movement Service (GVMS)?
	And the user clicks Save and continue
	Then the Contact details page should be displayed, pre-populated with the user's details
	When the user clicks Save and continue
	Then the Nominated contacts page should be displayed
	When the user clicks Save and continue
	Then the Accompanying documents page should be displayed
	When the user selects Document type 'Phytosanitary certificate'
	And the user enters Document reference 'PHYTOCERT123'
	And the user enters date of issue from last week
	And the user clicks on Add attachment link
	And the user uploads the document 'IPAFFS Test Document' in the format '.docx'
	Then the document 'IPAFFS Test Document' '.docx' is uploaded successfully
	When the user clicks Save and continue
	Then Importer, Packer, Delivery address and Consignor page should be displayed
	When the user verifies Importer details 'IPAFFS IDM Test' is pre-filled
	And the user clicks Add a delivery address link
	Then Search for an existing delivery address page should be displayed
	When the user selects one of the displayed delivery address "DEFRA"
	Then the chosen delivery address "DEFRA" should be displayed on the Traders page
	When the user clicks Add a consignor or exporter
	Then the Search for an existing consignor or exporter page should be displayed
	When the user selects a consignor or exporter "DEFRA"
	Then the chosen consignor or exporter should be displayed
	When the user clicks Save and continue
	Then the Review your notification page should be displayed
	When the user clicks Save and continue
	Then the Declaration page should be displayed
	When the user ticks the checkbox to declare that the information is true and correct
	And the user clicks Submit notification
	Then the Confirmation page should be displayed with the initial risk assessment
	And the user records the CHED Reference for 'APP_A'
	# --- APP-B ---
	When I navigate to the IPAFF application
	Then the Your import notifications page is displayed
	When the user clicks Create a new notification
	Then the About the consignment/What are you importing? page should be displayed with radio buttons
	When the user chooses 'Plants, plant products and other objects' option
	And the user clicks Save and continue
	Then the Origin of the plants plant product or other objects page should be displayed
	When the user chooses "Yemen" from the dropdown for Country of origin
	And the user clicks Save and continue
	Then the Origin of the import page should be displayed, showing "Yemen" as the Country of origin and Country from where consigned
	When the user clicks Save and continue
	Then Description of the goods How do you want to add your commodity details page should be displayed
	When the user selects 'Manual entry' option to add commodity details
	And the user clicks Save and continue
	Then the Description of the goods/Commodity page should be displayed
	When the user clicks Commodity code search tab
	And the user searches for the commodity code '08107000'
	Then the CHED PP commodity details should be populated '08107000' 'Persimmons'
	When the user searches for EPPO code 'DOSAR' and clicks add link
	Then Genus (and Species) 'Diospyros armata' and EPPO code 'DOSAR' should be populated in commodity page
	When the user clicks Save and continue
	Then What is the main reason for importing the consignment? page should be displayed
	When The user selects 'Internal market' radio option
	And the user clicks Save and continue
	Then the Notification Hub page should be displayed
	When the user clicks the Commodity hyperlink
	Then the Description of the goods/Commodity page should be displayed
	When the user selects the check box for the commodity code '08107000'
	And the user populates Number of packages as '10' for CHED PP commodity
	And the user selects type of package as 'Box' for CHED PP commodity
	And the user populates Quantity as '10' for CHED PP commodity
	And the user selects Quantity type as 'Kilograms' for CHED PP commodity
	And the user populates Net weight as '100' for CHED PP commodity
	And the user clicks Apply Button
	And the user clicks Save and continue
	Then the Additional details page should be displayed
	When the user enters the total gross weight '110'
	And the user clicks Save and continue
	Then the Confirmation to declare GMS page should be displayed
	When the user selects 'Yes' confirmation option
	And the user clicks Save and continue
	Then Transport to the Border Control Post (BCP) page should be dislayed
	When the user populates the transport to the BCP details 'Heathrow Airport - GBLHR4PP' 'Eurobip' 'Road vehicle' 'YY10 KTP' 'No' 'Doc23456'
	And the user clicks Save and continue
	Then the Goods movement services page should be displayed
	When the user selects "No" for Are you using the Common Transit Convention (CTC)?
	And the user selects 'No' for Will the transport use the Goods Vehicle Movement Service (GVMS)?
	And the user clicks Save and continue
	Then the Contact details page should be displayed, pre-populated with the user's details
	When the user clicks Save and continue
	Then the Nominated contacts page should be displayed
	When the user clicks Save and continue
	Then the Accompanying documents page should be displayed
	When the user selects Document type 'Phytosanitary certificate'
	And the user enters Document reference 'PHYTOCERT123'
	And the user enters date of issue from last week
	And the user clicks on Add attachment link
	And the user uploads the document 'IPAFFS Test Document' in the format '.docx'
	Then the document 'IPAFFS Test Document' '.docx' is uploaded successfully
	When the user clicks Save and continue
	Then Importer, Packer, Delivery address and Consignor page should be displayed
	When the user verifies Importer details 'IPAFFS IDM Test' is pre-filled
	And the user clicks Add a delivery address link
	Then Search for an existing delivery address page should be displayed
	When the user selects one of the displayed delivery address "DEFRA"
	Then the chosen delivery address "DEFRA" should be displayed on the Traders page
	When the user clicks Add a consignor or exporter
	Then the Search for an existing consignor or exporter page should be displayed
	When the user selects a consignor or exporter "DEFRA"
	Then the chosen consignor or exporter should be displayed
	When the user clicks Save and continue
	Then the Review your notification page should be displayed
	When the user clicks Save and continue
	Then the Declaration page should be displayed
	When the user ticks the checkbox to declare that the information is true and correct
	And the user clicks Submit notification
	Then the Confirmation page should be displayed with the initial risk assessment
	And the user records the CHED Reference for 'APP_B'
	# --- APP-C ---
	When I navigate to the IPAFF application
	Then the Your import notifications page is displayed
	When the user clicks Create a new notification
	Then the About the consignment/What are you importing? page should be displayed with radio buttons
	When the user chooses 'Plants, plant products and other objects' option
	And the user clicks Save and continue
	Then the Origin of the plants plant product or other objects page should be displayed
	When the user chooses "Yemen" from the dropdown for Country of origin
	And the user clicks Save and continue
	Then the Origin of the import page should be displayed, showing "Yemen" as the Country of origin and Country from where consigned
	When the user clicks Save and continue
	Then Description of the goods How do you want to add your commodity details page should be displayed
	When the user selects 'Manual entry' option to add commodity details
	And the user clicks Save and continue
	Then the Description of the goods/Commodity page should be displayed
	When the user clicks Commodity code search tab
	And the user searches for the commodity code '08107000'
	Then the CHED PP commodity details should be populated '08107000' 'Persimmons'
	When the user searches for EPPO code 'DOSAR' and clicks add link
	Then Genus (and Species) 'Diospyros armata' and EPPO code 'DOSAR' should be populated in commodity page
	When the user clicks Save and continue
	Then What is the main reason for importing the consignment? page should be displayed
	When The user selects 'Internal market' radio option
	And the user clicks Save and continue
	Then the Notification Hub page should be displayed
	When the user clicks the Commodity hyperlink
	Then the Description of the goods/Commodity page should be displayed
	When the user selects the check box for the commodity code '08107000'
	And the user populates Number of packages as '10' for CHED PP commodity
	And the user selects type of package as 'Box' for CHED PP commodity
	And the user populates Quantity as '10' for CHED PP commodity
	And the user selects Quantity type as 'Kilograms' for CHED PP commodity
	And the user populates Net weight as '100' for CHED PP commodity
	And the user clicks Apply Button
	And the user clicks Save and continue
	Then the Additional details page should be displayed
	When the user enters the total gross weight '110'
	And the user clicks Save and continue
	Then the Confirmation to declare GMS page should be displayed
	When the user selects 'Yes' confirmation option
	And the user clicks Save and continue
	Then Transport to the Border Control Post (BCP) page should be dislayed
	When the user populates the transport to the BCP details 'Heathrow Airport - GBLHR4PP' 'Eurobip' 'Road vehicle' 'YY10 KTP' 'No' 'Doc23456'
	And the user clicks Save and continue
	Then the Goods movement services page should be displayed
	When the user selects "No" for Are you using the Common Transit Convention (CTC)?
	And the user selects 'No' for Will the transport use the Goods Vehicle Movement Service (GVMS)?
	And the user clicks Save and continue
	Then the Contact details page should be displayed, pre-populated with the user's details
	When the user clicks Save and continue
	Then the Nominated contacts page should be displayed
	When the user clicks Save and continue
	Then the Accompanying documents page should be displayed
	When the user selects Document type 'Phytosanitary certificate'
	And the user enters Document reference 'PHYTOCERT123'
	And the user enters date of issue from last week
	And the user clicks on Add attachment link
	And the user uploads the document 'IPAFFS Test Document' in the format '.docx'
	Then the document 'IPAFFS Test Document' '.docx' is uploaded successfully
	When the user clicks Save and continue
	Then Importer, Packer, Delivery address and Consignor page should be displayed
	When the user verifies Importer details 'IPAFFS IDM Test' is pre-filled
	And the user clicks Add a delivery address link
	Then Search for an existing delivery address page should be displayed
	When the user selects one of the displayed delivery address "DEFRA"
	Then the chosen delivery address "DEFRA" should be displayed on the Traders page
	When the user clicks Add a consignor or exporter
	Then the Search for an existing consignor or exporter page should be displayed
	When the user selects a consignor or exporter "DEFRA"
	Then the chosen consignor or exporter should be displayed
	When the user clicks Save and continue
	Then the Review your notification page should be displayed
	When the user clicks Save and continue
	Then the Declaration page should be displayed
	When the user ticks the checkbox to declare that the information is true and correct
	And the user clicks Submit notification
	Then the Confirmation page should be displayed with the initial risk assessment
	And the user records the CHED Reference for 'APP_C'
	# --- APP-D ---
	When I navigate to the IPAFF application
	Then the Your import notifications page is displayed
	When the user clicks Create a new notification
	Then the About the consignment/What are you importing? page should be displayed with radio buttons
	When the user chooses 'Plants, plant products and other objects' option
	And the user clicks Save and continue
	Then the Origin of the plants plant product or other objects page should be displayed
	When the user chooses "Yemen" from the dropdown for Country of origin
	And the user clicks Save and continue
	Then the Origin of the import page should be displayed, showing "Yemen" as the Country of origin and Country from where consigned
	When the user clicks Save and continue
	Then Description of the goods How do you want to add your commodity details page should be displayed
	When the user selects 'Manual entry' option to add commodity details
	And the user clicks Save and continue
	Then the Description of the goods/Commodity page should be displayed
	When the user clicks Commodity code search tab
	And the user searches for the commodity code '08107000'
	Then the CHED PP commodity details should be populated '08107000' 'Persimmons'
	When the user searches for EPPO code 'DOSAR' and clicks add link
	Then Genus (and Species) 'Diospyros armata' and EPPO code 'DOSAR' should be populated in commodity page
	When the user clicks Save and continue
	Then What is the main reason for importing the consignment? page should be displayed
	When The user selects 'Internal market' radio option
	And the user clicks Save and continue
	Then the Notification Hub page should be displayed
	When the user clicks the Commodity hyperlink
	Then the Description of the goods/Commodity page should be displayed
	When the user selects the check box for the commodity code '08107000'
	And the user populates Number of packages as '10' for CHED PP commodity
	And the user selects type of package as 'Box' for CHED PP commodity
	And the user populates Quantity as '10' for CHED PP commodity
	And the user selects Quantity type as 'Kilograms' for CHED PP commodity
	And the user populates Net weight as '100' for CHED PP commodity
	And the user clicks Apply Button
	And the user clicks Save and continue
	Then the Additional details page should be displayed
	When the user enters the total gross weight '110'
	And the user clicks Save and continue
	Then the Confirmation to declare GMS page should be displayed
	When the user selects 'Yes' confirmation option
	And the user clicks Save and continue
	Then Transport to the Border Control Post (BCP) page should be dislayed
	When the user populates the transport to the BCP details 'Heathrow Airport - GBLHR4PP' 'Eurobip' 'Road vehicle' 'YY10 KTP' 'No' 'Doc23456'
	And the user clicks Save and continue
	Then the Goods movement services page should be displayed
	When the user selects "No" for Are you using the Common Transit Convention (CTC)?
	And the user selects 'No' for Will the transport use the Goods Vehicle Movement Service (GVMS)?
	And the user clicks Save and continue
	Then the Contact details page should be displayed, pre-populated with the user's details
	When the user clicks Save and continue
	Then the Nominated contacts page should be displayed
	When the user clicks Save and continue
	Then the Accompanying documents page should be displayed
	When the user selects Document type 'Phytosanitary certificate'
	And the user enters Document reference 'PHYTOCERT123'
	And the user enters date of issue from last week
	And the user clicks on Add attachment link
	And the user uploads the document 'IPAFFS Test Document' in the format '.docx'
	Then the document 'IPAFFS Test Document' '.docx' is uploaded successfully
	When the user clicks Save and continue
	Then Importer, Packer, Delivery address and Consignor page should be displayed
	When the user verifies Importer details 'IPAFFS IDM Test' is pre-filled
	And the user clicks Add a delivery address link
	Then Search for an existing delivery address page should be displayed
	When the user selects one of the displayed delivery address "DEFRA"
	Then the chosen delivery address "DEFRA" should be displayed on the Traders page
	When the user clicks Add a consignor or exporter
	Then the Search for an existing consignor or exporter page should be displayed
	When the user selects a consignor or exporter "DEFRA"
	Then the chosen consignor or exporter should be displayed
	When the user clicks Save and continue
	Then the Review your notification page should be displayed
	When the user clicks Save and continue
	Then the Declaration page should be displayed
	When the user ticks the checkbox to declare that the information is true and correct
	And the user clicks Submit notification
	Then the Confirmation page should be displayed with the initial risk assessment
	And the user records the CHED Reference for 'APP_D'
	# Validate via Risk Decision Report - APP-A (Total=1, Triggered=1, IsTriggered=true)
	When I navigate to the Risk Engine application
	Then the Risk Engine Home page should be displayed
	When the user clicks the 'Reports' link from the Risk Engine header menu
	Then the Risk Engine Reports page should be displayed
	When the user clicks the CHED-PP reports link
	Then the CHED-PP reports page should be displayed
	When the user clicks the Risk decision report link
	Then the Risk decision report page should be displayed
	When the user enters the recorded CHED Reference for 'APP_A' in the Risk decision search box and clicks Search
	Then the Risk decision report returns one matching record
	When the user clicks the Expand button for the CHED Reference of 'APP_A'
	And the user clicks the Requests details link
	Then the Requests section is expanded with details from IPAFFS
	When the user clicks the Decision details link
	Then the Decision section contains a DecisionRule matching the recorded 'NewHMIRuleId' with the following values
		| Field          | Value         |
		| RuleType       | CountryRule   |
		| RegulatorType  | HMIImport     |
		| Rate           | 50            |
		| Total          | 1             |
		| Triggered      | 1             |
		| IsTriggered    | true          |
	And 'APP_A' is complete
	# Validate via Risk Decision Report - APP-B (Total=2, Triggered=1, IsTriggered=false)
	When the user enters the recorded CHED Reference for 'APP_B' in the Risk decision search box and clicks Search
	Then the Risk decision report returns one matching record
	When the user clicks the Expand button for the CHED Reference of 'APP_B'
	And the user clicks the Requests details link
	Then the Requests section is expanded with details from IPAFFS
	When the user clicks the Decision details link
	Then the Decision section contains a DecisionRule matching the recorded 'NewHMIRuleId' with the following values
		| Field          | Value         |
		| RuleType       | CountryRule   |
		| RegulatorType  | HMIImport     |
		| Rate           | 50            |
		| Total          | 2             |
		| Triggered      | 1             |
		| IsTriggered    | false         |
	And 'APP_B' is complete
	# Validate via Risk Decision Report - APP-C (Total=3, Triggered=1, IsTriggered=false)
	When the user enters the recorded CHED Reference for 'APP_C' in the Risk decision search box and clicks Search
	Then the Risk decision report returns one matching record
	When the user clicks the Expand button for the CHED Reference of 'APP_C'
	And the user clicks the Requests details link
	Then the Requests section is expanded with details from IPAFFS
	When the user clicks the Decision details link
	Then the Decision section contains a DecisionRule matching the recorded 'NewHMIRuleId' with the following values
		| Field          | Value         |
		| RuleType       | CountryRule   |
		| RegulatorType  | HMIImport     |
		| Rate           | 50            |
		| Total          | 3             |
		| Triggered      | 1             |
		| IsTriggered    | false         |
	And 'APP_C' is complete
	# Validate via Risk Decision Report - APP-D (Total=4, Triggered=2, IsTriggered=true)
	When the user enters the recorded CHED Reference for 'APP_D' in the Risk decision search box and clicks Search
	Then the Risk decision report returns one matching record
	When the user clicks the Expand button for the CHED Reference of 'APP_D'
	And the user clicks the Requests details link
	Then the Requests section is expanded with details from IPAFFS
	When the user clicks the Decision details link
	Then the Decision section contains a DecisionRule matching the recorded 'NewHMIRuleId' with the following values
		| Field          | Value         |
		| RuleType       | CountryRule   |
		| RegulatorType  | HMIImport     |
		| Rate           | 50            |
		| Total          | 4             |
		| Triggered      | 2             |
		| IsTriggered    | true          |
	And 'APP_D' is complete
	# Delete the rule created by this test
	When the user clicks the 'Reports' link from the Risk Engine header menu
	Then the Risk Engine Reports page should be displayed
	When the user clicks the CHED-PP reports link
	Then the CHED-PP reports page should be displayed
	When the user clicks the Country rules report link under the HMI reports header
	Then the View rules for all countries page should be displayed
	When the user enters 'Yemen' in the HMI import country rules search field
	And the user sorts the HMI import country rules table by Id descending
	And the user ticks the Select to Delete checkbox for HMI import country rule Id recorded as 'NewHMIRuleId'
	Then the View rules for all countries page should display the '1 rule selected across all pages' info banner
	When the user clicks the Delete Rules button on the View rules for all countries page
	Then the Confirm rule deletion dialog should be displayed with 1 rules selected for deletion on the View rules for all countries page
	When the user clicks the Delete rules button on the confirmation dialog on the View rules for all countries page
	Then the Confirm rule deletion dialog should be closed on the View rules for all countries page
	And the HMI import country rule Id recorded as 'NewHMIRuleId' should no longer be present in the rules table
	When the user scrolls to the bottom of the View rules for all countries page
	Then the HMI import country rule count should be 1 less than 'HMIRuleCount'

@SPS-9508
Scenario: New HMI import country rule with AIS for CHEDPP - SPS-9508
	# Create a new HMI import country rule with AIS
	Given that I navigate to the Risk Engine application
	When I have provided the Risk Engine admin credentials and signed in
	Then the Risk Engine Home page should be displayed
	When the user clicks the 'CHED-PP' link from the Risk Engine header menu
	Then the CHED-PP imports and exports page should be displayed
	When the user clicks the System settings for HMI rules link
	Then the HMI System Configuration page should be displayed
	When the user makes note of the current setting for AIS Country Rate
	And the user sets the AIS Country Rate to 50
	And the user clicks the Send and continue button on the HMI System Configuration page
	Then the Confirm HMI System Configuration Changes page should be displayed
	And the AIS Country Rate should be displayed as 50
	When the user clicks the Confirm and send button on the Confirm HMI System Configuration Changes page
	Then the System configuration update page should be displayed
	And the system configuration update successful message should be displayed
	When the user clicks the 'CHED-PP' link from the Risk Engine header menu
	Then the CHED-PP imports and exports page should be displayed
	When the user clicks the Country rules link under the HMI imports and exports rules header
	Then the HMI (Import) Country Rules page should be displayed
	When the user selects 'Zambia' from the country dropdown on the HMI import country rules page
	And the user sets the inspection rate to 99 on the HMI import country rules page
	And the user ensures the Approved Inspection Service checkbox is checked on the HMI import country rules page
	And the user ensures the Permanent checkbox is checked on the HMI import country rules page
	And the user clicks the Confirm and send button on the HMI import country rules page
	Then the Confirmation of country rate change page should be displayed with the following details
		| Field                | Value            |
		| From                 | 0%               |
		| To                   | 99%              |
	When the user clicks the Confirm and send button on the confirmation of country rate change page
	Then the Rule change complete page should be displayed
	# Verify the rule in the HMI import country rules report
	When the user clicks the 'Reports' link from the Risk Engine header menu
	Then the Risk Engine Reports page should be displayed
	When the user clicks the CHED-PP reports link
	Then the CHED-PP reports page should be displayed
	When the user clicks the Country rules report link under the HMI reports header
	Then the View rules for all countries page should be displayed
	When the user scrolls to the bottom of the View rules for all countries page
	Then the HMI import country rule count is recorded as 'HMIRuleCount'
	When the user enters 'Zambia' in the HMI import country rules search field
	And the user sorts the HMI import country rules table by Id descending
	Then the top HMI import country rule row should match the following details
		| Field                       | Value  |
		| Country                     | Zambia |
		| Rate %                      | 99     |
		| Previous rate %             | 0      |
		| Approved Inspection Service | YES    |
		| Permanent rule              | YES    |
		| Start Date                  |        |
		| End Date                    |        |
	And the top HMI import country rule row should have Last Updated date as today's date
	And the top HMI import country rule row should have Created date as today's date
	And the user records the Id of the top HMI import country rule row as 'NewHMIRuleId'
	# Submit 4 matching CHED-PP notifications in IPAFFS (Zambia / 08105000)
	# --- APP-A ---
	When I navigate to the IPAFF application
	Then I should see type of Gateway login page
	And I have selected "Sign in with Government Gateway" as login type
	When I click Continue button from How do you want to sign in page
	Then I should redirected to the IPAFF Sign in using Government Gateway page
	When I have provided the IPAFF Trader credentials and signin
	Then the user should be logged into Notification page
	When the user clicks Create a new notification
	Then the About the consignment/What are you importing? page should be displayed with radio buttons
	When the user chooses 'Plants, plant products and other objects' option
	And the user clicks Save and continue
	Then the Origin of the plants plant product or other objects page should be displayed
	When the user chooses "Zambia" from the dropdown for Country of origin
	And the user clicks Save and continue
	Then the Origin of the import page should be displayed, showing "Zambia" as the Country of origin and Country from where consigned
	When the user clicks Save and continue
	Then Description of the goods How do you want to add your commodity details page should be displayed
	When the user selects 'Manual entry' option to add commodity details
	And the user clicks Save and continue
	Then the Description of the goods/Commodity page should be displayed
	When the user clicks Commodity code search tab
	And the user searches for the commodity code '08105000'
	Then the CHED PP commodity details should be populated '08105000' 'Kiwifruit'
	When the user selects EPPO code 'ATICH' checkbox
	And the user clicks Save and continue
	Then the Description of the goods Variety and class of commodity should be displayed
	When the user select 'Class I' class of EPPO code 'ATICH'
	And the user selects 'Hayward (Yellow flesh)' variety of EPPO code 'ATICH'
	And the user clicks Save and continue
	Then the selected commodity 'Kiwifruit' should be displayed with Commodity code '08105000' and Genus 'Actinidia chinensis' and EPPO code 'ATICH' and Class 'Class I' and Variety 'Hayward (Yellow flesh)'
	When the user clicks Save and continue
	Then What is the main reason for importing the consignment? page should be displayed
	When The user selects 'Internal market' radio option
	And the user clicks Save and continue
	Then the Notification Hub page should be displayed
	When the user clicks the Commodity hyperlink
	Then the Description of the goods/Commodity page should be displayed
	When the user selects the check box for the commodity code '08105000'
	And the user populates Number of packages as '10' for CHED PP commodity
	And the user selects type of package as 'Box' for CHED PP commodity
	And the user populates Quantity as '10' for CHED PP commodity
	And the user selects Quantity type as 'Kilograms' for CHED PP commodity
	And the user populates Net weight as '100' for CHED PP commodity
	And the user clicks Apply Button
	And the user clicks Save and continue
	Then the Additional details page should be displayed
	When the user enters the total gross weight '110'
	And the user clicks Save and continue
	Then Transport to the Border Control Post (BCP) page should be dislayed
	When the user populates the transport to the BCP details 'Heathrow Airport - GBLHR4PP' 'Eurobip' 'Road vehicle' 'YY10 KTP' 'No' 'Doc23456'
	And the user clicks Save and continue
	Then the Goods movement services page should be displayed
	When the user selects "No" for Are you using the Common Transit Convention (CTC)?
	And the user selects 'No' for Will the transport use the Goods Vehicle Movement Service (GVMS)?
	And the user clicks Save and continue
	Then the Contact details page should be displayed, pre-populated with the user's details
	When the user clicks Save and continue
	Then the Nominated contacts page should be displayed
	When the user clicks Save and continue
	Then the Accompanying documents page should be displayed
	When the user selects Document type 'Phytosanitary certificate'
	And the user enters Document reference 'PHYTOCERT123'
	And the user enters date of issue from last week
	And the user clicks on Add attachment link
	And the user uploads the document 'IPAFFS Test Document' in the format '.docx'
	Then the document 'IPAFFS Test Document' '.docx' is uploaded successfully
	When the user clicks Save and continue
	Then Importer, Packer, Delivery address and Consignor page should be displayed
	When the user verifies Importer details 'IPAFFS IDM Test' is pre-filled
	And the user clicks Add a delivery address link
	Then Search for an existing delivery address page should be displayed
	When the user selects one of the displayed delivery address "DEFRA"
	Then the chosen delivery address "DEFRA" should be displayed on the Traders page
	When the user clicks Add a consignor or exporter
	Then the Search for an existing consignor or exporter page should be displayed
	When the user selects a consignor or exporter "DEFRA"
	Then the chosen consignor or exporter should be displayed
	When the user clicks Save and continue
	Then the Review your notification page should be displayed
	When the user clicks Save and continue
	Then the Declaration page should be displayed
	When the user ticks the checkbox to declare that the information is true and correct
	And the user clicks Submit notification
	Then the Confirmation page should be displayed with the initial risk assessment
	And the user records the CHED Reference for 'APP_A'
	# --- APP-B ---
	When I navigate to the IPAFF application
	Then the Your import notifications page is displayed
	When the user clicks Create a new notification
	Then the About the consignment/What are you importing? page should be displayed with radio buttons
	When the user chooses 'Plants, plant products and other objects' option
	And the user clicks Save and continue
	Then the Origin of the plants plant product or other objects page should be displayed
	When the user chooses "Zambia" from the dropdown for Country of origin
	And the user clicks Save and continue
	Then the Origin of the import page should be displayed, showing "Zambia" as the Country of origin and Country from where consigned
	When the user clicks Save and continue
	Then Description of the goods How do you want to add your commodity details page should be displayed
	When the user selects 'Manual entry' option to add commodity details
	And the user clicks Save and continue
	Then the Description of the goods/Commodity page should be displayed
	When the user clicks Commodity code search tab
	And the user searches for the commodity code '08105000'
	Then the CHED PP commodity details should be populated '08105000' 'Kiwifruit'
	When the user selects EPPO code 'ATICH' checkbox
	And the user clicks Save and continue
	Then the Description of the goods Variety and class of commodity should be displayed
	When the user select 'Class I' class of EPPO code 'ATICH'
	And the user selects 'Hayward (Yellow flesh)' variety of EPPO code 'ATICH'
	And the user clicks Save and continue
	Then the selected commodity 'Kiwifruit' should be displayed with Commodity code '08105000' and Genus 'Actinidia chinensis' and EPPO code 'ATICH' and Class 'Class I' and Variety 'Hayward (Yellow flesh)'
	When the user clicks Save and continue
	Then What is the main reason for importing the consignment? page should be displayed
	When The user selects 'Internal market' radio option
	And the user clicks Save and continue
	Then the Notification Hub page should be displayed
	When the user clicks the Commodity hyperlink
	Then the Description of the goods/Commodity page should be displayed
	When the user selects the check box for the commodity code '08105000'
	And the user populates Number of packages as '10' for CHED PP commodity
	And the user selects type of package as 'Box' for CHED PP commodity
	And the user populates Quantity as '10' for CHED PP commodity
	And the user selects Quantity type as 'Kilograms' for CHED PP commodity
	And the user populates Net weight as '100' for CHED PP commodity
	And the user clicks Apply Button
	And the user clicks Save and continue
	Then the Additional details page should be displayed
	When the user enters the total gross weight '110'
	And the user clicks Save and continue
	Then Transport to the Border Control Post (BCP) page should be dislayed
	When the user populates the transport to the BCP details 'Heathrow Airport - GBLHR4PP' 'Eurobip' 'Road vehicle' 'YY10 KTP' 'No' 'Doc23456'
	And the user clicks Save and continue
	Then the Goods movement services page should be displayed
	When the user selects "No" for Are you using the Common Transit Convention (CTC)?
	And the user selects 'No' for Will the transport use the Goods Vehicle Movement Service (GVMS)?
	And the user clicks Save and continue
	Then the Contact details page should be displayed, pre-populated with the user's details
	When the user clicks Save and continue
	Then the Nominated contacts page should be displayed
	When the user clicks Save and continue
	Then the Accompanying documents page should be displayed
	When the user selects Document type 'Phytosanitary certificate'
	And the user enters Document reference 'PHYTOCERT123'
	And the user enters date of issue from last week
	And the user clicks on Add attachment link
	And the user uploads the document 'IPAFFS Test Document' in the format '.docx'
	Then the document 'IPAFFS Test Document' '.docx' is uploaded successfully
	When the user clicks Save and continue
	Then Importer, Packer, Delivery address and Consignor page should be displayed
	When the user verifies Importer details 'IPAFFS IDM Test' is pre-filled
	And the user clicks Add a delivery address link
	Then Search for an existing delivery address page should be displayed
	When the user selects one of the displayed delivery address "DEFRA"
	Then the chosen delivery address "DEFRA" should be displayed on the Traders page
	When the user clicks Add a consignor or exporter
	Then the Search for an existing consignor or exporter page should be displayed
	When the user selects a consignor or exporter "DEFRA"
	Then the chosen consignor or exporter should be displayed
	When the user clicks Save and continue
	Then the Review your notification page should be displayed
	When the user clicks Save and continue
	Then the Declaration page should be displayed
	When the user ticks the checkbox to declare that the information is true and correct
	And the user clicks Submit notification
	Then the Confirmation page should be displayed with the initial risk assessment
	And the user records the CHED Reference for 'APP_B'
	# --- APP-C ---
	When I navigate to the IPAFF application
	Then the Your import notifications page is displayed
	When the user clicks Create a new notification
	Then the About the consignment/What are you importing? page should be displayed with radio buttons
	When the user chooses 'Plants, plant products and other objects' option
	And the user clicks Save and continue
	Then the Origin of the plants plant product or other objects page should be displayed
	When the user chooses "Zambia" from the dropdown for Country of origin
	And the user clicks Save and continue
	Then the Origin of the import page should be displayed, showing "Zambia" as the Country of origin and Country from where consigned
	When the user clicks Save and continue
	Then Description of the goods How do you want to add your commodity details page should be displayed
	When the user selects 'Manual entry' option to add commodity details
	And the user clicks Save and continue
	Then the Description of the goods/Commodity page should be displayed
	When the user clicks Commodity code search tab
	And the user searches for the commodity code '08105000'
	Then the CHED PP commodity details should be populated '08105000' 'Kiwifruit'
	When the user selects EPPO code 'ATICH' checkbox
	And the user clicks Save and continue
	Then the Description of the goods Variety and class of commodity should be displayed
	When the user select 'Class I' class of EPPO code 'ATICH'
	And the user selects 'Hayward (Yellow flesh)' variety of EPPO code 'ATICH'
	And the user clicks Save and continue
	Then the selected commodity 'Kiwifruit' should be displayed with Commodity code '08105000' and Genus 'Actinidia chinensis' and EPPO code 'ATICH' and Class 'Class I' and Variety 'Hayward (Yellow flesh)'
	When the user clicks Save and continue
	Then What is the main reason for importing the consignment? page should be displayed
	When The user selects 'Internal market' radio option
	And the user clicks Save and continue
	Then the Notification Hub page should be displayed
	When the user clicks the Commodity hyperlink
	Then the Description of the goods/Commodity page should be displayed
	When the user selects the check box for the commodity code '08105000'
	And the user populates Number of packages as '10' for CHED PP commodity
	And the user selects type of package as 'Box' for CHED PP commodity
	And the user populates Quantity as '10' for CHED PP commodity
	And the user selects Quantity type as 'Kilograms' for CHED PP commodity
	And the user populates Net weight as '100' for CHED PP commodity
	And the user clicks Apply Button
	And the user clicks Save and continue
	Then the Additional details page should be displayed
	When the user enters the total gross weight '110'
	And the user clicks Save and continue
	Then Transport to the Border Control Post (BCP) page should be dislayed
	When the user populates the transport to the BCP details 'Heathrow Airport - GBLHR4PP' 'Eurobip' 'Road vehicle' 'YY10 KTP' 'No' 'Doc23456'
	And the user clicks Save and continue
	Then the Goods movement services page should be displayed
	When the user selects "No" for Are you using the Common Transit Convention (CTC)?
	And the user selects 'No' for Will the transport use the Goods Vehicle Movement Service (GVMS)?
	And the user clicks Save and continue
	Then the Contact details page should be displayed, pre-populated with the user's details
	When the user clicks Save and continue
	Then the Nominated contacts page should be displayed
	When the user clicks Save and continue
	Then the Accompanying documents page should be displayed
	When the user selects Document type 'Phytosanitary certificate'
	And the user enters Document reference 'PHYTOCERT123'
	And the user enters date of issue from last week
	And the user clicks on Add attachment link
	And the user uploads the document 'IPAFFS Test Document' in the format '.docx'
	Then the document 'IPAFFS Test Document' '.docx' is uploaded successfully
	When the user clicks Save and continue
	Then Importer, Packer, Delivery address and Consignor page should be displayed
	When the user verifies Importer details 'IPAFFS IDM Test' is pre-filled
	And the user clicks Add a delivery address link
	Then Search for an existing delivery address page should be displayed
	When the user selects one of the displayed delivery address "DEFRA"
	Then the chosen delivery address "DEFRA" should be displayed on the Traders page
	When the user clicks Add a consignor or exporter
	Then the Search for an existing consignor or exporter page should be displayed
	When the user selects a consignor or exporter "DEFRA"
	Then the chosen consignor or exporter should be displayed
	When the user clicks Save and continue
	Then the Review your notification page should be displayed
	When the user clicks Save and continue
	Then the Declaration page should be displayed
	When the user ticks the checkbox to declare that the information is true and correct
	And the user clicks Submit notification
	Then the Confirmation page should be displayed with the initial risk assessment
	And the user records the CHED Reference for 'APP_C'
	# --- APP-D ---
	When I navigate to the IPAFF application
	Then the Your import notifications page is displayed
	When the user clicks Create a new notification
	Then the About the consignment/What are you importing? page should be displayed with radio buttons
	When the user chooses 'Plants, plant products and other objects' option
	And the user clicks Save and continue
	Then the Origin of the plants plant product or other objects page should be displayed
	When the user chooses "Zambia" from the dropdown for Country of origin
	And the user clicks Save and continue
	Then the Origin of the import page should be displayed, showing "Zambia" as the Country of origin and Country from where consigned
	When the user clicks Save and continue
	Then Description of the goods How do you want to add your commodity details page should be displayed
	When the user selects 'Manual entry' option to add commodity details
	And the user clicks Save and continue
	Then the Description of the goods/Commodity page should be displayed
	When the user clicks Commodity code search tab
	And the user searches for the commodity code '08105000'
	Then the CHED PP commodity details should be populated '08105000' 'Kiwifruit'
	When the user selects EPPO code 'ATICH' checkbox
	And the user clicks Save and continue
	Then the Description of the goods Variety and class of commodity should be displayed
	When the user select 'Class I' class of EPPO code 'ATICH'
	And the user selects 'Hayward (Yellow flesh)' variety of EPPO code 'ATICH'
	And the user clicks Save and continue
	Then the selected commodity 'Kiwifruit' should be displayed with Commodity code '08105000' and Genus 'Actinidia chinensis' and EPPO code 'ATICH' and Class 'Class I' and Variety 'Hayward (Yellow flesh)'
	When the user clicks Save and continue
	Then What is the main reason for importing the consignment? page should be displayed
	When The user selects 'Internal market' radio option
	And the user clicks Save and continue
	Then the Notification Hub page should be displayed
	When the user clicks the Commodity hyperlink
	Then the Description of the goods/Commodity page should be displayed
	When the user selects the check box for the commodity code '08105000'
	And the user populates Number of packages as '10' for CHED PP commodity
	And the user selects type of package as 'Box' for CHED PP commodity
	And the user populates Quantity as '10' for CHED PP commodity
	And the user selects Quantity type as 'Kilograms' for CHED PP commodity
	And the user populates Net weight as '100' for CHED PP commodity
	And the user clicks Apply Button
	And the user clicks Save and continue
	Then the Additional details page should be displayed
	When the user enters the total gross weight '110'
	And the user clicks Save and continue
	Then Transport to the Border Control Post (BCP) page should be dislayed
	When the user populates the transport to the BCP details 'Heathrow Airport - GBLHR4PP' 'Eurobip' 'Road vehicle' 'YY10 KTP' 'No' 'Doc23456'
	And the user clicks Save and continue
	Then the Goods movement services page should be displayed
	When the user selects "No" for Are you using the Common Transit Convention (CTC)?
	And the user selects 'No' for Will the transport use the Goods Vehicle Movement Service (GVMS)?
	And the user clicks Save and continue
	Then the Contact details page should be displayed, pre-populated with the user's details
	When the user clicks Save and continue
	Then the Nominated contacts page should be displayed
	When the user clicks Save and continue
	Then the Accompanying documents page should be displayed
	When the user selects Document type 'Phytosanitary certificate'
	And the user enters Document reference 'PHYTOCERT123'
	And the user enters date of issue from last week
	And the user clicks on Add attachment link
	And the user uploads the document 'IPAFFS Test Document' in the format '.docx'
	Then the document 'IPAFFS Test Document' '.docx' is uploaded successfully
	When the user clicks Save and continue
	Then Importer, Packer, Delivery address and Consignor page should be displayed
	When the user verifies Importer details 'IPAFFS IDM Test' is pre-filled
	And the user clicks Add a delivery address link
	Then Search for an existing delivery address page should be displayed
	When the user selects one of the displayed delivery address "DEFRA"
	Then the chosen delivery address "DEFRA" should be displayed on the Traders page
	When the user clicks Add a consignor or exporter
	Then the Search for an existing consignor or exporter page should be displayed
	When the user selects a consignor or exporter "DEFRA"
	Then the chosen consignor or exporter should be displayed
	When the user clicks Save and continue
	Then the Review your notification page should be displayed
	When the user clicks Save and continue
	Then the Declaration page should be displayed
	When the user ticks the checkbox to declare that the information is true and correct
	And the user clicks Submit notification
	Then the Confirmation page should be displayed with the initial risk assessment
	And the user records the CHED Reference for 'APP_D'
	# Validate via Risk Decision Report - APP-A (Total=1, Triggered=1, IsTriggered=true)
	When I navigate to the Risk Engine application
	Then the Risk Engine Home page should be displayed
	When the user clicks the 'Reports' link from the Risk Engine header menu
	Then the Risk Engine Reports page should be displayed
	When the user clicks the CHED-PP reports link
	Then the CHED-PP reports page should be displayed
	When the user clicks the Risk decision report link
	Then the Risk decision report page should be displayed
	When the user enters the recorded CHED Reference for 'APP_A' in the Risk decision search box and clicks Search
	Then the Risk decision report returns one matching record
	When the user clicks the Expand button for the CHED Reference of 'APP_A'
	And the user clicks the Requests details link
	Then the Requests section is expanded with details from IPAFFS
	When the user clicks the Decision details link
	Then the Decision section contains a DecisionRule matching the recorded 'NewHMIRuleId' with the following values
		| Field          | Value         |
		| RuleType       | CountryRule   |
		| RegulatorType  | HMIImport     |
		| Rate           | 50            |
		| Total          | 1             |
		| Triggered      | 1             |
		| IsTriggered    | true          |
	And 'APP_A' is complete
	# Validate via Risk Decision Report - APP-B (Total=2, Triggered=1, IsTriggered=false)
	When the user enters the recorded CHED Reference for 'APP_B' in the Risk decision search box and clicks Search
	Then the Risk decision report returns one matching record
	When the user clicks the Expand button for the CHED Reference of 'APP_B'
	And the user clicks the Requests details link
	Then the Requests section is expanded with details from IPAFFS
	When the user clicks the Decision details link
	Then the Decision section contains a DecisionRule matching the recorded 'NewHMIRuleId' with the following values
		| Field          | Value         |
		| RuleType       | CountryRule   |
		| RegulatorType  | HMIImport     |
		| Rate           | 50            |
		| Total          | 2             |
		| Triggered      | 1             |
		| IsTriggered    | false         |
	And 'APP_B' is complete
	# Validate via Risk Decision Report - APP-C (Total=3, Triggered=1, IsTriggered=false)
	When the user enters the recorded CHED Reference for 'APP_C' in the Risk decision search box and clicks Search
	Then the Risk decision report returns one matching record
	When the user clicks the Expand button for the CHED Reference of 'APP_C'
	And the user clicks the Requests details link
	Then the Requests section is expanded with details from IPAFFS
	When the user clicks the Decision details link
	Then the Decision section contains a DecisionRule matching the recorded 'NewHMIRuleId' with the following values
		| Field          | Value         |
		| RuleType       | CountryRule   |
		| RegulatorType  | HMIImport     |
		| Rate           | 50            |
		| Total          | 3             |
		| Triggered      | 1             |
		| IsTriggered    | false         |
	And 'APP_C' is complete
	# Validate via Risk Decision Report - APP-D (Total=4, Triggered=2, IsTriggered=true)
	When the user enters the recorded CHED Reference for 'APP_D' in the Risk decision search box and clicks Search
	Then the Risk decision report returns one matching record
	When the user clicks the Expand button for the CHED Reference of 'APP_D'
	And the user clicks the Requests details link
	Then the Requests section is expanded with details from IPAFFS
	When the user clicks the Decision details link
	Then the Decision section contains a DecisionRule matching the recorded 'NewHMIRuleId' with the following values
		| Field          | Value         |
		| RuleType       | CountryRule   |
		| RegulatorType  | HMIImport     |
		| Rate           | 50            |
		| Total          | 4             |
		| Triggered      | 2             |
		| IsTriggered    | true          |
	And 'APP_D' is complete
	# Delete the rule created by this test
	When the user clicks the 'Reports' link from the Risk Engine header menu
	Then the Risk Engine Reports page should be displayed
	When the user clicks the CHED-PP reports link
	Then the CHED-PP reports page should be displayed
	When the user clicks the Country rules report link under the HMI reports header
	Then the View rules for all countries page should be displayed
	When the user enters 'Zambia' in the HMI import country rules search field
	And the user sorts the HMI import country rules table by Id descending
	And the user ticks the Select to Delete checkbox for HMI import country rule Id recorded as 'NewHMIRuleId'
	Then the View rules for all countries page should display the '1 rule selected across all pages' info banner
	When the user clicks the Delete Rules button on the View rules for all countries page
	Then the Confirm rule deletion dialog should be displayed with 1 rules selected for deletion on the View rules for all countries page
	When the user clicks the Delete rules button on the confirmation dialog on the View rules for all countries page
	Then the Confirm rule deletion dialog should be closed on the View rules for all countries page
	And the HMI import country rule Id recorded as 'NewHMIRuleId' should no longer be present in the rules table
	When the user scrolls to the bottom of the View rules for all countries page
	Then the HMI import country rule count should be 1 less than 'HMIRuleCount'
	# Reset AIS Country Rate on CHED-PP HMI System Configuration page
	When the user clicks the 'CHED-PP' link from the Risk Engine header menu
	Then the CHED-PP imports and exports page should be displayed
	When the user clicks the System settings for HMI rules link
	Then the HMI System Configuration page should be displayed
	When the user resets the AIS Country Rate back to the value noted at the start
	And the user clicks the Send and continue button on the HMI System Configuration page
	Then the Confirm HMI System Configuration Changes page should be displayed
	And the AIS Country Rate should be displayed and reset back to the value noted at the start
	When the user clicks the Confirm and send button on the Confirm HMI System Configuration Changes page
	Then the System configuration update page should be displayed
	And the system configuration update successful message should be displayed

@SPS-9509
Scenario: New HMI export commodity rule for CHEDPP - SPS-9509
	# Create a new HMI export commodity rule
	Given that I navigate to the Risk Engine application
	When I have provided the Risk Engine admin credentials and signed in
	Then the Risk Engine Home page should be displayed
	When the user clicks the 'CHED-PP' link from the Risk Engine header menu
	Then the CHED-PP imports and exports page should be displayed
	When the user clicks the HMI export commodity rules link
	Then the HMI (Export) Commodity Rules page should be displayed
	When the user selects 'Apple' from the commodity dropdown on the HMI export commodity rules page
	And the user selects 'Fuji' from the variety dropdown on the HMI export commodity rules page
	And the user sets the inspection rate to 50 on the HMI export commodity rules page
	And the user ensures the Permanent checkbox is checked on the HMI export commodity rules page
	And the user clicks the Confirm and send button on the HMI export commodity rules page
	Then the Confirmation of commodity rate change page should be displayed with the following details
		| Field           | Value |
		| From            | 0%    |
		| To              | 50%   |
		| Commodity Group | NONE  |
		| Commodity       | Apple |
		| Variety         | Fuji  |
	When the user clicks the Confirm and send button on the confirmation of commodity rate change page
	Then the Rule change complete page should be displayed
	# Verify the rule in the HMI exports commodity rules report
	When the user clicks the 'Reports' link from the Risk Engine header menu
	Then the Risk Engine Reports page should be displayed
	When the user clicks the CHED-PP reports link
	Then the CHED-PP reports page should be displayed
	When the user clicks the HMI exports commodity rules report link
	Then the View all HMI (Export) Commodity Rules report page should be displayed
	When the user scrolls to the bottom of the HMI (Export) Commodity Rules report page
	Then the HMI export commodity rule count is recorded as 'HMIExportRuleCount'
	When the user enters 'Fuji' in the HMI export commodity rules search field
	And the user sorts the HMI export commodity rules table by Id descending
	Then the top HMI export commodity rule row should match the following details
		| Field           | Value |
		| Commodity       | Apple |
		| Variety         | Fuji  |
		| Rate %          | 50    |
		| Previous rate % | 0     |
		| Permanent       | Yes   |
		| Start date      |       |
		| End date        |       |
	And the user records the Id of the top HMI export commodity rule row as 'NewHMIExportRuleId'
	# Submit 4 matching exporter portal applications (Apple / Fuji / Certificate of conformity)
	# --- APP-A ---
	Given that I navigate to the Exporter Portal
	Then I should see type of Gateway login page
	And I have selected 'Sign in with Government Gateway' as login type
	When I click Continue button from How do you want to sign in page
	Then I should be redirected to the Exporter Portal Sign in using Government Gateway page
	When I have provided the Exporter Trader credentials and signin
	Then the Exporter Portal homepage should be displayed
	And the Your applications page is displayed
	When the user clicks the Start a new application button
	Then the What are you exporting? page is displayed
	When the user selects 'Plants and fresh produce' and clicks the Continue button on the What are you exporting? page
	Then the What do you need to do? page is displayed
	When the user selects 'Apply for a certificate of conformity' and clicks the Continue button on the What do you need to do? page
	Then the Destination country page is displayed
	When the user searches for destination country 'France' and clicks the Continue button
	Then the Create a reference page is displayed
	When the user enters a reference number and clicks the Save and continue button
	Then the Your application page is displayed
	When the user clicks the What's in your consignment? link
	Then the How do you want to add commodities to your consignment? page is displayed
	When the user selects 'Manually, by adding one at a time' and clicks the Continue button on the How do you want to add commodities to your consignment? page
	Then the What are you exporting? page is displayed
	When the user selects commodity 'Apple' and clicks the Continue button
	Then the Add 'commodities' to your consignment page is displayed
	When the user enters commodity details with variety 'Variety', specific variety 'Fuji', quality class 'Class I', country of origin 'United Kingdom', net weight per package '100', number of packages '10', type of packaging 'Box' and reusable packaging 'Yes'
	And the user clicks the Save and continue button on the Add 'commodities' to your consignment page
	Then the Your commodities page is displayed with the commodity line just entered
	When the user selects 'No, I have finished adding commodities' and clicks the Save and continue button on the Your commodities page
	Then the Your application page is displayed
	When the user clicks the What are the inspection details? link
	Then the What are the inspection details? page is displayed
	When the user selects an inspection address and continues
	Then the Do you want to select this inspection address? page is displayed
	When the user selects 'Yes, select this inspection address' and clicks the Continue button on the Do you want to select this inspection address? page
	Then the Who is the contact for this application? page is displayed
	When the user enters valid contact details and clicks the Save and continue button
	Then the When and where will the consignment be ready? page is displayed
	When the user enters a valid ready date, time and place and clicks the Save and continue button
	Then the Your application page is displayed
	When the user clicks the How will this consignment be transported? link
	Then the How will this consignment be transported? page is displayed
	When the user selects a transport method and clicks the Save and continue button
	Then the Your application page is displayed
	When the user clicks the What are the packer details? link
	Then the What are the packing details as they appear on the packaging? page is displayed
	When the user selects the middle packer details option and clicks the Save and continue button
	Then the Your application page is displayed
	When the user clicks the Check your answers and submit your application link
	Then the Review your answers page is displayed
	When the user clicks the Continue button on the Review your answers page
	Then the When do you need the certificate? page is displayed
	When the user enters a valid date and time at least 24 hours in the future and clicks the Continue button
	Then the Exporter declaration page is displayed
	When the user ticks the exporter declaration checkbox
	And the user clicks the Submit application button
	Then the You have successfully submitted your application for a certificate of conformity page is displayed
	And the user records the APHA reference number for 'APP_A'
	# --- APP-B ---
	When I navigate to the Exporter Portal
	Then the Exporter Portal homepage should be displayed
	And the Your applications page is displayed
	When the user clicks the Start a new application button
	Then the What are you exporting? page is displayed
	When the user selects 'Plants and fresh produce' and clicks the Continue button on the What are you exporting? page
	Then the What do you need to do? page is displayed
	When the user selects 'Apply for a certificate of conformity' and clicks the Continue button on the What do you need to do? page
	Then the Destination country page is displayed
	When the user searches for destination country 'France' and clicks the Continue button
	Then the Create a reference page is displayed
	When the user enters a reference number and clicks the Save and continue button
	Then the Your application page is displayed
	When the user clicks the What's in your consignment? link
	Then the How do you want to add commodities to your consignment? page is displayed
	When the user selects 'Manually, by adding one at a time' and clicks the Continue button on the How do you want to add commodities to your consignment? page
	Then the What are you exporting? page is displayed
	When the user selects commodity 'Apple' and clicks the Continue button
	Then the Add 'commodities' to your consignment page is displayed
	When the user enters commodity details with variety 'Variety', specific variety 'Fuji', quality class 'Class I', country of origin 'United Kingdom', net weight per package '100', number of packages '10', type of packaging 'Box' and reusable packaging 'Yes'
	And the user clicks the Save and continue button on the Add 'commodities' to your consignment page
	Then the Your commodities page is displayed with the commodity line just entered
	When the user selects 'No, I have finished adding commodities' and clicks the Save and continue button on the Your commodities page
	Then the Your application page is displayed
	When the user clicks the What are the inspection details? link
	Then the What are the inspection details? page is displayed
	When the user selects an inspection address and continues
	Then the Do you want to select this inspection address? page is displayed
	When the user selects 'Yes, select this inspection address' and clicks the Continue button on the Do you want to select this inspection address? page
	Then the Who is the contact for this application? page is displayed
	When the user enters valid contact details and clicks the Save and continue button
	Then the When and where will the consignment be ready? page is displayed
	When the user enters a valid ready date, time and place and clicks the Save and continue button
	Then the Your application page is displayed
	When the user clicks the How will this consignment be transported? link
	Then the How will this consignment be transported? page is displayed
	When the user selects a transport method and clicks the Save and continue button
	Then the Your application page is displayed
	When the user clicks the What are the packer details? link
	Then the What are the packing details as they appear on the packaging? page is displayed
	When the user selects the middle packer details option and clicks the Save and continue button
	Then the Your application page is displayed
	When the user clicks the Check your answers and submit your application link
	Then the Review your answers page is displayed
	When the user clicks the Continue button on the Review your answers page
	Then the When do you need the certificate? page is displayed
	When the user enters a valid date and time at least 24 hours in the future and clicks the Continue button
	Then the Exporter declaration page is displayed
	When the user ticks the exporter declaration checkbox
	And the user clicks the Submit application button
	Then the You have successfully submitted your application for a certificate of conformity page is displayed
	And the user records the APHA reference number for 'APP_B'
	# --- APP-C ---
	When I navigate to the Exporter Portal
	Then the Exporter Portal homepage should be displayed
	And the Your applications page is displayed
	When the user clicks the Start a new application button
	Then the What are you exporting? page is displayed
	When the user selects 'Plants and fresh produce' and clicks the Continue button on the What are you exporting? page
	Then the What do you need to do? page is displayed
	When the user selects 'Apply for a certificate of conformity' and clicks the Continue button on the What do you need to do? page
	Then the Destination country page is displayed
	When the user searches for destination country 'France' and clicks the Continue button
	Then the Create a reference page is displayed
	When the user enters a reference number and clicks the Save and continue button
	Then the Your application page is displayed
	When the user clicks the What's in your consignment? link
	Then the How do you want to add commodities to your consignment? page is displayed
	When the user selects 'Manually, by adding one at a time' and clicks the Continue button on the How do you want to add commodities to your consignment? page
	Then the What are you exporting? page is displayed
	When the user selects commodity 'Apple' and clicks the Continue button
	Then the Add 'commodities' to your consignment page is displayed
	When the user enters commodity details with variety 'Variety', specific variety 'Fuji', quality class 'Class I', country of origin 'United Kingdom', net weight per package '100', number of packages '10', type of packaging 'Box' and reusable packaging 'Yes'
	And the user clicks the Save and continue button on the Add 'commodities' to your consignment page
	Then the Your commodities page is displayed with the commodity line just entered
	When the user selects 'No, I have finished adding commodities' and clicks the Save and continue button on the Your commodities page
	Then the Your application page is displayed
	When the user clicks the What are the inspection details? link
	Then the What are the inspection details? page is displayed
	When the user selects an inspection address and continues
	Then the Do you want to select this inspection address? page is displayed
	When the user selects 'Yes, select this inspection address' and clicks the Continue button on the Do you want to select this inspection address? page
	Then the Who is the contact for this application? page is displayed
	When the user enters valid contact details and clicks the Save and continue button
	Then the When and where will the consignment be ready? page is displayed
	When the user enters a valid ready date, time and place and clicks the Save and continue button
	Then the Your application page is displayed
	When the user clicks the How will this consignment be transported? link
	Then the How will this consignment be transported? page is displayed
	When the user selects a transport method and clicks the Save and continue button
	Then the Your application page is displayed
	When the user clicks the What are the packer details? link
	Then the What are the packing details as they appear on the packaging? page is displayed
	When the user selects the middle packer details option and clicks the Save and continue button
	Then the Your application page is displayed
	When the user clicks the Check your answers and submit your application link
	Then the Review your answers page is displayed
	When the user clicks the Continue button on the Review your answers page
	Then the When do you need the certificate? page is displayed
	When the user enters a valid date and time at least 24 hours in the future and clicks the Continue button
	Then the Exporter declaration page is displayed
	When the user ticks the exporter declaration checkbox
	And the user clicks the Submit application button
	Then the You have successfully submitted your application for a certificate of conformity page is displayed
	And the user records the APHA reference number for 'APP_C'
	# --- APP-D ---
	When I navigate to the Exporter Portal
	Then the Exporter Portal homepage should be displayed
	And the Your applications page is displayed
	When the user clicks the Start a new application button
	Then the What are you exporting? page is displayed
	When the user selects 'Plants and fresh produce' and clicks the Continue button on the What are you exporting? page
	Then the What do you need to do? page is displayed
	When the user selects 'Apply for a certificate of conformity' and clicks the Continue button on the What do you need to do? page
	Then the Destination country page is displayed
	When the user searches for destination country 'France' and clicks the Continue button
	Then the Create a reference page is displayed
	When the user enters a reference number and clicks the Save and continue button
	Then the Your application page is displayed
	When the user clicks the What's in your consignment? link
	Then the How do you want to add commodities to your consignment? page is displayed
	When the user selects 'Manually, by adding one at a time' and clicks the Continue button on the How do you want to add commodities to your consignment? page
	Then the What are you exporting? page is displayed
	When the user selects commodity 'Apple' and clicks the Continue button
	Then the Add 'commodities' to your consignment page is displayed
	When the user enters commodity details with variety 'Variety', specific variety 'Fuji', quality class 'Class I', country of origin 'United Kingdom', net weight per package '100', number of packages '10', type of packaging 'Box' and reusable packaging 'Yes'
	And the user clicks the Save and continue button on the Add 'commodities' to your consignment page
	Then the Your commodities page is displayed with the commodity line just entered
	When the user selects 'No, I have finished adding commodities' and clicks the Save and continue button on the Your commodities page
	Then the Your application page is displayed
	When the user clicks the What are the inspection details? link
	Then the What are the inspection details? page is displayed
	When the user selects an inspection address and continues
	Then the Do you want to select this inspection address? page is displayed
	When the user selects 'Yes, select this inspection address' and clicks the Continue button on the Do you want to select this inspection address? page
	Then the Who is the contact for this application? page is displayed
	When the user enters valid contact details and clicks the Save and continue button
	Then the When and where will the consignment be ready? page is displayed
	When the user enters a valid ready date, time and place and clicks the Save and continue button
	Then the Your application page is displayed
	When the user clicks the How will this consignment be transported? link
	Then the How will this consignment be transported? page is displayed
	When the user selects a transport method and clicks the Save and continue button
	Then the Your application page is displayed
	When the user clicks the What are the packer details? link
	Then the What are the packing details as they appear on the packaging? page is displayed
	When the user selects the middle packer details option and clicks the Save and continue button
	Then the Your application page is displayed
	When the user clicks the Check your answers and submit your application link
	Then the Review your answers page is displayed
	When the user clicks the Continue button on the Review your answers page
	Then the When do you need the certificate? page is displayed
	When the user enters a valid date and time at least 24 hours in the future and clicks the Continue button
	Then the Exporter declaration page is displayed
	When the user ticks the exporter declaration checkbox
	And the user clicks the Submit application button
	Then the You have successfully submitted your application for a certificate of conformity page is displayed
	And the user records the APHA reference number for 'APP_D'
	# Validate via Risk Decision Report - APP-A (Total=1, Triggered=1, IsTriggered=true)
	When I navigate to the Risk Engine application
	Then the Risk Engine Home page should be displayed
	When the user clicks the 'Reports' link from the Risk Engine header menu
	Then the Risk Engine Reports page should be displayed
	When the user clicks the CHED-PP reports link
	Then the CHED-PP reports page should be displayed
	When the user clicks the Risk decision report link
	Then the Risk decision report page should be displayed
	When the user enters the recorded APHA Reference for 'APP_A' in the Risk decision search box and clicks Search
	Then the Risk decision report returns one matching record
	When the user clicks the Expand button for the APHA Reference of 'APP_A'
	And the user clicks the Requests details link
	Then the Requests section is expanded with details from Exporter Portal
	When the user clicks the Decision details link
	Then the Decision section contains a DecisionRule matching the recorded 'NewHMIExportRuleId' with the following values
		| Field          | Value         |
		| RuleType       | CommodityRule |
		| RegulatorType  | HMIExport     |
		| Rate           | 50            |
		| Total          | 1             |
		| Triggered      | 1             |
		| IsTriggered    | true          |
	And 'APP_A' is complete
	# Validate via Risk Decision Report - APP-B (Total=2, Triggered=1, IsTriggered=false)
	When the user enters the recorded APHA Reference for 'APP_B' in the Risk decision search box and clicks Search
	Then the Risk decision report returns one matching record
	When the user clicks the Expand button for the APHA Reference of 'APP_B'
	And the user clicks the Requests details link
	Then the Requests section is expanded with details from Exporter Portal
	When the user clicks the Decision details link
	Then the Decision section contains a DecisionRule matching the recorded 'NewHMIExportRuleId' with the following values
		| Field          | Value         |
		| RuleType       | CommodityRule |
		| RegulatorType  | HMIExport     |
		| Rate           | 50            |
		| Total          | 2             |
		| Triggered      | 1             |
		| IsTriggered    | false         |
	And 'APP_B' is complete
	# Validate via Risk Decision Report - APP-C (Total=3, Triggered=1, IsTriggered=false)
	When the user enters the recorded APHA Reference for 'APP_C' in the Risk decision search box and clicks Search
	Then the Risk decision report returns one matching record
	When the user clicks the Expand button for the APHA Reference of 'APP_C'
	And the user clicks the Requests details link
	Then the Requests section is expanded with details from Exporter Portal
	When the user clicks the Decision details link
	Then the Decision section contains a DecisionRule matching the recorded 'NewHMIExportRuleId' with the following values
		| Field          | Value         |
		| RuleType       | CommodityRule |
		| RegulatorType  | HMIExport     |
		| Rate           | 50            |
		| Total          | 3             |
		| Triggered      | 1             |
		| IsTriggered    | false         |
	And 'APP_C' is complete
	# Validate via Risk Decision Report - APP-D (Total=4, Triggered=2, IsTriggered=true)
	When the user enters the recorded APHA Reference for 'APP_D' in the Risk decision search box and clicks Search
	Then the Risk decision report returns one matching record
	When the user clicks the Expand button for the APHA Reference of 'APP_D'
	And the user clicks the Requests details link
	Then the Requests section is expanded with details from Exporter Portal
	When the user clicks the Decision details link
	Then the Decision section contains a DecisionRule matching the recorded 'NewHMIExportRuleId' with the following values
		| Field          | Value         |
		| RuleType       | CommodityRule |
		| RegulatorType  | HMIExport     |
		| Rate           | 50            |
		| Total          | 4             |
		| Triggered      | 2             |
		| IsTriggered    | true          |
	And 'APP_D' is complete
	# Delete the rule created by this test
	When the user clicks the 'Reports' link from the Risk Engine header menu
	Then the Risk Engine Reports page should be displayed
	When the user clicks the CHED-PP reports link
	Then the CHED-PP reports page should be displayed
	When the user clicks the HMI exports commodity rules report link
	Then the View all HMI (Export) Commodity Rules report page should be displayed
	When the user enters 'Fuji' in the HMI export commodity rules search field
	And the user sorts the HMI export commodity rules table by Id descending
	And the user ticks the Select to Delete checkbox for HMI export commodity rule Id recorded as 'NewHMIExportRuleId'
	Then the info banner should display '1 rule selected across all pages' on the View all HMI (Export) Commodity Rules page
	When the user clicks the Delete Rules button on the View all HMI (Export) Commodity Rules page
	Then the Confirm rule deletion dialog should be displayed with 1 rules selected for deletion on the View all HMI (Export) Commodity Rules page
	When the user clicks the Delete rules button on the confirmation dialog on the View all HMI (Export) Commodity Rules page
	Then the Confirm rule deletion dialog should be closed on the View all HMI (Export) Commodity Rules page
	And the HMI export commodity rule Id recorded as 'NewHMIExportRuleId' should no longer be present in the rules table
	When the user scrolls to the bottom of the HMI (Export) Commodity Rules report page
	Then the HMI export commodity rule count should be 1 less than 'HMIExportRuleCount'

@SPS-9510
Scenario: New exporter application for a certificate of conformity - SPS-9510
	Given that I navigate to the Exporter Portal
	Then I should see type of Gateway login page
	And I have selected 'Sign in with Government Gateway' as login type
	When I click Continue button from How do you want to sign in page
	Then I should be redirected to the Exporter Portal Sign in using Government Gateway page
	When I have provided the Exporter Trader credentials and signin
	Then the Exporter Portal homepage should be displayed
	And the Your applications page is displayed
	When the user clicks the Start a new application button
	Then the What are you exporting? page is displayed
	When the user selects 'Plants and fresh produce' and clicks the Continue button on the What are you exporting? page
	Then the What do you need to do? page is displayed
	When the user selects 'Apply for a certificate of conformity' and clicks the Continue button on the What do you need to do? page
	Then the Destination country page is displayed
	When the user searches for destination country 'France' and clicks the Continue button
	Then the Create a reference page is displayed
	When the user enters a reference number and clicks the Save and continue button
	Then the Your application page is displayed
	When the user clicks the What's in your consignment? link
	Then the How do you want to add commodities to your consignment? page is displayed
	When the user selects 'Manually, by adding one at a time' and clicks the Continue button on the How do you want to add commodities to your consignment? page
	Then the What are you exporting? page is displayed
	When the user selects commodity 'Apple' and clicks the Continue button
	Then the Add 'commodities' to your consignment page is displayed
	When the user enters commodity details with variety 'Variety', specific variety 'Gala', quality class 'Class I', country of origin 'United Kingdom', net weight per package '100', number of packages '10', type of packaging 'Box' and reusable packaging 'Yes'
	And the user clicks the Save and continue button on the Add 'commodities' to your consignment page
	Then the Your commodities page is displayed with the commodity line just entered
	When the user selects 'No, I have finished adding commodities' and clicks the Save and continue button on the Your commodities page
	Then the Your application page is displayed
	When the user clicks the What are the inspection details? link
	Then the What are the inspection details? page is displayed
	When the user selects an inspection address and continues
	Then the Do you want to select this inspection address? page is displayed
	When the user selects 'Yes, select this inspection address' and clicks the Continue button on the Do you want to select this inspection address? page
	Then the Who is the contact for this application? page is displayed
	When the user enters valid contact details and clicks the Save and continue button
	Then the When and where will the consignment be ready? page is displayed
	When the user enters a valid ready date, time and place and clicks the Save and continue button
	Then the Your application page is displayed
	When the user clicks the How will this consignment be transported? link
	Then the How will this consignment be transported? page is displayed
	When the user selects a transport method and clicks the Save and continue button
	Then the Your application page is displayed
	When the user clicks the What are the packer details? link
	Then the What are the packing details as they appear on the packaging? page is displayed
	When the user selects the middle packer details option and clicks the Save and continue button
	Then the Your application page is displayed
	When the user clicks the Check your answers and submit your application link
	Then the Review your answers page is displayed
	When the user clicks the Continue button on the Review your answers page
	Then the When do you need the certificate? page is displayed
	When the user enters a valid date and time at least 24 hours in the future and clicks the Continue button
	Then the Exporter declaration page is displayed
	When the user ticks the exporter declaration checkbox
	And the user clicks the Submit application button
	Then the You have successfully submitted your application for a certificate of conformity page is displayed
	And the user records the APHA reference number for 'SPS-9510'

@SPS-9512
Scenario: New Global inspection rules for HMI import CHED PP - SPS-9512
	# Update the default inspection rate for HMI (Import)
	Given that I navigate to the Risk Engine application
	When I have provided the Risk Engine admin credentials and signed in
	Then the Risk Engine Home page should be displayed
	When the user clicks the 'CHED-PP' link from the Risk Engine header menu
	Then the CHED-PP imports and exports page should be displayed
	When the user clicks the Global inspection rules link under the HMI imports and exports rules header
	Then the Default rules page should be displayed
	When the user makes a note of the HMI (Import) setting value on the Default Rules page
	And the user sets the default inspection rate for HMI (Import) to 0 if it is not already 0
	And the user clicks the Confirm and send button on the Default Rules page
	Then the Confirmation of default rate change page should be displayed with the following HMI (Import) rate details
		| Field | Value |
		| To    | 0%    |
	When the user clicks the Confirm and send button on the confirmation of default rate change page
	Then the Rule change complete page should be displayed
	When the user clicks the 'CHED-PP' link from the Risk Engine header menu
	Then the CHED-PP imports and exports page should be displayed
	When the user clicks the Global inspection rules link under the HMI imports and exports rules header
	Then the Default rules page should be displayed
	When the user sets the default inspection rate for HMI (Import) to 50 on the Default Rules page
	And the user clicks the Confirm and send button on the Default Rules page
	Then the Confirmation of default rate change page should be displayed with the following HMI (Import) rate details
		| Field | Value |
		| From  | 0%    |
		| To    | 50%   |
	When the user clicks the Confirm and send button on the confirmation of default rate change page
	Then the Rule change complete page should be displayed
	# Submit 4 matching CHED-PP notifications in IPAFFS (Indonesia / 08105000)
	# --- APP-A ---
	When I navigate to the IPAFF application
	Then I should see type of Gateway login page
	And I have selected "Sign in with Government Gateway" as login type
	When I click Continue button from How do you want to sign in page
	Then I should redirected to the IPAFF Sign in using Government Gateway page
	When I have provided the IPAFF Trader credentials and signin
	Then the user should be logged into Notification page
	When the user clicks Create a new notification
	Then the About the consignment/What are you importing? page should be displayed with radio buttons
	When the user chooses 'Plants, plant products and other objects' option
	And the user clicks Save and continue
	Then the Origin of the plants plant product or other objects page should be displayed
	When the user chooses "Indonesia" from the dropdown for Country of origin
	And the user clicks Save and continue
	Then the Origin of the import page should be displayed, showing "Indonesia" as the Country of origin and Country from where consigned
	When the user clicks Save and continue
	Then Description of the goods How do you want to add your commodity details page should be displayed
	When the user selects 'Manual entry' option to add commodity details
	And the user clicks Save and continue
	Then the Description of the goods/Commodity page should be displayed
	When the user clicks Commodity code search tab
	And the user searches for the commodity code '08105000'
	Then the CHED PP commodity details should be populated '08105000' 'Kiwifruit'
	When the user selects EPPO code 'ATIDE' checkbox
	And the user clicks Save and continue
	Then the Description of the goods Variety and class of commodity should be displayed
	When the user select 'Class I' class of EPPO code 'ATIDE'
	And the user selects 'Hayward (Green flesh)' variety of EPPO code 'ATIDE'
	And the user clicks Save and continue
	Then the selected commodity 'Kiwifruit' should be displayed with Commodity code '08105000' and Genus 'Actinidia deliciosa' and EPPO code 'ATIDE' and Class 'Class I' and Variety 'Hayward (Green flesh)'
	When the user clicks Save and continue
	Then What is the main reason for importing the consignment? page should be displayed
	When The user selects 'Internal market' radio option
	And the user clicks Save and continue
	Then the Notification Hub page should be displayed
	When the user clicks the Commodity hyperlink
	Then the Description of the goods/Commodity page should be displayed
	When the user selects the check box for the commodity code '08105000'
	And the user populates Number of packages as '10' for CHED PP commodity
	And the user selects type of package as 'Box' for CHED PP commodity
	And the user populates Quantity as '10' for CHED PP commodity
	And the user selects Quantity type as 'Kilograms' for CHED PP commodity
	And the user populates Net weight as '100' for CHED PP commodity
	And the user clicks Apply Button
	And the user clicks Save and continue
	Then the Additional details page should be displayed
	When the user enters the total gross weight '110'
	And the user clicks Save and continue
	Then Transport to the Border Control Post (BCP) page should be dislayed
	When the user populates the transport to the BCP details 'Heathrow Airport - GBLHR4PP' 'Eurobip' 'Road vehicle' 'YY10 KTP' 'No' 'Doc23456'
	And the user clicks Save and continue
	Then the Goods movement services page should be displayed
	When the user selects "No" for Are you using the Common Transit Convention (CTC)?
	And the user selects 'No' for Will the transport use the Goods Vehicle Movement Service (GVMS)?
	And the user clicks Save and continue
	Then the Contact details page should be displayed, pre-populated with the user's details
	When the user clicks Save and continue
	Then the Nominated contacts page should be displayed
	When the user clicks Save and continue
	Then the Accompanying documents page should be displayed
	When the user selects Document type 'Phytosanitary certificate'
	And the user enters Document reference 'PHYTOCERT123'
	And the user enters date of issue from last week
	And the user clicks on Add attachment link
	And the user uploads the document 'IPAFFS Test Document' in the format '.docx'
	Then the document 'IPAFFS Test Document' '.docx' is uploaded successfully
	When the user clicks Save and continue
	Then Importer, Packer, Delivery address and Consignor page should be displayed
	When the user verifies Importer details 'IPAFFS IDM Test' is pre-filled
	And the user clicks Add a delivery address link
	Then Search for an existing delivery address page should be displayed
	When the user selects one of the displayed delivery address "DEFRA"
	Then the chosen delivery address "DEFRA" should be displayed on the Traders page
	When the user clicks Add a consignor or exporter
	Then the Search for an existing consignor or exporter page should be displayed
	When the user selects a consignor or exporter "DEFRA"
	Then the chosen consignor or exporter should be displayed
	When the user clicks Save and continue
	Then the Review your notification page should be displayed
	When the user clicks Save and continue
	Then the Declaration page should be displayed
	When the user ticks the checkbox to declare that the information is true and correct
	And the user clicks Submit notification
	Then the Confirmation page should be displayed with the initial risk assessment
	And the user records the CHED Reference for 'APP_A'
	# --- APP-B ---
	When I navigate to the IPAFF application
	Then the Your import notifications page is displayed
	When the user clicks Create a new notification
	Then the About the consignment/What are you importing? page should be displayed with radio buttons
	When the user chooses 'Plants, plant products and other objects' option
	And the user clicks Save and continue
	Then the Origin of the plants plant product or other objects page should be displayed
	When the user chooses "Indonesia" from the dropdown for Country of origin
	And the user clicks Save and continue
	Then the Origin of the import page should be displayed, showing "Indonesia" as the Country of origin and Country from where consigned
	When the user clicks Save and continue
	Then Description of the goods How do you want to add your commodity details page should be displayed
	When the user selects 'Manual entry' option to add commodity details
	And the user clicks Save and continue
	Then the Description of the goods/Commodity page should be displayed
	When the user clicks Commodity code search tab
	And the user searches for the commodity code '08105000'
	Then the CHED PP commodity details should be populated '08105000' 'Kiwifruit'
	When the user selects EPPO code 'ATIDE' checkbox
	And the user clicks Save and continue
	Then the Description of the goods Variety and class of commodity should be displayed
	When the user select 'Class I' class of EPPO code 'ATIDE'
	And the user selects 'Hayward (Green flesh)' variety of EPPO code 'ATIDE'
	And the user clicks Save and continue
	Then the selected commodity 'Kiwifruit' should be displayed with Commodity code '08105000' and Genus 'Actinidia deliciosa' and EPPO code 'ATIDE' and Class 'Class I' and Variety 'Hayward (Green flesh)'
	When the user clicks Save and continue
	Then What is the main reason for importing the consignment? page should be displayed
	When The user selects 'Internal market' radio option
	And the user clicks Save and continue
	Then the Notification Hub page should be displayed
	When the user clicks the Commodity hyperlink
	Then the Description of the goods/Commodity page should be displayed
	When the user selects the check box for the commodity code '08105000'
	And the user populates Number of packages as '10' for CHED PP commodity
	And the user selects type of package as 'Box' for CHED PP commodity
	And the user populates Quantity as '10' for CHED PP commodity
	And the user selects Quantity type as 'Kilograms' for CHED PP commodity
	And the user populates Net weight as '100' for CHED PP commodity
	And the user clicks Apply Button
	And the user clicks Save and continue
	Then the Additional details page should be displayed
	When the user enters the total gross weight '110'
	And the user clicks Save and continue
	Then Transport to the Border Control Post (BCP) page should be dislayed
	When the user populates the transport to the BCP details 'Heathrow Airport - GBLHR4PP' 'Eurobip' 'Road vehicle' 'YY10 KTP' 'No' 'Doc23456'
	And the user clicks Save and continue
	Then the Goods movement services page should be displayed
	When the user selects "No" for Are you using the Common Transit Convention (CTC)?
	And the user selects 'No' for Will the transport use the Goods Vehicle Movement Service (GVMS)?
	And the user clicks Save and continue
	Then the Contact details page should be displayed, pre-populated with the user's details
	When the user clicks Save and continue
	Then the Nominated contacts page should be displayed
	When the user clicks Save and continue
	Then the Accompanying documents page should be displayed
	When the user selects Document type 'Phytosanitary certificate'
	And the user enters Document reference 'PHYTOCERT123'
	And the user enters date of issue from last week
	And the user clicks on Add attachment link
	And the user uploads the document 'IPAFFS Test Document' in the format '.docx'
	Then the document 'IPAFFS Test Document' '.docx' is uploaded successfully
	When the user clicks Save and continue
	Then Importer, Packer, Delivery address and Consignor page should be displayed
	When the user verifies Importer details 'IPAFFS IDM Test' is pre-filled
	And the user clicks Add a delivery address link
	Then Search for an existing delivery address page should be displayed
	When the user selects one of the displayed delivery address "DEFRA"
	Then the chosen delivery address "DEFRA" should be displayed on the Traders page
	When the user clicks Add a consignor or exporter
	Then the Search for an existing consignor or exporter page should be displayed
	When the user selects a consignor or exporter "DEFRA"
	Then the chosen consignor or exporter should be displayed
	When the user clicks Save and continue
	Then the Review your notification page should be displayed
	When the user clicks Save and continue
	Then the Declaration page should be displayed
	When the user ticks the checkbox to declare that the information is true and correct
	And the user clicks Submit notification
	Then the Confirmation page should be displayed with the initial risk assessment
	And the user records the CHED Reference for 'APP_B'
	# --- APP-C ---
	When I navigate to the IPAFF application
	Then the Your import notifications page is displayed
	When the user clicks Create a new notification
	Then the About the consignment/What are you importing? page should be displayed with radio buttons
	When the user chooses 'Plants, plant products and other objects' option
	And the user clicks Save and continue
	Then the Origin of the plants plant product or other objects page should be displayed
	When the user chooses "Indonesia" from the dropdown for Country of origin
	And the user clicks Save and continue
	Then the Origin of the import page should be displayed, showing "Indonesia" as the Country of origin and Country from where consigned
	When the user clicks Save and continue
	Then Description of the goods How do you want to add your commodity details page should be displayed
	When the user selects 'Manual entry' option to add commodity details
	And the user clicks Save and continue
	Then the Description of the goods/Commodity page should be displayed
	When the user clicks Commodity code search tab
	And the user searches for the commodity code '08105000'
	Then the CHED PP commodity details should be populated '08105000' 'Kiwifruit'
	When the user selects EPPO code 'ATIDE' checkbox
	And the user clicks Save and continue
	Then the Description of the goods Variety and class of commodity should be displayed
	When the user select 'Class I' class of EPPO code 'ATIDE'
	And the user selects 'Hayward (Green flesh)' variety of EPPO code 'ATIDE'
	And the user clicks Save and continue
	Then the selected commodity 'Kiwifruit' should be displayed with Commodity code '08105000' and Genus 'Actinidia deliciosa' and EPPO code 'ATIDE' and Class 'Class I' and Variety 'Hayward (Green flesh)'
	When the user clicks Save and continue
	Then What is the main reason for importing the consignment? page should be displayed
	When The user selects 'Internal market' radio option
	And the user clicks Save and continue
	Then the Notification Hub page should be displayed
	When the user clicks the Commodity hyperlink
	Then the Description of the goods/Commodity page should be displayed
	When the user selects the check box for the commodity code '08105000'
	And the user populates Number of packages as '10' for CHED PP commodity
	And the user selects type of package as 'Box' for CHED PP commodity
	And the user populates Quantity as '10' for CHED PP commodity
	And the user selects Quantity type as 'Kilograms' for CHED PP commodity
	And the user populates Net weight as '100' for CHED PP commodity
	And the user clicks Apply Button
	And the user clicks Save and continue
	Then the Additional details page should be displayed
	When the user enters the total gross weight '110'
	And the user clicks Save and continue
	Then Transport to the Border Control Post (BCP) page should be dislayed
	When the user populates the transport to the BCP details 'Heathrow Airport - GBLHR4PP' 'Eurobip' 'Road vehicle' 'YY10 KTP' 'No' 'Doc23456'
	And the user clicks Save and continue
	Then the Goods movement services page should be displayed
	When the user selects "No" for Are you using the Common Transit Convention (CTC)?
	And the user selects 'No' for Will the transport use the Goods Vehicle Movement Service (GVMS)?
	And the user clicks Save and continue
	Then the Contact details page should be displayed, pre-populated with the user's details
	When the user clicks Save and continue
	Then the Nominated contacts page should be displayed
	When the user clicks Save and continue
	Then the Accompanying documents page should be displayed
	When the user selects Document type 'Phytosanitary certificate'
	And the user enters Document reference 'PHYTOCERT123'
	And the user enters date of issue from last week
	And the user clicks on Add attachment link
	And the user uploads the document 'IPAFFS Test Document' in the format '.docx'
	Then the document 'IPAFFS Test Document' '.docx' is uploaded successfully
	When the user clicks Save and continue
	Then Importer, Packer, Delivery address and Consignor page should be displayed
	When the user verifies Importer details 'IPAFFS IDM Test' is pre-filled
	And the user clicks Add a delivery address link
	Then Search for an existing delivery address page should be displayed
	When the user selects one of the displayed delivery address "DEFRA"
	Then the chosen delivery address "DEFRA" should be displayed on the Traders page
	When the user clicks Add a consignor or exporter
	Then the Search for an existing consignor or exporter page should be displayed
	When the user selects a consignor or exporter "DEFRA"
	Then the chosen consignor or exporter should be displayed
	When the user clicks Save and continue
	Then the Review your notification page should be displayed
	When the user clicks Save and continue
	Then the Declaration page should be displayed
	When the user ticks the checkbox to declare that the information is true and correct
	And the user clicks Submit notification
	Then the Confirmation page should be displayed with the initial risk assessment
	And the user records the CHED Reference for 'APP_C'
	# --- APP-D ---
	When I navigate to the IPAFF application
	Then the Your import notifications page is displayed
	When the user clicks Create a new notification
	Then the About the consignment/What are you importing? page should be displayed with radio buttons
	When the user chooses 'Plants, plant products and other objects' option
	And the user clicks Save and continue
	Then the Origin of the plants plant product or other objects page should be displayed
	When the user chooses "Indonesia" from the dropdown for Country of origin
	And the user clicks Save and continue
	Then the Origin of the import page should be displayed, showing "Indonesia" as the Country of origin and Country from where consigned
	When the user clicks Save and continue
	Then Description of the goods How do you want to add your commodity details page should be displayed
	When the user selects 'Manual entry' option to add commodity details
	And the user clicks Save and continue
	Then the Description of the goods/Commodity page should be displayed
	When the user clicks Commodity code search tab
	And the user searches for the commodity code '08105000'
	Then the CHED PP commodity details should be populated '08105000' 'Kiwifruit'
	When the user selects EPPO code 'ATIDE' checkbox
	And the user clicks Save and continue
	Then the Description of the goods Variety and class of commodity should be displayed
	When the user select 'Class I' class of EPPO code 'ATIDE'
	And the user selects 'Hayward (Green flesh)' variety of EPPO code 'ATIDE'
	And the user clicks Save and continue
	Then the selected commodity 'Kiwifruit' should be displayed with Commodity code '08105000' and Genus 'Actinidia deliciosa' and EPPO code 'ATIDE' and Class 'Class I' and Variety 'Hayward (Green flesh)'
	When the user clicks Save and continue
	Then What is the main reason for importing the consignment? page should be displayed
	When The user selects 'Internal market' radio option
	And the user clicks Save and continue
	Then the Notification Hub page should be displayed
	When the user clicks the Commodity hyperlink
	Then the Description of the goods/Commodity page should be displayed
	When the user selects the check box for the commodity code '08105000'
	And the user populates Number of packages as '10' for CHED PP commodity
	And the user selects type of package as 'Box' for CHED PP commodity
	And the user populates Quantity as '10' for CHED PP commodity
	And the user selects Quantity type as 'Kilograms' for CHED PP commodity
	And the user populates Net weight as '100' for CHED PP commodity
	And the user clicks Apply Button
	And the user clicks Save and continue
	Then the Additional details page should be displayed
	When the user enters the total gross weight '110'
	And the user clicks Save and continue
	Then Transport to the Border Control Post (BCP) page should be dislayed
	When the user populates the transport to the BCP details 'Heathrow Airport - GBLHR4PP' 'Eurobip' 'Road vehicle' 'YY10 KTP' 'No' 'Doc23456'
	And the user clicks Save and continue
	Then the Goods movement services page should be displayed
	When the user selects "No" for Are you using the Common Transit Convention (CTC)?
	And the user selects 'No' for Will the transport use the Goods Vehicle Movement Service (GVMS)?
	And the user clicks Save and continue
	Then the Contact details page should be displayed, pre-populated with the user's details
	When the user clicks Save and continue
	Then the Nominated contacts page should be displayed
	When the user clicks Save and continue
	Then the Accompanying documents page should be displayed
	When the user selects Document type 'Phytosanitary certificate'
	And the user enters Document reference 'PHYTOCERT123'
	And the user enters date of issue from last week
	And the user clicks on Add attachment link
	And the user uploads the document 'IPAFFS Test Document' in the format '.docx'
	Then the document 'IPAFFS Test Document' '.docx' is uploaded successfully
	When the user clicks Save and continue
	Then Importer, Packer, Delivery address and Consignor page should be displayed
	When the user verifies Importer details 'IPAFFS IDM Test' is pre-filled
	And the user clicks Add a delivery address link
	Then Search for an existing delivery address page should be displayed
	When the user selects one of the displayed delivery address "DEFRA"
	Then the chosen delivery address "DEFRA" should be displayed on the Traders page
	When the user clicks Add a consignor or exporter
	Then the Search for an existing consignor or exporter page should be displayed
	When the user selects a consignor or exporter "DEFRA"
	Then the chosen consignor or exporter should be displayed
	When the user clicks Save and continue
	Then the Review your notification page should be displayed
	When the user clicks Save and continue
	Then the Declaration page should be displayed
	When the user ticks the checkbox to declare that the information is true and correct
	And the user clicks Submit notification
	Then the Confirmation page should be displayed with the initial risk assessment
	And the user records the CHED Reference for 'APP_D'
	# Validate via Risk Decision Report - APP-A (Total=1, Triggered=1, IsTriggered=true)
	When I navigate to the Risk Engine application
	Then the Risk Engine Home page should be displayed
	When the user clicks the 'Reports' link from the Risk Engine header menu
	Then the Risk Engine Reports page should be displayed
	When the user clicks the CHED-PP reports link
	Then the CHED-PP reports page should be displayed
	When the user clicks the Risk decision report link
	Then the Risk decision report page should be displayed
	When the user enters the recorded CHED Reference for 'APP_A' in the Risk decision search box and clicks Search
	Then the Risk decision report returns one matching record
	When the user clicks the Expand button for the CHED Reference of 'APP_A'
	And the user clicks the Requests details link
	Then the Requests section is expanded with details from IPAFFS
	When the user clicks the Decision details link
	Then the Decision section contains a DecisionRule with the following values
		| Field          | Value         |
		| RuleType       | DefaultRule   |
		| RegulatorType  | HMIImport     |
		| Rate           | 50            |
		| Total          | 1             |
		| Triggered      | 1             |
		| IsTriggered    | true          |
	And 'APP_A' is complete
	# Validate via Risk Decision Report - APP-B (Total=2, Triggered=1, IsTriggered=false)
	When the user enters the recorded CHED Reference for 'APP_B' in the Risk decision search box and clicks Search
	Then the Risk decision report returns one matching record
	When the user clicks the Expand button for the CHED Reference of 'APP_B'
	And the user clicks the Requests details link
	Then the Requests section is expanded with details from IPAFFS
	When the user clicks the Decision details link
	Then the Decision section contains a DecisionRule with the following values
		| Field          | Value         |
		| RuleType       | DefaultRule   |
		| RegulatorType  | HMIImport     |
		| Rate           | 50            |
		| Total          | 2             |
		| Triggered      | 1             |
		| IsTriggered    | false         |
	And 'APP_B' is complete
	# Validate via Risk Decision Report - APP-C (Total=3, Triggered=1, IsTriggered=false)
	When the user enters the recorded CHED Reference for 'APP_C' in the Risk decision search box and clicks Search
	Then the Risk decision report returns one matching record
	When the user clicks the Expand button for the CHED Reference of 'APP_C'
	And the user clicks the Requests details link
	Then the Requests section is expanded with details from IPAFFS
	When the user clicks the Decision details link
	Then the Decision section contains a DecisionRule with the following values
		| Field          | Value         |
		| RuleType       | DefaultRule   |
		| RegulatorType  | HMIImport     |
		| Rate           | 50            |
		| Total          | 3             |
		| Triggered      | 1             |
		| IsTriggered    | false         |
	And 'APP_C' is complete
	# Validate via Risk Decision Report - APP-D (Total=4, Triggered=2, IsTriggered=true)
	When the user enters the recorded CHED Reference for 'APP_D' in the Risk decision search box and clicks Search
	Then the Risk decision report returns one matching record
	When the user clicks the Expand button for the CHED Reference of 'APP_D'
	And the user clicks the Requests details link
	Then the Requests section is expanded with details from IPAFFS
	When the user clicks the Decision details link
	Then the Decision section contains a DecisionRule with the following values
		| Field          | Value         |
		| RuleType       | DefaultRule   |
		| RegulatorType  | HMIImport     |
		| Rate           | 50            |
		| Total          | 4             |
		| Triggered      | 2             |
		| IsTriggered    | true          |
	And 'APP_D' is complete
	# Reset the HMI (Import) rate on the Default rules page
	When the user clicks the 'CHED-PP' link from the Risk Engine header menu
	Then the CHED-PP imports and exports page should be displayed
	When the user clicks the Global inspection rules link under the HMI imports and exports rules header
	Then the Default rules page should be displayed
	When the user sets the default inspection rate for HMI (Import) to 0 if it is not already 0
	And the user clicks the Confirm and send button on the Default Rules page
	Then the Confirmation of default rate change page should be displayed with the following HMI (Import) rate details
		| Field | Value |
		| From  | 50%   |
		| To    | 0%    |
	When the user clicks the Confirm and send button on the confirmation of default rate change page
	Then the Rule change complete page should be displayed
	When the user clicks the 'CHED-PP' link from the Risk Engine header menu
	Then the CHED-PP imports and exports page should be displayed
	When the user clicks the Global inspection rules link under the HMI imports and exports rules header
	Then the Default rules page should be displayed
	When the user resets the default inspection rate for HMI (Import) to the value noted at the start
	And the user clicks the Confirm and send button on the Default Rules page
	Then the Confirmation of default rate change page should be displayed with the following HMI (Import) rate details
		| Field | Value |
		| From  | 0%    |
	And the HMI (Import) rate should be changing to the value noted at the start
	When the user clicks the Confirm and send button on the confirmation of default rate change page
	Then the Rule change complete page should be displayed

@SPS-9513
Scenario: New Global inspection rules for GMS Export CHED PP - SPS-9513
	# Update the default inspection rate for GMS (Export)
	Given that I navigate to the Risk Engine application
	When I have provided the Risk Engine admin credentials and signed in
	Then the Risk Engine Home page should be displayed
	When the user clicks the 'CHED-PP' link from the Risk Engine header menu
	Then the CHED-PP imports and exports page should be displayed
	When the user clicks the Global inspection rules link under the HMI imports and exports rules header
	Then the Default rules page should be displayed
	When the user makes a note of the GMS (Export) setting value on the Default Rules page
	And the user sets the default inspection rate for GMS (Export) to 0 if it is not already 0
	And the user clicks the Confirm and send button on the Default Rules page
	Then the Confirmation of default rate change page should be displayed with the following GMS (Export) rate details
		| Field | Value |
		| To    | 0%    |
	When the user clicks the Confirm and send button on the confirmation of default rate change page
	Then the Rule change complete page should be displayed
	When the user clicks the 'CHED-PP' link from the Risk Engine header menu
	Then the CHED-PP imports and exports page should be displayed
	When the user clicks the Global inspection rules link under the HMI imports and exports rules header
	Then the Default rules page should be displayed
	When the user sets the default inspection rate for GMS (Export) to 50 on the Default Rules page
	And the user clicks the Confirm and send button on the Default Rules page
	Then the Confirmation of default rate change page should be displayed with the following GMS (Export) rate details
		| Field | Value |
		| From  | 0%    |
		| To    | 50%   |
	When the user clicks the Confirm and send button on the confirmation of default rate change page
	Then the Rule change complete page should be displayed
	# Submit 4 matching exporter portal applications
	# Exporting: Plants and fresh produce
	# Journey: Apply for a certificate of conformity
	# Commodity: GMS
	# Common Name: Avocado
	# Botanical Name: PEBAM
	# --- APP-A ---
	Given that I navigate to the Exporter Portal
	Then I should see type of Gateway login page
	And I have selected 'Sign in with Government Gateway' as login type
	When I click Continue button from How do you want to sign in page
	Then I should be redirected to the Exporter Portal Sign in using Government Gateway page
	When I have provided the Exporter Trader credentials and signin
	Then the Exporter Portal homepage should be displayed
	And the Your applications page is displayed
	When the user clicks the Start a new application button
	Then the What are you exporting? page is displayed
	When the user selects 'Plants and fresh produce' and clicks the Continue button on the What are you exporting? page
	Then the What do you need to do? page is displayed
	When the user selects 'Apply for a certificate of conformity' and clicks the Continue button on the What do you need to do? page
	Then the Destination country page is displayed
	When the user searches for destination country 'France' and clicks the Continue button
	Then the Create a reference page is displayed
	When the user enters a reference number and clicks the Save and continue button
	Then the Your application page is displayed
	When the user clicks the What's in your consignment? link
	Then the How do you want to add commodities to your consignment? page is displayed
	When the user selects 'Manually, by adding one at a time' and clicks the Continue button on the How do you want to add commodities to your consignment? page
	Then the What are you exporting? page is displayed
	When the user selects commodity 'General marketing standards (GMS) commodity' and clicks the Continue button
	Then the Add 'commodities' to your consignment page is displayed
	When the user describes the commodity with common name 'Avocado', botanical name 'PEBAM', country of origin 'Spain', net weight per package '1', number of packages '10', type of packaging 'Box', reusable packaging 'Yes'
	And the user clicks the Save and continue button on the Add 'commodities' to your consignment page
	Then the Your commodities page is displayed with the commodity line just entered
	When the user selects 'No, I have finished adding commodities' and clicks the Save and continue button on the Your commodities page
	Then the Your application page is displayed
	When the user clicks the What are the inspection details? link
	Then the What are the inspection details? page is displayed
	When the user selects an inspection address and continues
	Then the Do you want to select this inspection address? page is displayed
	When the user selects 'Yes, select this inspection address' and clicks the Continue button on the Do you want to select this inspection address? page
	Then the Who is the contact for this application? page is displayed
	When the user enters valid contact details and clicks the Save and continue button
	Then the When and where will the consignment be ready? page is displayed
	When the user enters a valid ready date, time and place and clicks the Save and continue button
	Then the Your application page is displayed
	When the user clicks the How will this consignment be transported? link
	Then the How will this consignment be transported? page is displayed
	When the user selects a transport method and clicks the Save and continue button
	Then the Your application page is displayed
	When the user clicks the What are the packer details? link
	Then the What are the packing details as they appear on the packaging? page is displayed
	When the user selects the middle packer details option and clicks the Save and continue button
	Then the Your application page is displayed
	When the user clicks the Check your answers and submit your application link
	Then the Review your answers page is displayed
	When the user clicks the Continue button on the Review your answers page
	Then the When do you need the certificate? page is displayed
	When the user enters a valid date and time at least 24 hours in the future and clicks the Continue button
	Then the Exporter declaration page is displayed
	When the user ticks the exporter declaration checkbox
	And the user clicks the Submit application button
	Then the You have successfully submitted your application for a certificate of conformity page is displayed
	And the user records the APHA reference number for 'APP_A'
	# --- APP-B ---
	When I navigate to the Exporter Portal
	Then the Exporter Portal homepage should be displayed
	And the Your applications page is displayed
	When the user clicks the Start a new application button
	Then the What are you exporting? page is displayed
	When the user selects 'Plants and fresh produce' and clicks the Continue button on the What are you exporting? page
	Then the What do you need to do? page is displayed
	When the user selects 'Apply for a certificate of conformity' and clicks the Continue button on the What do you need to do? page
	Then the Destination country page is displayed
	When the user searches for destination country 'France' and clicks the Continue button
	Then the Create a reference page is displayed
	When the user enters a reference number and clicks the Save and continue button
	Then the Your application page is displayed
	When the user clicks the What's in your consignment? link
	Then the How do you want to add commodities to your consignment? page is displayed
	When the user selects 'Manually, by adding one at a time' and clicks the Continue button on the How do you want to add commodities to your consignment? page
	Then the What are you exporting? page is displayed
	When the user selects commodity 'General marketing standards (GMS) commodity' and clicks the Continue button
	Then the Add 'commodities' to your consignment page is displayed
	When the user describes the commodity with common name 'Avocado', botanical name 'PEBAM', country of origin 'Spain', net weight per package '1', number of packages '10', type of packaging 'Box', reusable packaging 'Yes'
	And the user clicks the Save and continue button on the Add 'commodities' to your consignment page
	Then the Your commodities page is displayed with the commodity line just entered
	When the user selects 'No, I have finished adding commodities' and clicks the Save and continue button on the Your commodities page
	Then the Your application page is displayed
	When the user clicks the What are the inspection details? link
	Then the What are the inspection details? page is displayed
	When the user selects an inspection address and continues
	Then the Do you want to select this inspection address? page is displayed
	When the user selects 'Yes, select this inspection address' and clicks the Continue button on the Do you want to select this inspection address? page
	Then the Who is the contact for this application? page is displayed
	When the user enters valid contact details and clicks the Save and continue button
	Then the When and where will the consignment be ready? page is displayed
	When the user enters a valid ready date, time and place and clicks the Save and continue button
	Then the Your application page is displayed
	When the user clicks the How will this consignment be transported? link
	Then the How will this consignment be transported? page is displayed
	When the user selects a transport method and clicks the Save and continue button
	Then the Your application page is displayed
	When the user clicks the What are the packer details? link
	Then the What are the packing details as they appear on the packaging? page is displayed
	When the user selects the middle packer details option and clicks the Save and continue button
	Then the Your application page is displayed
	When the user clicks the Check your answers and submit your application link
	Then the Review your answers page is displayed
	When the user clicks the Continue button on the Review your answers page
	Then the When do you need the certificate? page is displayed
	When the user enters a valid date and time at least 24 hours in the future and clicks the Continue button
	Then the Exporter declaration page is displayed
	When the user ticks the exporter declaration checkbox
	And the user clicks the Submit application button
	Then the You have successfully submitted your application for a certificate of conformity page is displayed
	And the user records the APHA reference number for 'APP_B'
	# --- APP-C ---
	When I navigate to the Exporter Portal
	Then the Exporter Portal homepage should be displayed
	And the Your applications page is displayed
	When the user clicks the Start a new application button
	Then the What are you exporting? page is displayed
	When the user selects 'Plants and fresh produce' and clicks the Continue button on the What are you exporting? page
	Then the What do you need to do? page is displayed
	When the user selects 'Apply for a certificate of conformity' and clicks the Continue button on the What do you need to do? page
	Then the Destination country page is displayed
	When the user searches for destination country 'France' and clicks the Continue button
	Then the Create a reference page is displayed
	When the user enters a reference number and clicks the Save and continue button
	Then the Your application page is displayed
	When the user clicks the What's in your consignment? link
	Then the How do you want to add commodities to your consignment? page is displayed
	When the user selects 'Manually, by adding one at a time' and clicks the Continue button on the How do you want to add commodities to your consignment? page
	Then the What are you exporting? page is displayed
	When the user selects commodity 'General marketing standards (GMS) commodity' and clicks the Continue button
	Then the Add 'commodities' to your consignment page is displayed
	When the user describes the commodity with common name 'Avocado', botanical name 'PEBAM', country of origin 'Spain', net weight per package '1', number of packages '10', type of packaging 'Box', reusable packaging 'Yes'
	And the user clicks the Save and continue button on the Add 'commodities' to your consignment page
	Then the Your commodities page is displayed with the commodity line just entered
	When the user selects 'No, I have finished adding commodities' and clicks the Save and continue button on the Your commodities page
	Then the Your application page is displayed
	When the user clicks the What are the inspection details? link
	Then the What are the inspection details? page is displayed
	When the user selects an inspection address and continues
	Then the Do you want to select this inspection address? page is displayed
	When the user selects 'Yes, select this inspection address' and clicks the Continue button on the Do you want to select this inspection address? page
	Then the Who is the contact for this application? page is displayed
	When the user enters valid contact details and clicks the Save and continue button
	Then the When and where will the consignment be ready? page is displayed
	When the user enters a valid ready date, time and place and clicks the Save and continue button
	Then the Your application page is displayed
	When the user clicks the How will this consignment be transported? link
	Then the How will this consignment be transported? page is displayed
	When the user selects a transport method and clicks the Save and continue button
	Then the Your application page is displayed
	When the user clicks the What are the packer details? link
	Then the What are the packing details as they appear on the packaging? page is displayed
	When the user selects the middle packer details option and clicks the Save and continue button
	Then the Your application page is displayed
	When the user clicks the Check your answers and submit your application link
	Then the Review your answers page is displayed
	When the user clicks the Continue button on the Review your answers page
	Then the When do you need the certificate? page is displayed
	When the user enters a valid date and time at least 24 hours in the future and clicks the Continue button
	Then the Exporter declaration page is displayed
	When the user ticks the exporter declaration checkbox
	And the user clicks the Submit application button
	Then the You have successfully submitted your application for a certificate of conformity page is displayed
	And the user records the APHA reference number for 'APP_C'
	# --- APP-D ---
	When I navigate to the Exporter Portal
	Then the Exporter Portal homepage should be displayed
	And the Your applications page is displayed
	When the user clicks the Start a new application button
	Then the What are you exporting? page is displayed
	When the user selects 'Plants and fresh produce' and clicks the Continue button on the What are you exporting? page
	Then the What do you need to do? page is displayed
	When the user selects 'Apply for a certificate of conformity' and clicks the Continue button on the What do you need to do? page
	Then the Destination country page is displayed
	When the user searches for destination country 'France' and clicks the Continue button
	Then the Create a reference page is displayed
	When the user enters a reference number and clicks the Save and continue button
	Then the Your application page is displayed
	When the user clicks the What's in your consignment? link
	Then the How do you want to add commodities to your consignment? page is displayed
	When the user selects 'Manually, by adding one at a time' and clicks the Continue button on the How do you want to add commodities to your consignment? page
	Then the What are you exporting? page is displayed
	When the user selects commodity 'General marketing standards (GMS) commodity' and clicks the Continue button
	Then the Add 'commodities' to your consignment page is displayed
	When the user describes the commodity with common name 'Avocado', botanical name 'PEBAM', country of origin 'Spain', net weight per package '1', number of packages '10', type of packaging 'Box', reusable packaging 'Yes'
	And the user clicks the Save and continue button on the Add 'commodities' to your consignment page
	Then the Your commodities page is displayed with the commodity line just entered
	When the user selects 'No, I have finished adding commodities' and clicks the Save and continue button on the Your commodities page
	Then the Your application page is displayed
	When the user clicks the What are the inspection details? link
	Then the What are the inspection details? page is displayed
	When the user selects an inspection address and continues
	Then the Do you want to select this inspection address? page is displayed
	When the user selects 'Yes, select this inspection address' and clicks the Continue button on the Do you want to select this inspection address? page
	Then the Who is the contact for this application? page is displayed
	When the user enters valid contact details and clicks the Save and continue button
	Then the When and where will the consignment be ready? page is displayed
	When the user enters a valid ready date, time and place and clicks the Save and continue button
	Then the Your application page is displayed
	When the user clicks the How will this consignment be transported? link
	Then the How will this consignment be transported? page is displayed
	When the user selects a transport method and clicks the Save and continue button
	Then the Your application page is displayed
	When the user clicks the What are the packer details? link
	Then the What are the packing details as they appear on the packaging? page is displayed
	When the user selects the middle packer details option and clicks the Save and continue button
	Then the Your application page is displayed
	When the user clicks the Check your answers and submit your application link
	Then the Review your answers page is displayed
	When the user clicks the Continue button on the Review your answers page
	Then the When do you need the certificate? page is displayed
	When the user enters a valid date and time at least 24 hours in the future and clicks the Continue button
	Then the Exporter declaration page is displayed
	When the user ticks the exporter declaration checkbox
	And the user clicks the Submit application button
	Then the You have successfully submitted your application for a certificate of conformity page is displayed
	And the user records the APHA reference number for 'APP_D'
	# Validate via Risk Decision Report - APP-A (Total=1, Triggered=1, IsTriggered=true)
	When I navigate to the Risk Engine application
	Then the Risk Engine Home page should be displayed
	When the user clicks the 'Reports' link from the Risk Engine header menu
	Then the Risk Engine Reports page should be displayed
	When the user clicks the CHED-PP reports link
	Then the CHED-PP reports page should be displayed
	When the user clicks the Risk decision report link
	Then the Risk decision report page should be displayed
	When the user enters the recorded APHA Reference for 'APP_A' in the Risk decision search box and clicks Search
	Then the Risk decision report returns one matching record
	When the user clicks the Expand button for the APHA Reference of 'APP_A'
	And the user clicks the Requests details link
	Then the Requests section is expanded with details from IPAFFS
	When the user clicks the Decision details link
	Then the Decision section contains a DecisionRule with the following values
		| Field         | Value          |
		| RuleType      | GMSDefaultRule |
		| RegulatorType | GMSExport      |
		| Rate          | 50             |
		| Total         | 1              |
		| Triggered     | 1              |
		| IsTriggered   | true           |
	And 'APP_A' is complete
	# Validate via Risk Decision Report - APP-B (Total=2, Triggered=1, IsTriggered=false)
	When the user enters the recorded APHA Reference for 'APP_B' in the Risk decision search box and clicks Search
	Then the Risk decision report returns one matching record
	When the user clicks the Expand button for the APHA Reference of 'APP_B'
	And the user clicks the Requests details link
	Then the Requests section is expanded with details from IPAFFS
	When the user clicks the Decision details link
	Then the Decision section contains a DecisionRule with the following values
		| Field         | Value          |
		| RuleType      | GMSDefaultRule |
		| RegulatorType | GMSExport      |
		| Rate          | 50             |
		| Total         | 2              |
		| Triggered     | 1              |
		| IsTriggered   | false          |
	And 'APP_B' is complete
	# Validate via Risk Decision Report - APP-C (Total=3, Triggered=1, IsTriggered=false)
	When the user enters the recorded APHA Reference for 'APP_C' in the Risk decision search box and clicks Search
	Then the Risk decision report returns one matching record
	When the user clicks the Expand button for the APHA Reference of 'APP_C'
	And the user clicks the Requests details link
	Then the Requests section is expanded with details from IPAFFS
	When the user clicks the Decision details link
	Then the Decision section contains a DecisionRule with the following values
		| Field         | Value          |
		| RuleType      | GMSDefaultRule |
		| RegulatorType | GMSExport      |
		| Rate          | 50             |
		| Total         | 3              |
		| Triggered     | 1              |
		| IsTriggered   | false          |
	And 'APP_C' is complete
	# Validate via Risk Decision Report - APP-D (Total=4, Triggered=2, IsTriggered=true)
	When the user enters the recorded APHA Reference for 'APP_D' in the Risk decision search box and clicks Search
	Then the Risk decision report returns one matching record
	When the user clicks the Expand button for the APHA Reference of 'APP_D'
	And the user clicks the Requests details link
	Then the Requests section is expanded with details from IPAFFS
	When the user clicks the Decision details link
	Then the Decision section contains a DecisionRule with the following values
		| Field         | Value          |
		| RuleType      | GMSDefaultRule |
		| RegulatorType | GMSExport      |
		| Rate          | 50             |
		| Total         | 4              |
		| Triggered     | 2              |
		| IsTriggered   | true           |
	And 'APP_D' is complete
	# Reset the GMS (Export) rate on the Default rules page
	When the user clicks the 'CHED-PP' link from the Risk Engine header menu
	Then the CHED-PP imports and exports page should be displayed
	When the user clicks the Global inspection rules link under the HMI imports and exports rules header
	Then the Default rules page should be displayed
	When the user sets the default inspection rate for GMS (Export) to 0 if it is not already 0
	And the user clicks the Confirm and send button on the Default Rules page
	Then the Confirmation of default rate change page should be displayed with the following GMS (Export) rate details
		| Field | Value |
		| From  | 50%   |
		| To    | 0%    |
	When the user clicks the Confirm and send button on the confirmation of default rate change page
	Then the Rule change complete page should be displayed
	When the user clicks the 'CHED-PP' link from the Risk Engine header menu
	Then the CHED-PP imports and exports page should be displayed
	When the user clicks the Global inspection rules link under the HMI imports and exports rules header
	Then the Default rules page should be displayed
	When the user resets the default inspection rate for GMS (Export) to the value noted at the start
	And the user clicks the Confirm and send button on the Default Rules page
	Then the Confirmation of default rate change page should be displayed with the following GMS (Export) rate details
		| Field | Value |
		| From  | 0%    |
	And the GMS (Export) rate should be changing to the value noted at the start
	When the user clicks the Confirm and send button on the confirmation of default rate change page
	Then the Rule change complete page should be displayed

@SPS-9514
Scenario: New Global inspection rules for SMS Export CHED PP - SPS-9514
	# Update the default inspection rate for SMS (Export)
	Given that I navigate to the Risk Engine application
	When I have provided the Risk Engine admin credentials and signed in
	Then the Risk Engine Home page should be displayed
	When the user clicks the 'CHED-PP' link from the Risk Engine header menu
	Then the CHED-PP imports and exports page should be displayed
	When the user clicks the Global inspection rules link under the HMI imports and exports rules header
	Then the Default rules page should be displayed
	When the user makes a note of the SMS (Export) setting value on the Default Rules page
	And the user sets the default inspection rate for SMS (Export) to 0 if it is not already 0
	And the user clicks the Confirm and send button on the Default Rules page
	Then the Confirmation of default rate change page should be displayed with the following SMS (Export) rate details
		| Field | Value |
		| To    | 0%    |
	When the user clicks the Confirm and send button on the confirmation of default rate change page
	Then the Rule change complete page should be displayed
	When the user clicks the 'CHED-PP' link from the Risk Engine header menu
	Then the CHED-PP imports and exports page should be displayed
	When the user clicks the Global inspection rules link under the HMI imports and exports rules header
	Then the Default rules page should be displayed
	When the user sets the default inspection rate for SMS (Export) to 50 on the Default Rules page
	And the user clicks the Confirm and send button on the Default Rules page
	Then the Confirmation of default rate change page should be displayed with the following SMS (Export) rate details
		| Field | Value |
		| From  | 0%    |
		| To    | 50%   |
	When the user clicks the Confirm and send button on the confirmation of default rate change page
	Then the Rule change complete page should be displayed
	# Submit 4 matching exporter portal applications
	# Exporting: Plants and fresh produce
	# Journey: Apply for a certificate of conformity
	# Commodity: SMS (Apple)
	# Variety: Braeburn
	# --- APP-A ---
	Given that I navigate to the Exporter Portal
	Then I should see type of Gateway login page
	And I have selected 'Sign in with Government Gateway' as login type
	When I click Continue button from How do you want to sign in page
	Then I should be redirected to the Exporter Portal Sign in using Government Gateway page
	When I have provided the Exporter Trader credentials and signin
	Then the Exporter Portal homepage should be displayed
	And the Your applications page is displayed
	When the user clicks the Start a new application button
	Then the What are you exporting? page is displayed
	When the user selects 'Plants and fresh produce' and clicks the Continue button on the What are you exporting? page
	Then the What do you need to do? page is displayed
	When the user selects 'Apply for a certificate of conformity' and clicks the Continue button on the What do you need to do? page
	Then the Destination country page is displayed
	When the user searches for destination country 'France' and clicks the Continue button
	Then the Create a reference page is displayed
	When the user enters a reference number and clicks the Save and continue button
	Then the Your application page is displayed
	When the user clicks the What's in your consignment? link
	Then the How do you want to add commodities to your consignment? page is displayed
	When the user selects 'Manually, by adding one at a time' and clicks the Continue button on the How do you want to add commodities to your consignment? page
	Then the What are you exporting? page is displayed
	When the user selects commodity 'Apple' and clicks the Continue button
	Then the Add 'commodities' to your consignment page is displayed
	When the user enters commodity details with variety 'Variety', specific variety 'Braeburn', quality class 'Class I', country of origin 'United Kingdom', net weight per package '100', number of packages '10', type of packaging 'Box' and reusable packaging 'Yes'
	And the user clicks the Save and continue button on the Add 'commodities' to your consignment page
	Then the Your commodities page is displayed with the commodity line just entered
	When the user selects 'No, I have finished adding commodities' and clicks the Save and continue button on the Your commodities page
	Then the Your application page is displayed
	When the user clicks the What are the inspection details? link
	Then the What are the inspection details? page is displayed
	When the user selects an inspection address and continues
	Then the Do you want to select this inspection address? page is displayed
	When the user selects 'Yes, select this inspection address' and clicks the Continue button on the Do you want to select this inspection address? page
	Then the Who is the contact for this application? page is displayed
	When the user enters valid contact details and clicks the Save and continue button
	Then the When and where will the consignment be ready? page is displayed
	When the user enters a valid ready date, time and place and clicks the Save and continue button
	Then the Your application page is displayed
	When the user clicks the How will this consignment be transported? link
	Then the How will this consignment be transported? page is displayed
	When the user selects a transport method and clicks the Save and continue button
	Then the Your application page is displayed
	When the user clicks the What are the packer details? link
	Then the What are the packing details as they appear on the packaging? page is displayed
	When the user selects the middle packer details option and clicks the Save and continue button
	Then the Your application page is displayed
	When the user clicks the Check your answers and submit your application link
	Then the Review your answers page is displayed
	When the user clicks the Continue button on the Review your answers page
	Then the When do you need the certificate? page is displayed
	When the user enters a valid date and time at least 24 hours in the future and clicks the Continue button
	Then the Exporter declaration page is displayed
	When the user ticks the exporter declaration checkbox
	And the user clicks the Submit application button
	Then the You have successfully submitted your application for a certificate of conformity page is displayed
	And the user records the APHA reference number for 'APP_A'
	# --- APP-B ---
	When I navigate to the Exporter Portal
	Then the Exporter Portal homepage should be displayed
	And the Your applications page is displayed
	When the user clicks the Start a new application button
	Then the What are you exporting? page is displayed
	When the user selects 'Plants and fresh produce' and clicks the Continue button on the What are you exporting? page
	Then the What do you need to do? page is displayed
	When the user selects 'Apply for a certificate of conformity' and clicks the Continue button on the What do you need to do? page
	Then the Destination country page is displayed
	When the user searches for destination country 'France' and clicks the Continue button
	Then the Create a reference page is displayed
	When the user enters a reference number and clicks the Save and continue button
	Then the Your application page is displayed
	When the user clicks the What's in your consignment? link
	Then the How do you want to add commodities to your consignment? page is displayed
	When the user selects 'Manually, by adding one at a time' and clicks the Continue button on the How do you want to add commodities to your consignment? page
	Then the What are you exporting? page is displayed
	When the user selects commodity 'Apple' and clicks the Continue button
	Then the Add 'commodities' to your consignment page is displayed
	When the user enters commodity details with variety 'Variety', specific variety 'Braeburn', quality class 'Class I', country of origin 'United Kingdom', net weight per package '100', number of packages '10', type of packaging 'Box' and reusable packaging 'Yes'
	And the user clicks the Save and continue button on the Add 'commodities' to your consignment page
	Then the Your commodities page is displayed with the commodity line just entered
	When the user selects 'No, I have finished adding commodities' and clicks the Save and continue button on the Your commodities page
	Then the Your application page is displayed
	When the user clicks the What are the inspection details? link
	Then the What are the inspection details? page is displayed
	When the user selects an inspection address and continues
	Then the Do you want to select this inspection address? page is displayed
	When the user selects 'Yes, select this inspection address' and clicks the Continue button on the Do you want to select this inspection address? page
	Then the Who is the contact for this application? page is displayed
	When the user enters valid contact details and clicks the Save and continue button
	Then the When and where will the consignment be ready? page is displayed
	When the user enters a valid ready date, time and place and clicks the Save and continue button
	Then the Your application page is displayed
	When the user clicks the How will this consignment be transported? link
	Then the How will this consignment be transported? page is displayed
	When the user selects a transport method and clicks the Save and continue button
	Then the Your application page is displayed
	When the user clicks the What are the packer details? link
	Then the What are the packing details as they appear on the packaging? page is displayed
	When the user selects the middle packer details option and clicks the Save and continue button
	Then the Your application page is displayed
	When the user clicks the Check your answers and submit your application link
	Then the Review your answers page is displayed
	When the user clicks the Continue button on the Review your answers page
	Then the When do you need the certificate? page is displayed
	When the user enters a valid date and time at least 24 hours in the future and clicks the Continue button
	Then the Exporter declaration page is displayed
	When the user ticks the exporter declaration checkbox
	And the user clicks the Submit application button
	Then the You have successfully submitted your application for a certificate of conformity page is displayed
	And the user records the APHA reference number for 'APP_B'
	# --- APP-C ---
	When I navigate to the Exporter Portal
	Then the Exporter Portal homepage should be displayed
	And the Your applications page is displayed
	When the user clicks the Start a new application button
	Then the What are you exporting? page is displayed
	When the user selects 'Plants and fresh produce' and clicks the Continue button on the What are you exporting? page
	Then the What do you need to do? page is displayed
	When the user selects 'Apply for a certificate of conformity' and clicks the Continue button on the What do you need to do? page
	Then the Destination country page is displayed
	When the user searches for destination country 'France' and clicks the Continue button
	Then the Create a reference page is displayed
	When the user enters a reference number and clicks the Save and continue button
	Then the Your application page is displayed
	When the user clicks the What's in your consignment? link
	Then the How do you want to add commodities to your consignment? page is displayed
	When the user selects 'Manually, by adding one at a time' and clicks the Continue button on the How do you want to add commodities to your consignment? page
	Then the What are you exporting? page is displayed
	When the user selects commodity 'Apple' and clicks the Continue button
	Then the Add 'commodities' to your consignment page is displayed
	When the user enters commodity details with variety 'Variety', specific variety 'Braeburn', quality class 'Class I', country of origin 'United Kingdom', net weight per package '100', number of packages '10', type of packaging 'Box' and reusable packaging 'Yes'
	And the user clicks the Save and continue button on the Add 'commodities' to your consignment page
	Then the Your commodities page is displayed with the commodity line just entered
	When the user selects 'No, I have finished adding commodities' and clicks the Save and continue button on the Your commodities page
	Then the Your application page is displayed
	When the user clicks the What are the inspection details? link
	Then the What are the inspection details? page is displayed
	When the user selects an inspection address and continues
	Then the Do you want to select this inspection address? page is displayed
	When the user selects 'Yes, select this inspection address' and clicks the Continue button on the Do you want to select this inspection address? page
	Then the Who is the contact for this application? page is displayed
	When the user enters valid contact details and clicks the Save and continue button
	Then the When and where will the consignment be ready? page is displayed
	When the user enters a valid ready date, time and place and clicks the Save and continue button
	Then the Your application page is displayed
	When the user clicks the How will this consignment be transported? link
	Then the How will this consignment be transported? page is displayed
	When the user selects a transport method and clicks the Save and continue button
	Then the Your application page is displayed
	When the user clicks the What are the packer details? link
	Then the What are the packing details as they appear on the packaging? page is displayed
	When the user selects the middle packer details option and clicks the Save and continue button
	Then the Your application page is displayed
	When the user clicks the Check your answers and submit your application link
	Then the Review your answers page is displayed
	When the user clicks the Continue button on the Review your answers page
	Then the When do you need the certificate? page is displayed
	When the user enters a valid date and time at least 24 hours in the future and clicks the Continue button
	Then the Exporter declaration page is displayed
	When the user ticks the exporter declaration checkbox
	And the user clicks the Submit application button
	Then the You have successfully submitted your application for a certificate of conformity page is displayed
	And the user records the APHA reference number for 'APP_C'
	# --- APP-D ---
	When I navigate to the Exporter Portal
	Then the Exporter Portal homepage should be displayed
	And the Your applications page is displayed
	When the user clicks the Start a new application button
	Then the What are you exporting? page is displayed
	When the user selects 'Plants and fresh produce' and clicks the Continue button on the What are you exporting? page
	Then the What do you need to do? page is displayed
	When the user selects 'Apply for a certificate of conformity' and clicks the Continue button on the What do you need to do? page
	Then the Destination country page is displayed
	When the user searches for destination country 'France' and clicks the Continue button
	Then the Create a reference page is displayed
	When the user enters a reference number and clicks the Save and continue button
	Then the Your application page is displayed
	When the user clicks the What's in your consignment? link
	Then the How do you want to add commodities to your consignment? page is displayed
	When the user selects 'Manually, by adding one at a time' and clicks the Continue button on the How do you want to add commodities to your consignment? page
	Then the What are you exporting? page is displayed
	When the user selects commodity 'Apple' and clicks the Continue button
	Then the Add 'commodities' to your consignment page is displayed
	When the user enters commodity details with variety 'Variety', specific variety 'Braeburn', quality class 'Class I', country of origin 'United Kingdom', net weight per package '100', number of packages '10', type of packaging 'Box' and reusable packaging 'Yes'
	And the user clicks the Save and continue button on the Add 'commodities' to your consignment page
	Then the Your commodities page is displayed with the commodity line just entered
	When the user selects 'No, I have finished adding commodities' and clicks the Save and continue button on the Your commodities page
	Then the Your application page is displayed
	When the user clicks the What are the inspection details? link
	Then the What are the inspection details? page is displayed
	When the user selects an inspection address and continues
	Then the Do you want to select this inspection address? page is displayed
	When the user selects 'Yes, select this inspection address' and clicks the Continue button on the Do you want to select this inspection address? page
	Then the Who is the contact for this application? page is displayed
	When the user enters valid contact details and clicks the Save and continue button
	Then the When and where will the consignment be ready? page is displayed
	When the user enters a valid ready date, time and place and clicks the Save and continue button
	Then the Your application page is displayed
	When the user clicks the How will this consignment be transported? link
	Then the How will this consignment be transported? page is displayed
	When the user selects a transport method and clicks the Save and continue button
	Then the Your application page is displayed
	When the user clicks the What are the packer details? link
	Then the What are the packing details as they appear on the packaging? page is displayed
	When the user selects the middle packer details option and clicks the Save and continue button
	Then the Your application page is displayed
	When the user clicks the Check your answers and submit your application link
	Then the Review your answers page is displayed
	When the user clicks the Continue button on the Review your answers page
	Then the When do you need the certificate? page is displayed
	When the user enters a valid date and time at least 24 hours in the future and clicks the Continue button
	Then the Exporter declaration page is displayed
	When the user ticks the exporter declaration checkbox
	And the user clicks the Submit application button
	Then the You have successfully submitted your application for a certificate of conformity page is displayed
	And the user records the APHA reference number for 'APP_D'
	# Validate via Risk Decision Report - APP-A (Total=1, Triggered=1, IsTriggered=true)
	When I navigate to the Risk Engine application
	Then the Risk Engine Home page should be displayed
	When the user clicks the 'Reports' link from the Risk Engine header menu
	Then the Risk Engine Reports page should be displayed
	When the user clicks the CHED-PP reports link
	Then the CHED-PP reports page should be displayed
	When the user clicks the Risk decision report link
	Then the Risk decision report page should be displayed
	When the user enters the recorded APHA Reference for 'APP_A' in the Risk decision search box and clicks Search
	Then the Risk decision report returns one matching record
	When the user clicks the Expand button for the APHA Reference of 'APP_A'
	And the user clicks the Requests details link
	Then the Requests section is expanded with details from IPAFFS
	When the user clicks the Decision details link
	Then the Decision section contains a DecisionRule with the following values
		| Field         | Value       |
		| RuleType      | DefaultRule |
		| RegulatorType | HMIExport   |
		| Rate          | 50          |
		| Total         | 1           |
		| Triggered     | 1           |
		| IsTriggered   | true        |
	And 'APP_A' is complete
	# Validate via Risk Decision Report - APP-B (Total=2, Triggered=1, IsTriggered=false)
	When the user enters the recorded APHA Reference for 'APP_B' in the Risk decision search box and clicks Search
	Then the Risk decision report returns one matching record
	When the user clicks the Expand button for the APHA Reference of 'APP_B'
	And the user clicks the Requests details link
	Then the Requests section is expanded with details from IPAFFS
	When the user clicks the Decision details link
	Then the Decision section contains a DecisionRule with the following values
		| Field         | Value       |
		| RuleType      | DefaultRule |
		| RegulatorType | HMIExport   |
		| Rate          | 50          |
		| Total         | 2           |
		| Triggered     | 1           |
		| IsTriggered   | false       |
	And 'APP_B' is complete
	# Validate via Risk Decision Report - APP-C (Total=3, Triggered=1, IsTriggered=false)
	When the user enters the recorded APHA Reference for 'APP_C' in the Risk decision search box and clicks Search
	Then the Risk decision report returns one matching record
	When the user clicks the Expand button for the APHA Reference of 'APP_C'
	And the user clicks the Requests details link
	Then the Requests section is expanded with details from IPAFFS
	When the user clicks the Decision details link
	Then the Decision section contains a DecisionRule with the following values
		| Field         | Value       |
		| RuleType      | DefaultRule |
		| RegulatorType | HMIExport   |
		| Rate          | 50          |
		| Total         | 3           |
		| Triggered     | 1           |
		| IsTriggered   | false       |
	And 'APP_C' is complete
	# Validate via Risk Decision Report - APP-D (Total=4, Triggered=2, IsTriggered=true)
	When the user enters the recorded APHA Reference for 'APP_D' in the Risk decision search box and clicks Search
	Then the Risk decision report returns one matching record
	When the user clicks the Expand button for the APHA Reference of 'APP_D'
	And the user clicks the Requests details link
	Then the Requests section is expanded with details from IPAFFS
	When the user clicks the Decision details link
	Then the Decision section contains a DecisionRule with the following values
		| Field         | Value       |
		| RuleType      | DefaultRule |
		| RegulatorType | HMIExport   |
		| Rate          | 50          |
		| Total         | 4           |
		| Triggered     | 2           |
		| IsTriggered   | true        |
	And 'APP_D' is complete
	# Reset the SMS (Export) rate on the Default rules page
	When the user clicks the 'CHED-PP' link from the Risk Engine header menu
	Then the CHED-PP imports and exports page should be displayed
	When the user clicks the Global inspection rules link under the HMI imports and exports rules header
	Then the Default rules page should be displayed
	When the user sets the default inspection rate for SMS (Export) to 0 if it is not already 0
	And the user clicks the Confirm and send button on the Default Rules page
	Then the Confirmation of default rate change page should be displayed with the following SMS (Export) rate details
		| Field | Value |
		| From  | 50%   |
		| To    | 0%    |
	When the user clicks the Confirm and send button on the confirmation of default rate change page
	Then the Rule change complete page should be displayed
	When the user clicks the 'CHED-PP' link from the Risk Engine header menu
	Then the CHED-PP imports and exports page should be displayed
	When the user clicks the Global inspection rules link under the HMI imports and exports rules header
	Then the Default rules page should be displayed
	When the user resets the default inspection rate for SMS (Export) to the value noted at the start
	And the user clicks the Confirm and send button on the Default Rules page
	Then the Confirmation of default rate change page should be displayed with the following SMS (Export) rate details
		| Field | Value |
		| From  | 0%    |
	And the SMS (Export) rate should be changing to the value noted at the start
	When the user clicks the Confirm and send button on the confirmation of default rate change page
	Then the Rule change complete page should be displayed