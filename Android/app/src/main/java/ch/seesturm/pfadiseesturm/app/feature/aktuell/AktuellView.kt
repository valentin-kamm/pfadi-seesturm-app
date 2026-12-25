package ch.seesturm.pfadiseesturm.app.feature.aktuell

import androidx.compose.material3.Button
import androidx.compose.material3.Text
import androidx.compose.runtime.Composable
import androidx.compose.ui.Modifier
import seesturm.model.AktuellDestination
import seesturm.model.AppNavigation

@Composable
fun AktuellView(
    navigation: AppNavigation,
    modifier: Modifier = Modifier
) {
    Button(
        { navigation.push(AktuellDestination.test) }
    ) {
        Text("Aktuell Navigieren")
    }
}