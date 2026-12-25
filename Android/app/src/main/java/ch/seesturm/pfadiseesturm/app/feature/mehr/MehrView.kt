package ch.seesturm.pfadiseesturm.app.feature.mehr

import androidx.compose.material3.Button
import androidx.compose.material3.Text
import androidx.compose.runtime.Composable
import androidx.compose.ui.Modifier
import seesturm.model.AppNavigation
import seesturm.model.MehrDestination

@Composable
fun MehrView(
    navigation: AppNavigation,
    modifier: Modifier = Modifier
) {
    Button(
        { navigation.push(MehrDestination.test) }
    ) {
        Text("Mehr Navigieren")
    }
}