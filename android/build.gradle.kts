buildscript {
    repositories {
        google()
        mavenCentral()
    }
    dependencies {
        // ✅ Required for Firebase and Google Services
        classpath("com.google.gms:google-services:4.4.2")
    }
}

allprojects {
    repositories {
        google()
        mavenCentral()
    }
}

// 🔧 Opsional (atur ulang folder build supaya lebih bersih)
val newBuildDir: Directory =
    rootProject.layout.buildDirectory
        .dir("../../build")
        .get()
rootProject.layout.buildDirectory.value(newBuildDir)

subprojects {
    val newSubprojectBuildDir: Directory = newBuildDir.dir(project.name)
    project.layout.buildDirectory.value(newSubprojectBuildDir)
    project.evaluationDependsOn(":app")
}

// 🧹 Task untuk clean project
tasks.register<Delete>("clean") {
    delete(rootProject.layout.buildDirectory)
}
