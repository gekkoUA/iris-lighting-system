Class Lighting.DocDBDemo
{

/// Створення 3 колекцій DocDB та заповнення кожної 4 документами
ClassMethod Init()
{
    If $SYSTEM.DocDB.Exists("LightingDoc.Scenes") Do ##class(%DocDB.Database).%DropDatabase("LightingDoc.Scenes")
    If $SYSTEM.DocDB.Exists("LightingDoc.EnvironmentProfiles") Do ##class(%DocDB.Database).%DropDatabase("LightingDoc.EnvironmentProfiles")
    If $SYSTEM.DocDB.Exists("LightingDoc.Shaders") Do ##class(%DocDB.Database).%DropDatabase("LightingDoc.Shaders")

    Set dbEnv = ##class(%DocDB.Database).%CreateDatabase("LightingDoc.EnvironmentProfiles")
    Do dbEnv.%CreateProperty("name", "%String", "$.name", 0)
    Do dbEnv.%CreateProperty("ambientIntensity", "%Float", "$.ambientIntensity", 0)

    Set dbSh = ##class(%DocDB.Database).%CreateDatabase("LightingDoc.Shaders")
    Do dbSh.%CreateProperty("shaderName", "%String", "$.shaderName", 1)

    Set dbSc = ##class(%DocDB.Database).%CreateDatabase("LightingDoc.Scenes")
    Do dbSc.%CreateProperty("name", "%String", "$.name", 0)
    Do dbSc.%CreateProperty("environmentId", "%Integer", "$.environmentId", 0)
    Do dbSc.%CreateProperty("mainShaderId", "%Integer", "$.mainShaderId", 0)

    Set envDocs = [
        {"name": "Neon Night",       "ambientColor": "#1A1B3A", "ambientIntensity": 0.35},
        {"name": "Overcast Morning", "ambientColor": "#8FA4B8", "ambientIntensity": 0.85},
        {"name": "Desert Noon",      "ambientColor": "#FFE4B5", "ambientIntensity": 1.20},
        {"name": "Underground Bunker","ambientColor": "#202522", "ambientIntensity": 0.15}
    ]
    For i = 0:1:envDocs.%Size()-1 {
        Set saved = dbEnv.%SaveDocument(envDocs.%Get(i))
        Set envId(i + 1) = +saved.%Id()
    }

    Set shDocs = [
        {"shaderName": "PBR_Standard_Lit"},
        {"shaderName": "Volumetric_Fog_Lit"},
        {"shaderName": "Subsurface_Desert_Lit"},
        {"shaderName": "LowLight_WetSurface_Lit"}
    ]
    For i = 0:1:shDocs.%Size()-1 {
        Set saved = dbSh.%SaveDocument(shDocs.%Get(i))
        Set shId(i + 1) = +saved.%Id()
    }

    Set sc1 = {
        "name": "Watson Alley",
        "width": 1920,
        "height": 1080,
        "tags": ["Cyberpunk", "Rain", "Night"],
        "environmentId": (envId(1)),
        "mainShaderId": (shId(1)),
        "lights": [
            {
                "type": "DirectionalLight",
                "name": "Moonlight Key",
                "color": "#A5C8FF",
                "baseIntensity": 2.0,
                "isEnabled": true,
                "settings": {"castShadows": true, "shadowSoftness": 0.6, "falloff": "Linear"},
                "customParameters": {"SpecularScale": 0.8, "BounceIntensity": 1.2},
                "directionX": 0.4, "directionY": -0.8, "directionZ": 0.2
            },
            {
                "type": "PointLight",
                "name": "Neon Sign Pink",
                "color": "#FF2A85",
                "baseIntensity": 8.0,
                "isEnabled": true,
                "settings": {"castShadows": false, "shadowSoftness": 0.0, "falloff": "InverseSquare"},
                "customParameters": {"BloomThreshold": 2.5},
                "range": 12.5
            }
        ]
    }

    Set sc2 = {
        "name": "Industrial Hangar",
        "width": 2560,
        "height": 1440,
        "tags": ["Interior", "Volumetric"],
        "environmentId": (envId(2)),
        "mainShaderId": (shId(2)),
        "lights": [
            {
                "type": "SpotLight",
                "name": "Hangar Projector",
                "color": "#FFFFFF",
                "baseIntensity": 10.0,
                "isEnabled": true,
                "settings": {"castShadows": true, "shadowSoftness": 0.4, "falloff": "InverseSquare"},
                "customParameters": {"VolumetricScatter": 1.8},
                "range": 28.0, "coneAngle": 40.0
            }
        ]
    }

    Set sc3 = {
        "name": "Badlands Outpost",
        "width": 3840,
        "height": 2160,
        "tags": ["Outdoor", "Desert", "Day"],
        "environmentId": (envId(3)),
        "mainShaderId": (shId(3)),
        "lights": [
            {
                "type": "DirectionalLight",
                "name": "Desert Sun",
                "color": "#FFF5D6",
                "baseIntensity": 6.5,
                "isEnabled": true,
                "settings": {"castShadows": true, "shadowSoftness": 0.15, "falloff": "Linear"},
                "customParameters": {"AtmosphericHaze": 0.7},
                "directionX": -0.2, "directionY": -0.95, "directionZ": 0.1
            }
        ]
    }

    Set sc4 = {
        "name": "Metro Tunnel",
        "width": 1920,
        "height": 1080,
        "tags": ["Underground", "Horror", "Dark"],
        "environmentId": (envId(4)),
        "mainShaderId": (shId(4)),
        "lights": [
            {
                "type": "PointLight",
                "name": "Emergency Bulb",
                "color": "#FF4500",
                "baseIntensity": 3.5,
                "isEnabled": true,
                "settings": {"castShadows": true, "shadowSoftness": 0.3, "falloff": "InverseSquare"},
                "customParameters": {"FlickerRate": 2.1},
                "range": 9.0
            },
            {
                "type": "SpotLight",
                "name": "Flashlight Beam",
                "color": "#E8F4FF",
                "baseIntensity": 14.0,
                "isEnabled": true,
                "settings": {"castShadows": true, "shadowSoftness": 0.1, "falloff": "InverseSquare"},
                "customParameters": {"VolumetricScatter": 2.4},
                "range": 30.0, "coneAngle": 22.0
            }
        ]
    }

    For scDoc = sc1, sc2, sc3, sc4 {
        Do dbSc.%SaveDocument(scDoc)
    }

    Write "Created 3 DocDB collections with 4 documents each!", !
}

/// Виведення всіх документів із кожної колекції
ClassMethod ShowAll()
{
    For colName = "LightingDoc.EnvironmentProfiles", "LightingDoc.Shaders", "LightingDoc.Scenes" {
        Write "========================================", !
        Write "COLLECTION: ", colName, !
        Write "========================================", !
        Set db = ##class(%DocDB.Database).%GetDatabase(colName)
        Set all = db.%FindDocuments()
        For i = 0:1:all.content.%Size()-1 {
            Set item = all.content.%Get(i)
            Write "DocID #", item.%DocumentId, ": ", item.%Doc, !
        }
        Write !
    }
}

}