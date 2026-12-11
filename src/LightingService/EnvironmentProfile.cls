Class LightingService.EnvironmentProfile Extends (%RegisteredObject, %XML.Adaptor) [ ProcedureBlock ]
{

Parameter ELEMENTQUALIFIED = 1;

Parameter NAMESPACE = "http://apeps.kpi.ua";

Parameter XMLNAME = "EnvironmentProfile";

Parameter XMLSEQUENCE = 1;

Property Name As %String(MAXLEN = "", XMLNAME = "Name");

Property ProfileCode As %String(MAXLEN = "", XMLNAME = "ProfileCode");

Property AmbientColor As %String(MAXLEN = "", XMLNAME = "AmbientColor");

Property AmbientIntensity As %Float(XMLNAME = "AmbientIntensity");

}