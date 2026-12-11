Class Lighting.LightSettings Extends (%SerialObject, %Populate)
{

Property CastShadows As %Boolean;
Property ShadowSoftness As %Float(POPSPEC = "Float(0,1,2)");
Property Falloff As %String(POPSPEC = "ValueList("",Linear,InverseSquare"")");

Storage Default
{
<Data name="LightSettingsState">
<Value name="1">
<Value>CastShadows</Value>
</Value>
<Value name="2">
<Value>ShadowSoftness</Value>
</Value>
<Value name="3">
<Value>Falloff</Value>
</Value>
</Data>
<State>LightSettingsState</State>
<StreamLocation>^Lighting.LightSettingsS</StreamLocation>
<Type>%Storage.Serial</Type>
}

}