package ch.seesturm.pfadiseesturm.app

import androidx.compose.animation.ContentTransform
import androidx.compose.animation.core.tween
import androidx.compose.animation.slideInHorizontally
import androidx.compose.animation.slideOutHorizontally
import androidx.compose.animation.togetherWith
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.padding
import androidx.compose.material3.Scaffold
import androidx.compose.runtime.Composable
import androidx.compose.runtime.key
import androidx.compose.ui.Modifier
import androidx.lifecycle.viewmodel.navigation3.rememberViewModelStoreNavEntryDecorator
import androidx.navigation3.runtime.NavEntry
import androidx.navigation3.runtime.rememberDecoratedNavEntries
import androidx.navigation3.runtime.rememberSaveableStateHolderNavEntryDecorator
import androidx.navigation3.ui.NavDisplay
import ch.seesturm.pfadiseesturm.app.feature.account.AccountView
import ch.seesturm.pfadiseesturm.app.feature.aktuell.AktuellView
import ch.seesturm.pfadiseesturm.app.feature.anlaesse.AnlaesseView
import ch.seesturm.pfadiseesturm.app.feature.home.HomeView
import ch.seesturm.pfadiseesturm.app.feature.mehr.MehrView
import ch.seesturm.pfadiseesturm.app.navigation.AccountRouting
import ch.seesturm.pfadiseesturm.app.navigation.AktuellRouting
import ch.seesturm.pfadiseesturm.app.navigation.AnlaesseRouting
import ch.seesturm.pfadiseesturm.app.navigation.HomeRouting
import ch.seesturm.pfadiseesturm.app.navigation.MehrRouting
import seesturm.model.AppNavigation
import seesturm.model.AppTab

@Composable
fun SeesturmAppMain(
    navigation: AppNavigation,
    modifier: Modifier = Modifier
) {

    Scaffold(
        modifier = modifier,
        bottomBar = {
            SeesturmBottomBar(
                navigation = navigation,
                modifier = Modifier.fillMaxWidth()
            )
        }
    ) { innerPadding ->

        val entries = rememberVisibleEntries(navigation = navigation)
        key(navigation.selectedTab) {
            NavDisplay(
                entries = entries,
                onBack = { navigation.goBack() },
                modifier = Modifier.padding(innerPadding),
                transitionSpec = { slideInFromRight() },
                popTransitionSpec = { slideOutToRight() },
                predictivePopTransitionSpec = { slideOutToRight() }
            )
        }
    }
}

@Composable
private fun rememberVisibleEntries(
    navigation: AppNavigation
): List<NavEntry<StackKey>> {

    val home = rememberTabEntries(
        tab = AppTab.home,
        path = navigation.homePath,
        key = { it.key },
        root = {
            HomeView(
                navigation = navigation
            )
        },
        screen = { HomeRouting(destination = it) }
    )
    val aktuell = rememberTabEntries(
        tab = AppTab.aktuell,
        path = navigation.aktuellPath,
        key = { it.key },
        root = {
            AktuellView(
                navigation = navigation
            )
        },
        screen = { AktuellRouting(destination = it) }
    )
    val anlaesse = rememberTabEntries(
        tab = AppTab.anlaesse,
        path = navigation.anlaessePath,
        key = { it.key },
        root = {
            AnlaesseView(
                navigation = navigation
            )
        },
        screen = { AnlaesseRouting(destination = it) }
    )
    val mehr = rememberTabEntries(
        tab = AppTab.mehr,
        path = navigation.mehrPath,
        key = { it.key },
        root = {
            MehrView(
                navigation = navigation
            )
        },
        screen = { MehrRouting(destination = it) }
    )
    val account = rememberTabEntries(
        tab = AppTab.account,
        path = navigation.accountPath,
        key = { it.key },
        root = {
            AccountView(
                navigation = navigation
            )
        },
        screen = { AccountRouting(destination = it) }
    )

    return when (navigation.selectedTab) {
        AppTab.home -> home
        AppTab.aktuell -> home + aktuell
        AppTab.anlaesse -> home + anlaesse
        AppTab.mehr -> home + mehr
        AppTab.account -> home + account
    }
}

@Composable
private fun <D: Any>rememberTabEntries(
    tab: AppTab,
    path: List<D>,
    key: (D) -> String,
    root: @Composable () -> Unit,
    screen: @Composable (D) -> Unit
): List<NavEntry<StackKey>> {

    val backStack = listOf(
        StackKey(
            id = tab.key,
            content = root
        )
    ) + path.mapIndexed { index, destination ->
        StackKey(
            id = "${index + 1}/${key(destination)}",
            content = { screen(destination) }
        )
    }

    return rememberDecoratedNavEntries(
        backStack = backStack,
        entryDecorators = listOf(
            rememberSaveableStateHolderNavEntryDecorator(),
            rememberViewModelStoreNavEntryDecorator()
        ),
        entryProvider = { stackKey ->
            NavEntry(
                key = stackKey,
                contentKey = stackKey.id,
                content = {
                    it.content()
                }
            )
        }
    )
}

private class StackKey(
    val id: String,
    val content: @Composable () -> Unit
) {

    override fun equals(other: Any?): Boolean {
        return other is StackKey && other.id == id
    }

    override fun hashCode(): Int {
        return id.hashCode()
    }
}

private fun slideInFromRight(): ContentTransform {
    return slideInHorizontally(
        initialOffsetX = { it },
        animationSpec = tween(300)
    ) togetherWith slideOutHorizontally(
        targetOffsetX = { -it },
        animationSpec = tween(300)
    )
}

private fun slideOutToRight(): ContentTransform {
    return slideInHorizontally(
        initialOffsetX = { -it },
        animationSpec = tween(300)
    ) togetherWith slideOutHorizontally(
        targetOffsetX = { it },
        animationSpec = tween(300)
    )
}