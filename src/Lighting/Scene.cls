Class Lighting.Scene Extends (%Persistent, %Populate)
{

Property Name As %String(POPSPEC = "City()") [ Required ];
Property Width As %Integer(POPSPEC = "Integer(1280,3840)");
Property Height As %Integer(POPSPEC = "Integer(720,2160)");
Property Preview As %Stream.GlobalBinary;
Property Tags As list Of %String(POPSPEC = "Syllable():2");
Property MainShader As Lighting.Shader;
Relationship Environment As Lighting.EnvironmentProfile [ Cardinality = one, Inverse = Scenes ];

Index EnvironmentIdx On Environment;
Relationship Lights As Lighting.LightSource [ Cardinality = children, Inverse = Scene ];
Property AspectRatio As %Float [ Calculated ];
Method AspectRatioGet() As %Float [ CodeMode = expression ]
{
$Select(..Height>0:$Normalize(..Width/..Height,2),1:0)
}

/// Метод-вираз CodeMode = expression
Method GetPixelCount() As %Integer [ CodeMode = expression ]
{
..Width * ..Height
}

/// Метод-код CodeMode = code
Method GetSceneSummary() As %String [ CodeMode = code ]
{
    Set lightCount = ..Lights.Count()
    Set info = "Scene '" _ ..Name _ "' (" _ ..Width _ "x" _ ..Height _ ", Pixels: " _ ..GetPixelCount() _ ") has " _ lightCount _ " light(s)."
    Quit info
}

/// SQL-запит із використанням оператора неявного з'єднання "->"
Query GetScenesWithDetails() As %SQLQuery(CONTAINID = 1) [ SqlProc ]
{
    SELECT %ID, Name, Width, Height,
           Environment->Name AS EnvName,
           MainShader->ShaderName AS ShaderName
    FROM Lighting.Scene
    ORDER BY Name
}

/// Користувацький метод-запит типу %Query для виводу списку тегів сцени
Query GetSceneTags(SceneID As %Integer) As %Query(ROWSPEC = "TagIndex:%Integer,TagName:%String") [ SqlProc ]
{
}

/// Підготовка даних для %Query
ClassMethod GetSceneTagsExecute(ByRef qHandle As %Binary, SceneID As %Integer) As %Status
{
    Set sc = ##class(Lighting.Scene).%OpenId(SceneID)
    If '$IsObject(sc) Quit $$$ERROR(5001, "Scene not found")

    Set tagsList = ""
    For i = 1:1:sc.Tags.Count() {
        Set $List(tagsList, *+1) = sc.Tags.GetAt(i)
    }
    Set qHandle = $ListBuild(tagsList, 1)
    Quit $$$OK
}

/// Построкове повернення результатів %Query
ClassMethod GetSceneTagsFetch(ByRef qHandle As %Binary, ByRef Row As %List, ByRef AtEnd As %Integer = 0) As %Status [ PlaceAfter = GetSceneTagsExecute ]
{
    Set tagsList = $List(qHandle, 1)
    Set idx = $List(qHandle, 2)

    If idx > $ListLength(tagsList) {
        Set Row = ""
        Set AtEnd = 1
        Quit $$$OK
    }

    Set Row = $ListBuild(idx, $List(tagsList, idx))
    Set $List(qHandle, 2) = idx + 1
    Set AtEnd = 0
    Quit $$$OK
}

/// Очищення qHandle після завершення %Query
ClassMethod GetSceneTagsClose(ByRef qHandle As %Binary) As %Status [ PlaceAfter = GetSceneTagsExecute ]
{
    Set qHandle = ""
    Quit $$$OK
}

/// Тригер для журналювання всіх операцій у глобал ^LightingLog
Trigger LogSceneChanges [ Event = INSERT/UPDATE/DELETE, Foreach = row/object, Time = AFTER ]
{
    Set logId = $Increment(^LightingLog)
    Set ^LightingLog(logId) = $ZDateTime($Horolog, 3, 1) _ " | " _ {%%OPERATION} _ " | Scene ID=" _ {%%ID} _ " | Name=" _ {Name}
}

Storage Default
{
<Data name="SceneDefaultData">
<Value name="1">
<Value>%%CLASSNAME</Value>
</Value>
<Value name="2">
<Value>Name</Value>
</Value>
<Value name="3">
<Value>Width</Value>
</Value>
<Value name="4">
<Value>Height</Value>
</Value>
<Value name="5">
<Value>Preview</Value>
</Value>
<Value name="6">
<Value>Tags</Value>
</Value>
<Value name="7">
<Value>MainShader</Value>
</Value>
<Value name="8">
<Value>Environment</Value>
</Value>
</Data>
<DataLocation>^Lighting.SceneD</DataLocation>
<DefaultData>SceneDefaultData</DefaultData>
<IdLocation>^Lighting.SceneD</IdLocation>
<IndexLocation>^Lighting.SceneI</IndexLocation>
<StreamLocation>^Lighting.SceneS</StreamLocation>
<Type>%Storage.Persistent</Type>
}

}