Class Lighting.PointLight Extends Lighting.LightSource
{

Property Range As %Float(POPSPEC = "Float(5.0,50.0,1)");

/// Запит із параметром для пошуку точкових джерел світла за радіусом дії
Query GetPointLightsByRange(MinRange As %Float = 0) As %SQLQuery(CONTAINID = 1) [ SqlProc ]
{
    SELECT %ID, Name, Range, BaseIntensity, Scene->Name AS SceneName
    FROM Lighting.PointLight
    WHERE Range >= :MinRange
    ORDER BY Range DESC
}

Storage Default
{
<Data name="PointLightDefaultData">
<Subscript>"PointLight"</Subscript>
<Value name="1">
<Value>Range</Value>
</Value>
</Data>
<DefaultData>PointLightDefaultData</DefaultData>
<Type>%Storage.Persistent</Type>
}

}