package ch.seesturm.pfadiseesturm.app.feature.anlaesse

import androidx.compose.material3.Button
import androidx.compose.material3.Text
import androidx.compose.runtime.Composable
import androidx.compose.ui.Modifier
import seesturm.model.AnlaesseDestination
import seesturm.model.AppNavigation

@Composable
fun AnlaesseView(
    navigation: AppNavigation,
    modifier: Modifier = Modifier
) {
    Button(
        { navigation.push(AnlaesseDestination.test) }
    ) {
        Text("Anlässe Navigieren")
    }
}