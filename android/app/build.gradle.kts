plugins {
    id("com.android.application")
    id("kotlin-android")
    id("com.google.gms.google-services")
}

import java.util.Properties
        import java.io.FileInputStream

// Load key.properties
val keystorePropertiesFile = file("C:\\Users\\tejas\\StudioProjects\\Civic_report\\android\\key.properties")
val keystoreProperties = Properties()
keystoreProperties.load(FileInputStream(keystorePropertiesFile))

android {
    namespace = "com.example.civic_report"
    compileSdk = 34 // Flutter 3.13 compatible
    ndkVersion = "25.2.9519653" // Flutter default, adjust if needed

    defaultConfig {
        applicationId = "com.example.civic_report"
        minSdk = 21
        targetSdk = 34
        versionCode = 1
        versionName = "1.0"
    }

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_11
        targetCompatibility = JavaVersion.VERSION_11
    }

    kotlinOptions {
        jvmTarget = "11"
    }

    signingConfigs {
        create("release") {
            keyAlias = keystoreProperties["keyAlias"] as String
            keyPassword = keystoreProperties["keyPassword"] as String
            storeFile = file(keystoreProperties["storeFile"] as String)
            storePassword = keystoreProperties["storePassword"] as String
        }
    }

    buildTypes {
        getByName("release") {
            signingConfig = signingConfigs.getByName("release")
            isMinifyEnabled = false
            isShrinkResources = false
        }
        getByName("debug") {
            signingConfig = signingConfigs.getByName("debug")
        }
    }
}

flutter {
    source = "../.."
}
