// This file contains your Data Connector logic
[Version = "1.0.0"]
section GpsGatePowerBiConnectorPoC;

[DataSource.Kind="GpsGatePowerBiConnectorPoC", Publish="GpsGatePowerBiConnectorPoC.Publish"]
shared GpsGatePowerBiConnectorPoC.Contents = (optional message as text) =>
    let
        _message = if (message <> null) then message else "(no message)",
        a = "Hello from GpsGatePowerBiConnectorPoC: " & _message
    in
        a;

// Data Source Kind description
GpsGatePowerBiConnectorPoC = [
    Authentication = [
        // Key = [],
        // UsernamePassword = [],
        // Windows = [],
        Anonymous = []
    ],
    Label = Extension.LoadString("DataSourceLabel")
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
