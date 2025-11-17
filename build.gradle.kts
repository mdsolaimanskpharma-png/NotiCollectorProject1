plugins {
    kotlin("jvm") version "1.9.10" apply false
    id("com.android.application") version "8.1.2" apply false
}

dependencyResolutionManagement {
    repositoriesMode.set(RepositoriesMode.FAIL_ON_PROJECT_REPOS)
    repositories {
        google(); mavenCentral()
    }
}
