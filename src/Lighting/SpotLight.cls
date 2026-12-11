Class Lighting.SpotLight Extends Lighting.LightSource
{

Property Range As %Float(POPSPEC = "Float(10.0,100.0,1)");

Property ConeAngle As %Float(POPSPEC = "Float(15.0,90.0,1)");

Property PhotometricProfile As %Stream.GlobalBinary;

/// Запит із параметром для пошуку прожекторів із кутом конуса не більше заданого
Query GetSpotLightsByAngle(MaxAngle As %Float = 90) As %SQLQuery(CONTAINID = 1) [ SqlProc ]
{
    SELECT %ID, Name, ConeAngle, Range, Scene->Name AS SceneName
    FROM Lighting.SpotLight
    WHERE ConeAngle <= :MaxAngle
    ORDER BY ConeAngle ASC
}

Storage Default
{
<Data name="SpotLightDefaultData">
<Subscript>"SpotLight"</Subscript>
<Value name="1">
<Value>Range</Value>
</Value>
<Value name="2">
<Value>ConeAngle</Value>
</Value>
<Value name="3">
<Value>PhotometricProfile</Value>
</Value>
</Data>
<DefaultData>SpotLightDefaultData</DefaultData>
<Type>%Storage.Persistent</Type>
}

}