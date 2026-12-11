Class Lighting.RESTClient Extends %RegisteredObject
{

Parameter Server = "localhost";

Parameter Port = 52773;

Parameter Https = 0;

/// Створення базового HTTP-запиту до локального сервера IRIS
ClassMethod GetLink() As %Net.HttpRequest
{
    Set request = ##class(%Net.HttpRequest).%New()
    Set request.Server = ..%GetParameter("Server")
    Set request.Port = ..%GetParameter("Port")
    Set requestStream = ##class(%GlobalBinaryStream).%New()
    Set request.EntityBody = requestStream
    Quit request
}

/// Отримання всіх профілів
ClassMethod GetProfiles() As %DynamicArray
{
    Set request = ..GetLink()
    Set sc = request.Get("/LightingRest/profiles")
    Quit:$System.Status.IsError(sc) ""

    Set response = request.HttpResponse.Data.Read()
    Set p = ##class(%DynamicAbstractObject).%FromJSON(response)
    Quit p.children
}

/// Отримання одного профілю за ID
ClassMethod GetProfile(id As %String) As %DynamicObject
{
    Set request = ..GetLink()
    Set sc = request.Get("/LightingRest/profile/" _ id)
    Quit:$System.Status.IsError(sc) ""

    Set response = request.HttpResponse.Data.Read()
    Set p = ##class(%DynamicAbstractObject).%FromJSON(response)
    Quit p
}

/// Видалення профілю
ClassMethod DeleteProfile(id As %String) As %Status
{
    Set request = ..GetLink()
    Set sc = request.Send("DELETE", "/LightingRest/profile/" _ id)
    Quit sc
}

/// Створення нового профілю
ClassMethod CreateProfile(p As %DynamicObject) As %Status
{
    Set request = ..GetLink()
    Do request.EntityBody.Write(p.%ToJSON())
    Set request.ContentType = "application/json"
    Set sc = request.Post("/LightingRest/profile")
    Quit sc
}

/// Оновлення профілю
ClassMethod UpdateProfile(id As %String, p As %DynamicObject) As %Status
{
    Set request = ..GetLink()
    Do request.EntityBody.Write(p.%ToJSON())
    Set request.ContentType = "application/json"
    Set sc = request.Put("/LightingRest/profile/" _ id)
    Quit sc
}

}