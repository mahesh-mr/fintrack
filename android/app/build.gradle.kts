plugins {
    id("com.android.application")
  
    id("kotlin-android")
    id("dev.flutter.flutter-gradle-plugin")
}

android {
    namespace = "com.example.fintrack"
    compileSdk = 36
    ndkVersion = "28.2.13676358"

    compileOptions {
        isCoreLibraryDesugaringEnabled = true
        sourceCompatibility = JavaVersion.VERSION_17
        targetCompatibility = JavaVersion.VERSION_17
    }

    defaultConfig {
        applicationId = "com.example.fintrack"
        minSdk = 26
        targetSdk = 36
        versionCode = flutter.versionCode
        versionName = flutter.versionName
        ndk {
        // Add 16KB page size support
        abiFilters.addAll(listOf("arm64-v8a", "armeabi-v7a", "x86", "x86_64"))
        }
    }

    buildTypes {
        release {
            signingConfig = signingConfigs.getByName("debug")
          // Enable code shrinking and resource optimization
            isMinifyEnabled = true
            isShrinkResources = true
            ndk {
                debugSymbolLevel = "SYMBOL_TABLE"
            }
        }
        debug {
            signingConfig = signingConfigs.getByName("debug")
            
            ndk {
                // Keep full symbols for debugging
                debugSymbolLevel = "FULL"
            }
        }
    }
    flavorDimensions += "env"
    productFlavors {
       create("staging") {
        dimension = "env"
        // 👇 EXACTLY match Firebase package name. 
        applicationId = "com.zyromate.denco_mobile.staging"
        versionNameSuffix = "-staging"
    }
      create("developer") {
        dimension = "env"
        // 👇 EXACTLY match Firebase package name. 
        applicationId = "com.zyromate.denco_mobile.developer"
        versionNameSuffix = "-developer"
    }
      create("demo") {
        dimension = "env"
        // 👇 EXACTLY match Firebase package name. 
        applicationId = "com.zyromate.denco_mobile.tester"
        versionNameSuffix = "-demo"
    }
    
    create("production") {
        dimension = "env"
        applicationId = "com.zyromate.denco_mobile"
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

dependencies {
    coreLibraryDesugaring("com.android.tools:desugar_jdk_libs:2.1.4")
}
