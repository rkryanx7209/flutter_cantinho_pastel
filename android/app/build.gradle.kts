plugins {
    id("com.android.application")
    // The Flutter Gradle Plugin must be applied after the Android and Kotlin Gradle plugins.
    id("dev.flutter.flutter-gradle-plugin")
    // 1. LINHA DO FIREBASE ADICIONADA AQUI:
    id("com.google.gms.google-services")
}

android {
    // ID corrigido para bater com o que você colocou no Firebase
    namespace = "com.seuapp.cantinho_pastel"
    compileSdk = flutter.compileSdkVersion
    ndkVersion = flutter.ndkVersion

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_17
        targetCompatibility = JavaVersion.VERSION_17
    }

    defaultConfig {
        // ID corrigido aqui também para o Firebase reconhecer seu app
        applicationId = "com.seuapp.cantinho_pastel"
        
        minSdk = flutter.minSdkVersion
        targetSdk = flutter.targetSdkVersion
        versionCode = flutter.versionCode
        versionName = flutter.versionName
    }

    buildTypes {
        release {
            signingConfig = signingConfigs.getByName("debug")
        }
    }
}

kotlin {
    compilerOptions {
        jvmTarget = org.jetbrains.kotlin.gradle.dsl.JvmTarget.JVM_17
    }
}

flutter {
    source = "../.."
}

// 2. BLOCO DE DEPENDÊNCIAS DO FIREBASE ADICIONADO AQUI NO FINAL:
dependencies {
    implementation(platform("com.google.firebase:firebase-bom:34.14.0"))
}