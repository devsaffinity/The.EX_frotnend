pluginManagement {
    val flutterSdkPath =
        run {
            val properties = java.util.Properties()
            file("local.properties").inputStream().use { properties.load(it) }
            val flutterSdkPath = properties.getProperty("flutter.sdk")
            require(flutterSdkPath != null) { "flutter.sdk not set in local.properties" }
            flutterSdkPath
        }

    includeBuild("$flutterSdkPath/packages/flutter_tools/gradle")

    repositories {
        google()
        maven { url = uri("https://maven-central.storage-download.googleapis.com/maven2/") }
        mavenCentral()
        gradlePluginPortal()
    }
}

plugins {
    id("dev.flutter.flutter-plugin-loader") version "1.0.0"
    id("com.android.application") version "8.9.1" apply false
    // START: FlutterFire Configuration
    id("com.google.gms.google-services") version("4.3.15") apply false
    // END: FlutterFire Configuration
    id("org.jetbrains.kotlin.android") version "2.2.0" apply false
}

// Maven Central is very slow / resets connections on some networks. Route it
// through Google's mirror of Maven Central for every project and every plugin
// (including the buildscript classpath of Flutter plugins such as record_android).
val mavenCentralMirror = "https://maven-central.storage-download.googleapis.com/maven2/"

fun RepositoryHandler.useMavenCentralMirror() {
    all {
        val repo = this
        if (repo is MavenArtifactRepository) {
            val current = repo.url.toString()
            if (current.startsWith("https://repo.maven.apache.org/maven2") ||
                current.startsWith("https://repo1.maven.org/maven2")
            ) {
                repo.setUrl(mavenCentralMirror)
            }
        }
    }
}

gradle.allprojects {
    buildscript.repositories.useMavenCentralMirror()
    repositories.useMavenCentralMirror()
}

include(":app")
