// This file contains your Data Connector logic
[Version = "1.0.0"]
section GpsGatePowerBiConnectorPoC;

[DataSource.Kind="GpsGatePowerBiConnectorPoC", Publish="GpsGatePowerBiConnectorPoC.Publish"]
shared GpsGatePowerBiConnectorPoC.Contents = (optional GpsGateUrl as text) =>
    let
        objects = #table(
            {"Name", "Key", "Data", "ItemKind", "ItemName", "IsLeaf"},
            {
                {"Item1", "item1", #table({"Column1"}, {{"Item1"}}), "Table", "Table", true},
                {"Item2", "item2", #table({"Column1"}, {{"Item2"}}), "Table", "Table", true},
                {"Item3", "item3", FunctionCallThatReturnsATable(), "Table", "Table", true},
                {"MyFunction", "myfunction", AnotherFunction.Contents, "Function", "Function", true}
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
FunctionCallThatReturnsATable = () as table => #table({"DynamicColumn"}, {{"Dynamic Value"}});

AnotherFunction.Contents = () => "Returns a static string when invoked.";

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