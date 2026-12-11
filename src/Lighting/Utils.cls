Class Lighting.Utils
{

/// Генерація HEX-кольору формату #RRGGBB
ClassMethod GenHexColor() As %String
{
    Set colors = $ListBuild("#FF2A85", "#00F0FF", "#A5C8FF", "#FFD966", "#1A1B3A", "#8FA4B8")
    Quit $List(colors, $Random($ListLength(colors)) + 1)
}

/// Генерація унікального коду профілю за шаблоном ENV-NNN
ClassMethod GenProfileCode() As %String
{
    Set num = $Random(900) + 100
    Quit "ENV-" _ num
}

}