import com.android.build.gradle.AppExtension

val android = project.extensions.getByType(AppExtension::class.java)

android.apply {
    flavorDimensions("flavor-type")

    productFlavors {
        create("coop") {
            dimension = "flavor-type"
            applicationId = "com.groceryapp.coopshop"
            resValue(type = "string", name = "app_name", value = "Coop Shop")
        }
        create("willys") {
            dimension = "flavor-type"
            applicationId = "com.groceryapp.willysshop"
            resValue(type = "string", name = "app_name", value = "Willys Shop")
        }
    }
}