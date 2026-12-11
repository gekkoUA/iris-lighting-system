Include %systemInclude

Class LightingService.CallMethods
{

ClassMethod CallTest()
{
    Set client = ##class(LightingService.LightingServiceSoap).%New()
    Write client.Test(), !
}

ClassMethod CallGetProfiles()
{
    Set client = ##class(LightingService.LightingServiceSoap).%New()
    Set resp = client.GetProfiles()
    Set key = ""
    For {
        Set prof = resp.GetNext(.key)
        Quit:key=""
        Write key, ?6, prof.ProfileCode, ?18, prof.Name, ?42, prof.AmbientColor, ?54, prof.AmbientIntensity, !
    }
}

ClassMethod CallCreateProfile()
{
    Set prof = ##class(LightingService.EnvironmentProfile).%New()
    Set prof.Name = "SOAP Dusk"
    Set prof.ProfileCode = "ENV-888"
    Set prof.AmbientColor = "#442266"
    Set prof.AmbientIntensity = 0.65
    Set client = ##class(LightingService.LightingServiceSoap).%New()
    Write client.CreateProfile(prof), !
}

ClassMethod CallUpdateProfile()
{
    Set id = ^Lighting.EnvironmentProfileD
    Set prof = ##class(LightingService.EnvironmentProfile).%New()
    Set prof.Name = "SOAP Dusk Updated"
    Set prof.ProfileCode = "ENV-888"
    Set prof.AmbientColor = "#553377"
    Set prof.AmbientIntensity = 0.9
    Set client = ##class(LightingService.LightingServiceSoap).%New()
    Write client.UpdateProfile(id, prof), !
}

ClassMethod CallDeleteProfile()
{
    Set $ZERROR = ""
    Set id = ^Lighting.EnvironmentProfileD
    Set client = ##class(LightingService.LightingServiceSoap).%New()
    Try {
        Write client.DeleteProfile(id), !
    } Catch {
        If $ZERROR["<ZSOAP>" {
            Write $System.Status.GetErrorText(%objlasterror), !
        } Else {
            Write $$$ERROR($$$CacheError, $ZERROR), !
        }
    }
}

/// Повний цикл перевірки SOAP
ClassMethod CallAll()
{
    Write "=== Show all ===", !
    Do ..CallGetProfiles()
    Write "=== Create new ===", !
    Do ..CallCreateProfile()
    Write "=== Show after create ===", !
    Do ..CallGetProfiles()
    Write "=== Update created ===", !
    Do ..CallUpdateProfile()
    Write "=== Show after update ===", !
    Do ..CallGetProfiles()
    Write "=== Delete updated ===", !
    Do ..CallDeleteProfile()
    Write "=== Show all final ===", !
    Do ..CallGetProfiles()
}

}