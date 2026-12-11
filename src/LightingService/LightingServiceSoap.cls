Class LightingService.LightingServiceSoap Extends %SOAP.WebClient [ ProcedureBlock ]
{

/// URL веб-сервісу всередині Docker-контейнера
Parameter LOCATION = "http://localhost:52773/csp/user/Lighting.SOAPService.cls";

Parameter NAMESPACE = "http://apeps.kpi.ua";

Parameter OUTPUTTYPEATTRIBUTE = 1;

Parameter SECURITYIN = "ALLOW";

Parameter SERVICENAME = "LightingService";

Parameter SOAPVERSION = 1.1;

Method Test() As %String [ Final, ProcedureBlock = 1, SoapBindingStyle = document, SoapBodyUse = literal, WebMethod ]
{
    Quit ..WebMethod("Test").Invoke($this, "http://apeps.kpi.ua/Lighting.SOAPService.Test")
}

Method GetProfiles() As %ArrayOfObjects(ELEMENTTYPE="LightingService.EnvironmentProfile",XMLITEMNAME="EnvironmentProfile",XMLKEYNAME="GetProfilesResultKey",XMLNAME="GetProfilesResult",XMLPROJECTION="collection") [ Final, ProcedureBlock = 1, SoapBindingStyle = document, SoapBodyUse = literal, WebMethod ]
{
    Quit ..WebMethod("GetProfiles").Invoke($this, "http://apeps.kpi.ua/Lighting.SOAPService.GetProfiles")
}

Method GetProfile(id As %String) As LightingService.EnvironmentProfile [ Final, ProcedureBlock = 1, SoapBindingStyle = document, SoapBodyUse = literal, WebMethod ]
{
    Quit ..WebMethod("GetProfile").Invoke($this, "http://apeps.kpi.ua/Lighting.SOAPService.GetProfile", .id)
}

Method CreateProfile(obj As LightingService.EnvironmentProfile) As %String [ Final, ProcedureBlock = 1, SoapBindingStyle = document, SoapBodyUse = literal, WebMethod ]
{
    Quit ..WebMethod("CreateProfile").Invoke($this, "http://apeps.kpi.ua/Lighting.SOAPService.CreateProfile", .obj)
}

Method UpdateProfile(id As %String, obj As LightingService.EnvironmentProfile) As %String [ Final, ProcedureBlock = 1, SoapBindingStyle = document, SoapBodyUse = literal, WebMethod ]
{
    Quit ..WebMethod("UpdateProfile").Invoke($this, "http://apeps.kpi.ua/Lighting.SOAPService.UpdateProfile", .id, .obj)
}

Method DeleteProfile(id As %String) As %String [ Final, ProcedureBlock = 1, SoapBindingStyle = document, SoapBodyUse = literal, WebMethod ]
{
    Quit ..WebMethod("DeleteProfile").Invoke($this, "http://apeps.kpi.ua/Lighting.SOAPService.DeleteProfile", .id)
}

}