Class Lighting.Shader Extends (%Persistent, %Populate)
{

/// Назва шейдера освітлення
Property ShaderName As %String(POPSPEC = "Product()") [ Required ];

/// Символьний потік для зберігання вихідного коду шейдера
Property SourceCode As %Stream.GlobalCharacter;

/// Метод-запит для отримання списку всіх шейдерів
Query GetAllShaders() As %SQLQuery(CONTAINID = 1) [ SqlProc ]
{
    SELECT %ID, ShaderName
    FROM Lighting.Shader
    ORDER BY ShaderName
}

Storage Default
{
<Data name="ShaderDefaultData">
<Value name="1">
<Value>%%CLASSNAME</Value>
</Value>
<Value name="2">
<Value>ShaderName</Value>
</Value>
<Value name="3">
<Value>SourceCode</Value>
</Value>
</Data>
<DataLocation>^Lighting.ShaderD</DataLocation>
<DefaultData>ShaderDefaultData</DefaultData>
<IdLocation>^Lighting.ShaderD</IdLocation>
<IndexLocation>^Lighting.ShaderI</IndexLocation>
<StreamLocation>^Lighting.ShaderS</StreamLocation>
<Type>%Storage.Persistent</Type>
}

}