Class Lighting.LightSource Extends (%Persistent, %Populate) [ Abstract ]
{

Parameter INTENSITYSCALE = 1.25;
Property Name As %String(POPSPEC = "FirstName()") [ Required ];
Property Color As %String(POPSPEC = "##class(Lighting.Utils).GenHexColor()");
Property BaseIntensity As %Float(POPSPEC = "Float(1.0,15.0,1)");
Property IsEnabled As %Boolean;
Property Settings As Lighting.LightSettings;
Property CustomParameters As array Of %Float(POPSPEC = "Float(0.1,5.0,2):2:Syllable()");
Property EffectiveIntensity As %Float [ Calculated ];
Relationship Scene As Lighting.Scene [ Cardinality = parent, Inverse = Lights ];
Method EffectiveIntensityGet() As %Float [ CodeMode = expression ]
{
..BaseIntensity * ..#INTENSITYSCALE
}

/// Метод-запит типу %Query для виведення масиву CustomParameters усіх джерел світла сцени
Query GetCustomParams(SceneID As %Integer) As %Query(ROWSPEC = "LightName:%String,ParamKey:%String,ParamValue:%Float") [ SqlProc ]
{
}

ClassMethod GetCustomParamsExecute(ByRef qHandle As %Binary, SceneID As %Integer) As %Status
{
    Set sc = ##class(Lighting.Scene).%OpenId(SceneID)
    If '$IsObject(sc) Quit $$$ERROR(5001, "Scene not found")

    Set rows = ""
    For i = 1:1:sc.Lights.Count() {
        Set light = sc.Lights.GetAt(i)
        Set key = ""
        For {
            Set val = light.CustomParameters.GetNext(.key)
            Quit:key=""
            Set $List(rows, *+1) = $ListBuild(light.Name, key, val)
        }
    }
    Set qHandle = $ListBuild(rows, 1)
    Quit $$$OK
}

ClassMethod GetCustomParamsFetch(ByRef qHandle As %Binary, ByRef Row As %List, ByRef AtEnd As %Integer = 0) As %Status [ PlaceAfter = GetCustomParamsExecute ]
{
    Set rows = $List(qHandle, 1)
    Set idx = $List(qHandle, 2)

    If idx > $ListLength(rows) {
        Set Row = ""
        Set AtEnd = 1
        Quit $$$OK
    }

    Set Row = $List(rows, idx)
    Set $List(qHandle, 2) = idx + 1
    Set AtEnd = 0
    Quit $$$OK
}

ClassMethod GetCustomParamsClose(ByRef qHandle As %Binary) As %Status [ PlaceAfter = GetCustomParamsExecute ]
{
    Set qHandle = ""
    Quit $$$OK
}

Storage Default
{
<Data name="CustomParameters">
<Attribute>CustomParameters</Attribute>
<Structure>subnode</Structure>
<Subscript>"CustomParameters"</Subscript>
</Data>
<Data name="LightSourceDefaultData">
<Value name="1">
<Value>%%CLASSNAME</Value>
</Value>
<Value name="2">
<Value>Name</Value>
</Value>
<Value name="3">
<Value>Color</Value>
</Value>
<Value name="4">
<Value>BaseIntensity</Value>
</Value>
<Value name="5">
<Value>IsEnabled</Value>
</Value>
<Value name="6">
<Value>Settings</Value>
</Value>
</Data>
<DataLocation>{%%PARENT}("Lights")</DataLocation>
<DefaultData>LightSourceDefaultData</DefaultData>
<IdLocation>^Lighting.SceneC("Lights")</IdLocation>
<IndexLocation>^Lighting.LightSourceI</IndexLocation>
<StreamLocation>^Lighting.LightSourceS</StreamLocation>
<Type>%Storage.Persistent</Type>
}

}