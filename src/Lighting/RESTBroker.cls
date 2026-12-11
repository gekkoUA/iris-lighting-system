Class Lighting.RESTBroker Extends %CSP.REST
{

/// Маршрутизація HTTP-запитів до методів класу
XData UrlMap
{
<Routes>
  <Route Url="/profile/:id" Method="DELETE" Call="DeleteProfile"/>
  <Route Url="/profile/:id" Method="PUT" Call="UpdateProfile"/>
  <Route Url="/profile" Method="POST" Call="InsertProfile"/>
  <Route Url="/profile/:id" Method="GET" Call="GetProfile"/>
  <Route Url="/profiles" Method="GET" Call="GetAllProfiles"/>
</Routes>
}

/// Видалення об'єкта за ID
ClassMethod DeleteProfile(id As %String) As %Status
{
    Set st = $$$OK
    Try {
        Set st = ##class(Lighting.EnvironmentProfile).%DeleteId(id)
        $$$ThrowOnError(st)
    } Catch (ex) {
        Set st = ex.AsStatus()
    }
    Quit st
}

/// Оновлення існуючого об'єкта з JSON у тілі запиту
ClassMethod UpdateProfile(id As %String) As %Status
{
    Set st = $$$OK
    Try {
        Do ##class(%ZEN.Auxiliary.jsonProvider).%ConvertJSONToObject(%request.Content, "Lighting.EnvironmentProfile", .temp)
        Set p = ##class(Lighting.EnvironmentProfile).%OpenId(id)
        If '$IsObject(p) {
            Set st = $$$ERROR(5001, "Profile not found")
            $$$ThrowOnError(st)
        }
        Set p.Name = temp.Name
        Set p.ProfileCode = temp.ProfileCode
        Set p.AmbientColor = temp.AmbientColor
        Set p.AmbientIntensity = temp.AmbientIntensity
        Set st = p.%Save()
        $$$ThrowOnError(st)
    } Catch (ex) {
        Set st = ex.AsStatus()
    }
    Quit st
}

/// Створення нового об'єкта з JSON
ClassMethod InsertProfile() As %Status
{
    Set st = $$$OK
    Try {
        Do ##class(%ZEN.Auxiliary.jsonProvider).%ConvertJSONToObject(%request.Content, "Lighting.EnvironmentProfile", .p)
        Set st = p.%Save()
        $$$ThrowOnError(st)
    } Catch (ex) {
        Set st = ex.AsStatus()
    }
    Quit st
}

/// Отримання одного об'єкта у форматі JSON
ClassMethod GetProfile(id As %String) As %Status
{
    Set st = $$$OK
    Try {
        Set p = ##class(Lighting.EnvironmentProfile).%OpenId(id)
        If $IsObject(p) {
            Do p.%JSONExport()
        }
    } Catch (ex) {
        Set st = ex.AsStatus()
    }
    Quit st
}

/// Отримання списку всіх об'єктів у форматі JSON через SQL
ClassMethod GetAllProfiles() As %Status
{
    Set st = $$$OK
    Try {
        Set sql = "SELECT ID, Name, ProfileCode, AmbientColor, AmbientIntensity FROM Lighting.EnvironmentProfile ORDER BY ID"
        Do ##class(%ZEN.Auxiliary.jsonSQLProvider).%WriteJSONFromSQL(, sql)
    } Catch (ex) {
        Set st = ex.AsStatus()
    }
    Quit st
}

}