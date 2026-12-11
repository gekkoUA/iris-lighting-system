Class Lighting.EnvironmentProfile Extends (%Persistent, %Populate, %JSON.Adaptor, %XML.Adaptor)
{

Property Name As %String(POPSPEC = "Company()") [ Required ];
/// Унікальний код профілю за шаблоном "ENV-" + 3 цифри
Property ProfileCode As %String(PATTERN = "1""ENV-""3N", POPSPEC = "##class(Lighting.Utils).GenProfileCode()") [ Required ];
Index ProfileCodeIdx On ProfileCode [ Unique ];
Property AmbientColor As %String(POPSPEC = "##class(Lighting.Utils).GenHexColor()");
Property AmbientIntensity As %Float(POPSPEC = "Float(0.1,2.0,2)");

/// Відношення one-many до сцен
Relationship Scenes As Lighting.Scene(%JSONINCLUDE = "NONE", XMLPROJECTION = "NONE") [ Cardinality = many, Inverse = Environment ];
Query GetProfilesByIntensity(MinIntensity As %Float = 0) As %SQLQuery(CONTAINID = 1) [ SqlProc ]
{
    SELECT %ID, Name, ProfileCode, AmbientColor, AmbientIntensity
    FROM Lighting.EnvironmentProfile
    WHERE AmbientIntensity >= :MinIntensity
    ORDER BY %ID ASC
}

Storage Default
{
<Data name="EnvironmentProfileDefaultData">
<Value name="1">
<Value>%%CLASSNAME</Value>
</Value>
<Value name="2">
<Value>Name</Value>
</Value>
<Value name="3">
<Value>ProfileCode</Value>
</Value>
<Value name="4">
<Value>AmbientColor</Value>
</Value>
<Value name="5">
<Value>AmbientIntensity</Value>
</Value>
</Data>
<DataLocation>^Lighting.EnvironmentProfileD</DataLocation>
<DefaultData>EnvironmentProfileDefaultData</DefaultData>
<IdLocation>^Lighting.EnvironmentProfileD</IdLocation>
<IndexLocation>^Lighting.EnvironmentProfileI</IndexLocation>
<StreamLocation>^Lighting.EnvironmentProfileS</StreamLocation>
<Type>%Storage.Persistent</Type>
}

}