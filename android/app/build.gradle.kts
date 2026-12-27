plugins {
    id("com.android.application")
    id("dev.flutter.flutter-gradle-plugin")
}

// CI passes the signing values as environment variables so no password ever
// has to be written into a Gradle properties file. Local builds can still use
// -PCRYPT_... Gradle properties.
fun signingValue(name: String): String? =
    (System.getenv(name) ?: project.findProperty(name)?.toString())
        ?.takeIf { it.isNotBlank() }

val releaseKeystoreFile = signingValue("CRYPT_KEYSTORE_FILE")
val releaseKeystorePassword = signingValue("CRYPT_KEYSTORE_PASSWORD")
val releaseKeyAlias = signingValue("CRYPT_KEY_ALIAS")
val releaseKeyPassword = signingValue("CRYPT_KEY_PASSWORD")

android {
    namespace = "com.khas.crypt"
    compileSdk = flutter.compileSdkVersion
    ndkVersion = flutter.ndkVersion

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_17
        targetCompatibility = JavaVersion.VERSION_17
    }

    defaultConfig {
        applicationId = "com.khas.crypt"
        minSdk = flutter.minSdkVersion
        targetSdk = flutter.targetSdkVersion
        versionCode = flutter.versionCode
        versionName = flutter.versionName
    }

    signingConfigs {
        create("release") {
            if (releaseKeystoreFile != null &&
                releaseKeystorePassword != null &&
                releaseKeyAlias != null &&
                releaseKeyPassword != null
            ) {
                storeFile = file(releaseKeystoreFile!!)
                storePassword = releaseKeystorePassword
                keyAlias = releaseKeyAlias
                keyPassword = releaseKeyPassword
            }
        }
    }

    buildTypes {
        release {
            signingConfig = signingConfigs.getByName("release")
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