package ch.seesturm.pfadiseesturm.app.navigation

import androidx.compose.material3.Text
import androidx.compose.runtime.Composable
import seesturm.model.AccountDestination
import seesturm.model.AktuellDestination
import seesturm.model.AnlaesseDestination
import seesturm.model.HomeDestination
import seesturm.model.MehrDestination

@Composable
fun HomeRouting(destination: HomeDestination) {

    when (destination) {
        HomeDestination.test -> { Text("Home Test") }
    }
}

@Composable
fun AktuellRouting(destination: AktuellDestination) {

    when (destination) {
        AktuellDestination.test -> { Text("Aktuell Test") }
    }
}

@Composable
fun AnlaesseRouting(destination: AnlaesseDestination) {

    when (destination) {
        AnlaesseDestination.test -> { Text("Anlässe Test") }
    }
}

@Composable
fun MehrRouting(destination: MehrDestination) {

    when (destination) {
        MehrDestination.test -> { Text("Mehr Test") }
    }
}

@Composable
fun AccountRouting(destination: AccountDestination) {

    when (destination) {
        AccountDestination.test -> { Text("Account Test") }
    }
}