package ch.seesturm.pfadiseesturm.app.feature.account

import androidx.compose.material3.Button
import androidx.compose.material3.Text
import androidx.compose.runtime.Composable
import androidx.compose.ui.Modifier
import seesturm.model.AccountDestination
import seesturm.model.AppNavigation

@Composable
fun AccountView(
    navigation: AppNavigation,
    modifier: Modifier = Modifier
) {
    Button(
        { navigation.push(AccountDestination.test) }
    ) {
        Text("Account Navigieren")
    }
}