package ch.seesturm.pfadiseesturm.app

import android.os.Bundle
import androidx.activity.ComponentActivity
import androidx.activity.compose.setContent
import androidx.activity.enableEdgeToEdge
import androidx.activity.viewModels
import ch.seesturm.pfadiseesturm.ui.theme.PfadiSeesturmTheme

class MainActivity : ComponentActivity() {

    private val navigationHolder: AppNavigationHolder by viewModels()

    override fun onCreate(savedInstanceState: Bundle?) {

        super.onCreate(savedInstanceState)
        enableEdgeToEdge()

        setContent {
            PfadiSeesturmTheme {
                SeesturmAppMain(
                    navigation = navigationHolder.navigation
                )
            }
        }
    }
}