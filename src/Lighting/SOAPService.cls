Class Lighting.SOAPService Extends %SOAP.WebService [ ProcedureBlock ]
{

Parameter SERVICENAME = "LightingService";
Parameter NAMESPACE = "http://apeps.kpi.ua";

Parameter USECLASSNAMESPACES = 1;

Method Test() As %String [ WebMethod ]
{
    Quit "Lighting SOAP Service OK"
}

/// Отримання масиву всіх профілів
Method GetProfiles() As %ArrayOfObjects(ELEMENTTYPE="Lighting.EnvironmentProfile") [ WebMethod ]
{
    Set list = ##class(%ArrayOfObjects).%New()
    &sql(DECLARE AllProf CURSOR FOR
         SELECT ID INTO :id FROM Lighting.EnvironmentProfile ORDER BY ID)
    &sql(OPEN AllProf)
    For {
        &sql(FETCH AllProf)
        Quit:SQLCODE
        Do list.SetAt(##class(Lighting.EnvironmentProfile).%OpenId(id), id)
    }
    &sql(CLOSE AllProf)
    Quit list
}

/// Отримання одного профілю за ID
Method GetProfile(id As %String) As Lighting.EnvironmentProfile [ WebMethod ]
{
    If ##class(Lighting.EnvironmentProfile).%ExistsId(id) {
        Quit ##class(Lighting.EnvironmentProfile).%OpenId(id)
    } Else {
        Set mydetail = "<mymessage>Object does not exist</mymessage>"
        Set fault = ..MakeFault($$$FAULTSender, "Object problems", mydetail)
        Do ..ReturnFault(fault)
        Quit ""
    }
}

/// Створення нового профілю
Method CreateProfile(obj As Lighting.EnvironmentProfile) As %String [ WebMethod ]
{
    Set sc = obj.%Save()
    If sc {
        Quit "true"
    } Else {
        Set fault = ..MakeStatusFault($$$FAULTSender, "Create problem", sc)
        Do ..ReturnFault(fault)
        Quit "false"
    }
}

/// Оновлення існуючого профілю за ID
Method UpdateProfile(id As %String, obj As Lighting.EnvironmentProfile) As %String [ WebMethod ]
{
    If ##class(Lighting.EnvironmentProfile).%ExistsId(id) {
        Set prof = ##class(Lighting.EnvironmentProfile).%OpenId(id)
        Set prof.Name = obj.Name
        Set prof.ProfileCode = obj.ProfileCode
        Set prof.AmbientColor = obj.AmbientColor
        Set prof.AmbientIntensity = obj.AmbientIntensity
        Set sc = prof.%Save()
        If sc {
            Quit "true"
        } Else {
            Set fault = ..MakeStatusFault($$$FAULTSender, "Update problem", sc)
            Do ..ReturnFault(fault)
            Quit "false"
        }
    } Else {
        Set mydetail = "<mymessage>Object does not exist</mymessage>"
        Set fault = ..MakeFault($$$FAULTSender, "Object problems", mydetail)
        Do ..ReturnFault(fault)
        Quit "false"
    }
}

/// Видалення профілю за ID
Method DeleteProfile(id As %String) As %String [ WebMethod ]
{
    Set sc = ##class(Lighting.EnvironmentProfile).%DeleteId(id)
    If sc {
        Quit "true"
    } Else {
        Set fault = ..MakeStatusFault($$$FAULTSender, "Delete problem", sc)
        Do ..ReturnFault(fault)
        Quit "false"
    }
}

}