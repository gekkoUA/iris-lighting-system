Class Lighting.Tests Extends %UnitTest.TestCase
{

/// Очищення тестових таблиць перед запуском тестів
Method OnBeforeAllTests() As %Status
{
    Do ##class(Lighting.Scene).%KillExtent()
    Do ##class(Lighting.EnvironmentProfile).%KillExtent()
    Quit $$$OK
}

/// Очищення тестових таблиць після завершення тестів
Method OnAfterAllTests() As %Status
{
    Do ##class(Lighting.Scene).%KillExtent()
    Do ##class(Lighting.EnvironmentProfile).%KillExtent()
    Quit $$$OK
}

/// Перевірка успішного створення об'єкту та роботи Calculated-поля і методів code/expression
Method TestCreateSuccess()
{
    Set env = ##class(Lighting.EnvironmentProfile).%New()
    Set env.Name = "Cyber Night"
    Set env.ProfileCode = "ENV-777"
    Set env.AmbientColor = "#101020"
    Set env.AmbientIntensity = 0.5
    Set scStatus = env.%Save()
    Do $$$AssertStatusOK(scStatus, "EnvironmentProfile saved successfully")

    Set scene = ##class(Lighting.Scene).%New()
    Set scene.Name = "Test Arena"
    Set scene.Width = 1920
    Set scene.Height = 1080
    Set scene.Environment = env
    Do $$$AssertStatusOK(scene.%Save(), "Scene saved successfully")

    Do $$$AssertEquals(scene.GetPixelCount(), 2073600, "Expression method GetPixelCount() is correct")
    Do $$$AssertEquals(scene.AspectRatio, 1.78, "Calculated property AspectRatio is correct")
}

/// Перевірка на обов'язковість заповнення, унікальність та шаблон властивостей
Method TestValidationRules()
{
    // Порушення обов'язковості (не заповнено Required поле Name)
    Set envNoName = ##class(Lighting.EnvironmentProfile).%New()
    Set envNoName.ProfileCode = "ENV-200"
    Do $$$AssertStatusNotOK(envNoName.%Save(), "Cannot save EnvironmentProfile without Required Name")

    // Порушення шаблону PATTERN
    Set envBadPattern = ##class(Lighting.EnvironmentProfile).%New()
    Set envBadPattern.Name = "Invalid Pattern Profile"
    Set envBadPattern.ProfileCode = "BAD-12"
    Do $$$AssertStatusNotOK(envBadPattern.%Save(), "Cannot save ProfileCode that violates PATTERN")

    // Порушення унікальності
    Set envDuplicate = ##class(Lighting.EnvironmentProfile).%New()
    Set envDuplicate.Name = "Duplicate Code Profile"
    Set envDuplicate.ProfileCode = "ENV-777"
    Do $$$AssertStatusNotOK(envDuplicate.%Save(), "Cannot save duplicate ProfileCode (Unique constraint)")
}

/// Перевірка видалення об'єкту, в якому є відношення
Method TestDeleteWithRelation()
{
    Set env = ##class(Lighting.EnvironmentProfile).ProfileCodeIdxOpen("ENV-777")
    Do $$$AssertTrue($IsObject(env), "Profile ENV-777 exists and has linked Scene")

    // Спроба видалити профіль, до якого прив'язана сцена, має повернути помилку
    Set delStatus = ##class(Lighting.EnvironmentProfile).%DeleteId(env.%Id())
    Do $$$AssertStatusNotOK(delStatus, "Cannot delete EnvironmentProfile while it has linked Scenes")
}

/// Перевірка видалення об'єкту без відношення
Method TestDeleteWithoutRelation()
{
    Set freeEnv = ##class(Lighting.EnvironmentProfile).%New()
    Set freeEnv.Name = "Temporary Empty Profile"
    Set freeEnv.ProfileCode = "ENV-999"
    Do $$$AssertStatusOK(freeEnv.%Save(), "Standalone EnvironmentProfile saved")

    Set id = freeEnv.%Id()
    Set delStatus = ##class(Lighting.EnvironmentProfile).%DeleteId(id)
    Do $$$AssertStatusOK(delStatus, "Standalone EnvironmentProfile without relations deleted successfully")
}

}