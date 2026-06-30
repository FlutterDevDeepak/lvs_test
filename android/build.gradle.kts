allprojects {
    repositories {
        google()
        mavenCentral()
    }
}

val newBuildDir: Directory =
    rootProject.layout.buildDirectory
        .dir("../../build")
        .get()
rootProject.layout.buildDirectory.value(newBuildDir)

subprojects {
    val newSubprojectBuildDir: Directory = newBuildDir.dir(project.name)
    project.layout.buildDirectory.value(newSubprojectBuildDir)
}

subprojects {
    project.evaluationDependsOn(":app")
}

subprojects {
    fun configureAndroid(project: Project) {
        val android = project.extensions.findByName("android")
        if (android != null) {
            try {
                android.javaClass.methods.firstOrNull { 
                    it.name == "compileSdkVersion" && 
                    it.parameterTypes.size == 1 && 
                    (it.parameterTypes[0] == Int::class.javaPrimitiveType || it.parameterTypes[0] == Integer::class.java)
                }?.invoke(android, 36)
            } catch (e: Exception) {
                // Silent catch for compileSdk overrides
            }
            try {
                android.javaClass.methods.firstOrNull { 
                    (it.name == "buildToolsVersion" || it.name == "setBuildToolsVersion") && 
                    it.parameterTypes.size == 1 && 
                    it.parameterTypes[0] == String::class.java
                }?.invoke(android, "35.0.0")
            } catch (e: Exception) {
                // Silent catch for buildTools overrides
            }
        }
    }

    if (state.executed) {
        configureAndroid(this)
    } else {
        afterEvaluate {
            configureAndroid(this)
        }
    }
}

tasks.register<Delete>("clean") {
    delete(rootProject.layout.buildDirectory)
}
