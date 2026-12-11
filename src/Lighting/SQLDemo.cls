Class Lighting.SQLDemo
{

/// Вбудований SQL з оператором неявного з'єднання
ClassMethod SimpleEmbeddedSQL(profileName As %String = "Neon Night")
{
    Write "=== 1. SIMPLE EMBEDDED SQL (with ->) ===", !
    New SQLCODE
    Set cnt = 0
    &sql(SELECT COUNT(*) INTO :cnt
         FROM Lighting.Scene
         WHERE Environment->Name = :profileName)

    If SQLCODE = 0 {
        Write "Profile '", profileName, "' is used in ", cnt, " scene(s).", !
    } Else {
        Write "SQL Error: ", SQLCODE, !
    }
    Write !
}

/// Вбудований SQL із курсором
ClassMethod CursorEmbeddedSQL()
{
    Write "=== 2. CURSOR EMBEDDED SQL (with ->) ===", !
    New SQLCODE
    &sql(DECLARE SceneCursor CURSOR FOR
         SELECT %ID, Name, Environment->Name, MainShader->ShaderName
         INTO :id, :sName, :envName, :shName
         FROM Lighting.Scene
         ORDER BY Name)

    &sql(OPEN SceneCursor)
    &sql(FETCH SceneCursor)
    While (SQLCODE = 0) {
        Write "  [ID=", id, "] Scene: ", sName, " | Env: ", envName, " | Shader: ", shName, !
        &sql(FETCH SceneCursor)
    }
    &sql(CLOSE SceneCursor)
    Write !
}

/// Динамічний SQL
ClassMethod DynamicSQL(minRange As %Float = 10)
{
    Write "=== 3. DYNAMIC SQL (%SQL.Statement) ===", !
    Set sql = "SELECT Name, Range, BaseIntensity, Scene->Name AS SceneName FROM Lighting.PointLight WHERE Range >= ? ORDER BY Range DESC"
    Set stmt = ##class(%SQL.Statement).%New()
    Set status = stmt.%Prepare(sql)
    If $$$ISERR(status) {
        Do $System.Status.DisplayError(status)
        Quit
    }
    Set rset = stmt.%Execute(minRange)
    Do rset.%Display()
    Write !
}

/// Виконання користувацького методу-запиту типу %Query
ClassMethod DemoCustomQuery(sceneId As %Integer = 1)
{
    Write "=== 4. CUSTOM %Query (GetSceneTags & GetCustomParams) ===", !
    Set rs = ##class(%ResultSet).%New("Lighting.Scene:GetSceneTags")
    Set sc = rs.Execute(sceneId)
    If $$$ISOK(sc) {
        Write "Tags of Scene #", sceneId, ":", !
        While rs.Next() {
            Write "  #", rs.Data("TagIndex"), " -> ", rs.Data("TagName"), !
        }
    }

    Set rs2 = ##class(%ResultSet).%New("Lighting.LightSource:GetCustomParams")
    Set sc2 = rs2.Execute(sceneId)
    If $$$ISOK(sc2) {
        Write "CustomParameters of Lights in Scene #", sceneId, ":", !
        While rs2.Next() {
            Write "  ", rs2.Data("LightName"), " [", rs2.Data("ParamKey"), "] = ", rs2.Data("ParamValue"), !
        }
    }
    Write !
}

/// Тригер LogSceneChanges
ClassMethod DemoTrigger()
{
    Write "=== 5. TRIGGER DEMONSTRATION (LogSceneChanges) ===", !
    Kill ^LightingLog

    Set s = ##class(Lighting.Scene).%New()
    Set s.Name = "Trigger Test Scene"
    Set s.Width = 1280
    Set s.Height = 720
    Do s.%Save()
    Set newId = s.%Id()

    Set s.Name = "Trigger Updated Scene"
    Do s.%Save()

    Do ##class(Lighting.Scene).%DeleteId(newId)

    Write "Contents of ^LightingLog after INSERT, UPDATE, DELETE:", !
    ZWrite ^LightingLog
    Write !
}

/// Запуск усіх демонстрацій
ClassMethod RunAll()
{
    Do ..SimpleEmbeddedSQL("Neon Night")
    Do ..CursorEmbeddedSQL()
    Do ..DynamicSQL(10)
    Do ..DemoCustomQuery(1)
    Do ..DemoTrigger()
}

}