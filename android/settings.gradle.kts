pluginManagement {
    val localPropertiesFile = file("local.properties")
    if (localPropertiesFile.exists()) {
        val utf8 = localPropertiesFile.readText(Charsets.UTF_8)
        if (utf8.contains('\u2019')) {
            localPropertiesFile.writeText(
                utf8.replace("\u2019", "\\u2019"),
                Charsets.ISO_8859_1,
            )
        }
    }

    val flutterSdkPath =
        run {
            val symlinkSdk = file("flutter-sdk")
            if (symlinkSdk.exists()) {
                return@run symlinkSdk.absolutePath
            }
            val properties = java.util.Properties()
            localPropertiesFile.inputStream().use { properties.load(it) }
            val path = properties.getProperty("flutter.sdk")
            require(path != null) { "flutter.sdk not set in local.properties" }
            path
        }

    includeBuild("$flutterSdkPath/packages/flutter_tools/gradle")

    repositories {
        google()
        mavenCentral()
        gradlePluginPortal()
    }
}

plugins {
    id("dev.flutter.flutter-plugin-loader") version "1.0.0"
    id("com.android.application") version "8.11.1" apply false
    // START: FlutterFire Configuration
    id("com.google.gms.google-services") version "4.4.2" apply false
    // END: FlutterFire Configuration
    id("org.jetbrains.kotlin.android") version "2.2.20" apply false
}

include(":app")
