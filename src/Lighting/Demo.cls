Class Lighting.Demo
{

/// Створення по 2 об'єкти кожного класу, заповнення всіх полів та збереження у БД
ClassMethod Init()
{
    // об'єкти EnvironmentProfile з обов'язковим унікальним ProfileCode за шаблоном ENV-NNN
    Set env1 = ##class(Lighting.EnvironmentProfile).%New()
    Set env1.Name = "Neon Night"
    Set env1.ProfileCode = "ENV-101"
    Set env1.AmbientColor = "#1A1B3A"
    Set env1.AmbientIntensity = 0.35
    Do env1.%Save()

    Set env2 = ##class(Lighting.EnvironmentProfile).%New()
    Set env2.Name = "Overcast Morning"
    Set env2.ProfileCode = "ENV-102"
    Set env2.AmbientColor = "#8FA4B8"
    Set env2.AmbientIntensity = 0.85
    Do env2.%Save()

    // об'єкти Shader та заповнення символьного потоку SourceCode
    Set sh1 = ##class(Lighting.Shader).%New()
    Set sh1.ShaderName = "PBR_Standard_Lit"
    Do sh1.SourceCode.WriteLine("vec3 calcLight(vec3 normal, vec3 lightDir) { return max(dot(normal, lightDir), 0.0); }")
    Do sh1.%Save()

    Set sh2 = ##class(Lighting.Shader).%New()
    Set sh2.ShaderName = "Volumetric_Fog_Lit"
    Do sh2.SourceCode.WriteLine("float scatter = exp(-distance * fogDensity);")
    Do sh2.%Save()

    // об'єкти Scene
    Set sc1 = ##class(Lighting.Scene).%New()
    Set sc1.Name = "Watson Alley"
    Set sc1.Width = 1920
    Set sc1.Height = 1080
    Do sc1.Preview.Write($Char(137,80,78,71,13,10,26,10))
    Do sc1.Tags.Insert("Cyberpunk")
    Do sc1.Tags.Insert("Rain")
    Set sc1.MainShader = sh1
    Set sc1.Environment = env1

    Set sc2 = ##class(Lighting.Scene).%New()
    Set sc2.Name = "Industrial Hangar"
    Set sc2.Width = 2560
    Set sc2.Height = 1440
    Do sc2.Preview.Write($Char(137,80,78,71,13,10,26,10))
    Do sc2.Tags.Insert("Interior")
    Do sc2.Tags.Insert("Volumetric")
    Set sc2.MainShader = sh2
    Set sc2.Environment = env2

    // об'єкти DirectionalLight
    Set dir1 = ##class(Lighting.DirectionalLight).%New()
    Set dir1.Name = "Moonlight Key"
    Set dir1.Color = "#A5C8FF"
    Set dir1.BaseIntensity = 2.0
    Set dir1.IsEnabled = 1
    Set dir1.Settings.CastShadows = 1
    Set dir1.Settings.ShadowSoftness = 0.6
    Set dir1.Settings.Falloff = "Linear"
    Do dir1.CustomParameters.SetAt(0.8, "SpecularScale")
    Do dir1.CustomParameters.SetAt(1.2, "BounceIntensity")
    Set dir1.DirectionX = 0.4
    Set dir1.DirectionY = -0.8
    Set dir1.DirectionZ = 0.2
    Set dir1.Scene = sc1

    Set dir2 = ##class(Lighting.DirectionalLight).%New()
    Set dir2.Name = "Morning Sun"
    Set dir2.Color = "#FFF2CC"
    Set dir2.BaseIntensity = 4.0
    Set dir2.IsEnabled = 1
    Set dir2.Settings.CastShadows = 1
    Set dir2.Settings.ShadowSoftness = 0.3
    Set dir2.Settings.Falloff = "Linear"
    Do dir2.CustomParameters.SetAt(1.0, "SpecularScale")
    Set dir2.DirectionX = -0.5
    Set dir2.DirectionY = -0.7
    Set dir2.DirectionZ = 0.5
    Set dir2.Scene = sc2

    // об'єкти PointLight
    Set pt1 = ##class(Lighting.PointLight).%New()
    Set pt1.Name = "Neon Sign Pink"
    Set pt1.Color = "#FF2A85"
    Set pt1.BaseIntensity = 8.0
    Set pt1.IsEnabled = 1
    Set pt1.Settings.CastShadows = 0
    Set pt1.Settings.ShadowSoftness = 0.0
    Set pt1.Settings.Falloff = "InverseSquare"
    Do pt1.CustomParameters.SetAt(2.5, "BloomThreshold")
    Set pt1.Range = 12.5
    Set pt1.Scene = sc1

    Set pt2 = ##class(Lighting.PointLight).%New()
    Set pt2.Name = "Ceiling Lamp"
    Set pt2.Color = "#FFD966"
    Set pt2.BaseIntensity = 6.0
    Set pt2.IsEnabled = 1
    Set pt2.Settings.CastShadows = 1
    Set pt2.Settings.ShadowSoftness = 0.5
    Set pt2.Settings.Falloff = "InverseSquare"
    Do pt2.CustomParameters.SetAt(1.1, "FlickerRate")
    Set pt2.Range = 15.0
    Set pt2.Scene = sc2

    // об'єкти SpotLight
    Set sp1 = ##class(Lighting.SpotLight).%New()
    Set sp1.Name = "Police Searchlight"
    Set sp1.Color = "#E0F0FF"
    Set sp1.BaseIntensity = 12.0
    Set sp1.IsEnabled = 1
    Set sp1.Settings.CastShadows = 1
    Set sp1.Settings.ShadowSoftness = 0.2
    Set sp1.Settings.Falloff = "InverseSquare"
    Do sp1.CustomParameters.SetAt(3.0, "VolumetricScatter")
    Set sp1.Range = 35.0
    Set sp1.ConeAngle = 25.0
    Do sp1.PhotometricProfile.Write($Char(73,69,83,78,65,45,76,77))
    Set sp1.Scene = sc1

    Set sp2 = ##class(Lighting.SpotLight).%New()
    Set sp2.Name = "Hangar Projector"
    Set sp2.Color = "#FFFFFF"
    Set sp2.BaseIntensity = 10.0
    Set sp2.IsEnabled = 0
    Set sp2.Settings.CastShadows = 1
    Set sp2.Settings.ShadowSoftness = 0.4
    Set sp2.Settings.Falloff = "InverseSquare"
    Do sp2.CustomParameters.SetAt(1.8, "VolumetricScatter")
    Set sp2.Range = 28.0
    Set sp2.ConeAngle = 40.0
    Do sp2.PhotometricProfile.Write($Char(73,69,83,78,65,45,76,77))
    Set sp2.Scene = sc2

    Set status1 = sc1.%Save()
    If $$$ISERR(status1) Do $System.Status.DisplayError(status1)

    Set status2 = sc2.%Save()
    If $$$ISERR(status2) Do $System.Status.DisplayError(status2)

    Write "Successfully created and saved 2 objects of each class!", !
}

/// Читання та виведення збережених даних включно з методами code/expression та Calculated
ClassMethod Show()
{
    Set id = ""
    For {
        Set id = $Order(^Lighting.SceneD(id))
        Quit:id=""
        Set sc = ##class(Lighting.Scene).%OpenId(id)
        Continue:'$IsObject(sc)
        Write "=== ", sc.GetSceneSummary(), " [AspectRatio: ", sc.AspectRatio, "] ===", !
        Write "  Environment: ", sc.Environment.Name, " (", sc.Environment.ProfileCode, ")", !
        Write "  Shader: ", sc.MainShader.ShaderName, !
        For j = 1:1:sc.Lights.Count() {
            Set light = sc.Lights.GetAt(j)
            Write "    - [", light.%ClassName(0), "] ", light.Name
            Write " | Base: ", light.BaseIntensity, " -> Effective (Calculated): ", light.EffectiveIntensity, !
        }
        Write !
    }
}

}