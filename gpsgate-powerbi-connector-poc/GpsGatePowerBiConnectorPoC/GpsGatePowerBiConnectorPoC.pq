// This file contains your Data Connector logic
[Version = "1.0.0"]
section GpsGatePowerBiConnectorPoC;

// Default options

[DataSource.Kind="GpsGatePowerBiConnectorPoC", Publish="GpsGatePowerBiConnectorPoC.Publish"]
shared GpsGatePowerBiConnectorPoC.Contents = (optional GpsGateUrl as text) =>
    let
        userApiKey = Extension.CurrentCredential()[Key],
        fullRestApiUrl = Text.Combine({GpsGateUrl, "/comGpsGate/api/v.1/"}),
        objects = #table(
            {"Name", "Key", "Data", "ItemKind", "ItemName", "IsLeaf"},
            {
                {"Applications", "applications", LoadApplications(fullRestApiUrl, userApiKey), "Table", "Table", true},
                {"Users", "myfunction", AnotherFunction.Contents, "Function", "Function", true}
            }
        ),
        NavTable = Table.ToNavigationTable(objects, {"Key"}, "Name", "Data", "ItemKind", "ItemName", "IsLeaf")
    in
        NavTable;

// Data Source Kind description
GpsGatePowerBiConnectorPoC = [
    Authentication = [
        Key = []
        // UsernamePassword = [],
        // Windows = [],
        //Anonymous = []
    ],
    Label = "GpsGate Power BI Connector PoC"
];

// Data Source UI publishing description
GpsGatePowerBiConnectorPoC.Publish = [
    Beta = true,
    Category = "Other",
    ButtonText = { Extension.LoadString("ButtonTitle"), Extension.LoadString("ButtonHelp") },
    LearnMoreUrl = "https://powerbi.microsoft.com/",
    SourceImage = GpsGatePowerBiConnectorPoC.Icons,
    SourceTypeImage = GpsGatePowerBiConnectorPoC.Icons
];

GpsGatePowerBiConnectorPoC.Icons = [
    Icon16 = { Extension.Contents("GpsGatePowerBiConnectorPoC16.png"), Extension.Contents("GpsGatePowerBiConnectorPoC20.png"), Extension.Contents("GpsGatePowerBiConnectorPoC24.png"), Extension.Contents("GpsGatePowerBiConnectorPoC32.png") },
    Icon32 = { Extension.Contents("GpsGatePowerBiConnectorPoC32.png"), Extension.Contents("GpsGatePowerBiConnectorPoC40.png"), Extension.Contents("GpsGatePowerBiConnectorPoC48.png"), Extension.Contents("GpsGatePowerBiConnectorPoC64.png") }
];

// Utility functions
LoadApplications = (apiUrl as text, userApiKey as text) as table => 
    let
        url = Text.Combine({apiUrl, "applications?FromIndex=0&PageSize=1000"}),
        headers = [#"Authorization" = userApiKey, #"Accept" = "application/json;"],
        response = Web.Contents(url, [Headers = headers]),
        json = Json.Document(response),
        // applications = json[applications],
        // #table({"DynamicColumn"}, {{"Dynamic Value"}})
        // table = Table.FromList(applications, Splitter.SplitByNothing(), null, null, ExtraValues.Error)
        table = Table.FromRecords(json)
    in
        table;

AnotherFunction.Contents = (appId as text) => "Returns a static string when invoked.";

// Common library code
Table.ToNavigationTable = (
    table as table,
    keyColumns as list,
    nameColumn as text,
    dataColumn as text,
    itemKindColumn as text,
    itemNameColumn as text,
    isLeafColumn as text
) as table =>
    let
        tableType = Value.Type(table),
        newTableType = Type.AddTableKey(tableType, keyColumns, true) meta [
            NavigationTable.NameColumn = nameColumn,
            NavigationTable.DataColumn = dataColumn,
            NavigationTable.ItemKindColumn = itemKindColumn,
            Preview.DelayColumn = itemNameColumn,
            NavigationTable.IsLeafColumn = isLeafColumn
        ],
        navigationTable = Value.ReplaceType(table, newTableType)
    in
        navigationTable;