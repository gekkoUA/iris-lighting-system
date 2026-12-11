Class Lighting.DirectionalLight Extends Lighting.LightSource
{

Property DirectionX As %Float(POPSPEC = "Float(-1.0,1.0,2)");

Property DirectionY As %Float(POPSPEC = "Float(-1.0,1.0,2)");

Property DirectionZ As %Float(POPSPEC = "Float(-1.0,1.0,2)");

/// Запит для вибірки направлених джерел світла разом із назвою їх сцени
Query GetDirectionalLights() As %SQLQuery(CONTAINID = 1) [ SqlProc ]
{
    SELECT %ID, Name, BaseIntensity, DirectionX, DirectionY, DirectionZ,
           Scene->Name AS SceneName
    FROM Lighting.DirectionalLight
    ORDER BY BaseIntensity DESC
}

Storage Default
{
<Data name="DirectionalLightDefaultData">
<Subscript>"DirectionalLight"</Subscript>
<Value name="1">
<Value>DirectionX</Value>
</Value>
<Value name="2">
<Value>DirectionY</Value>
</Value>
<Value name="3">
<Value>DirectionZ</Value>
</Value>
</Data>
<DefaultData>DirectionalLightDefaultData</DefaultData>
<Type>%Storage.Persistent</Type>
}

}