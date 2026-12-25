package ch.seesturm.pfadiseesturm.app.feature.home

import androidx.compose.material3.Button
import androidx.compose.material3.Text
import androidx.compose.runtime.Composable
import androidx.compose.ui.Modifier
import seesturm.model.AppNavigation
import seesturm.model.HomeDestination

@Composable
fun HomeView(
    navigation: AppNavigation,
    modifier: Modifier = Modifier
) {
    Button(
        { navigation.push(HomeDestination.test) }
    ) {
        Text("Home Navigieren")
    }
}