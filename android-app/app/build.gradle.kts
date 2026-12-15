plugins {
    id("com.android.application")
    id("org.jetbrains.kotlin.android")
}
android {
    namespace = "com.dpcr.agnesvideo"
    compileSdk = 35
    defaultConfig {
        applicationId = "com.dpcr.agnesvideo"
        minSdk = 24
        targetSdk = 35
        versionCode = 2
        versionName = "1.1"
        buildConfigField("String", "AGNES_BASE_URL", "\"http://127.0.0.1:8765\"")
    }
    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_17
        targetCompatibility = JavaVersion.VERSION_17
    }
    kotlinOptions {
        jvmTarget = "17"
    }
    buildFeatures { buildConfig = true }
}
