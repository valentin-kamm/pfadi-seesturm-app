package ch.seesturm.pfadiseesturm.app

import androidx.annotation.DrawableRes
import androidx.compose.material3.Icon
import androidx.compose.material3.NavigationBar
import androidx.compose.material3.NavigationBarItem
import androidx.compose.material3.Text
import androidx.compose.runtime.Composable
import androidx.compose.ui.Modifier
import androidx.compose.ui.graphics.vector.ImageVector
import androidx.compose.ui.res.vectorResource
import androidx.compose.ui.tooling.preview.Preview
import ch.seesturm.pfadiseesturm.R
import ch.seesturm.pfadiseesturm.ui.theme.PfadiSeesturmTheme
import seesturm.model.AppNavigation
import seesturm.model.AppTab

@Composable
fun SeesturmBottomBar(
    navigation: AppNavigation,
    modifier: Modifier = Modifier
) {

    SeesturmBottomBarContent(
        items = AppTab.all.map { tab ->
            SeesturmBottomBarItem(
                title = tab.title,
                icon = tab.icon,
                iconFilled = tab.iconFilled,
                selected = tab == navigation.selectedTab,
                onClick = { navigation.select(tab) }
            )
        },
        modifier = modifier
    )
}

@Composable
private fun SeesturmBottomBarContent(
    items: List<SeesturmBottomBarItem>,
    modifier: Modifier
) {

    NavigationBar(
        modifier = modifier
    ) {
        items.forEach { item ->
            NavigationBarItem(
                selected = item.selected,
                onClick = item.onClick,
                icon = {
                    Icon(
                        imageVector = ImageVector.vectorResource(if (item.selected) item.iconFilled else item.icon ),
                        contentDescription = item.title
                    )
                },
                label = {
                    Text(item.title)
                }
            )
        }
    }
}

private data class SeesturmBottomBarItem(
    val title: String,
    @DrawableRes val icon: Int,
    @DrawableRes val iconFilled: Int,
    val selected: Boolean,
    val onClick: () -> Unit
)

@get:DrawableRes
private val AppTab.icon: Int
    get() = when (this) {
        AppTab.home -> R.drawable.tent
        AppTab.aktuell -> R.drawable.newspaper
        AppTab.anlaesse -> R.drawable.calendar_dots
        AppTab.mehr -> R.drawable.dots_three_circle
        AppTab.account -> R.drawable.user_circle
    }

@get:DrawableRes
private val AppTab.iconFilled: Int
    get() = when (this) {
        AppTab.home -> R.drawable.tent_fill
        AppTab.aktuell -> R.drawable.newspaper_fill
        AppTab.anlaesse -> R.drawable.calendar_dots_fill
        AppTab.mehr -> R.drawable.dots_three_circle_fill
        AppTab.account -> R.drawable.user_circle_fill
    }

@Preview
@Composable
private fun SeesturmBottomBarPreview() {
    PfadiSeesturmTheme {
        SeesturmBottomBarContent(
            items = listOf(
                SeesturmBottomBarItem(
                    title = "Home",
                    icon = R.drawable.tent,
                    iconFilled = R.drawable.tent_fill,
                    selected = true,
                    onClick = { }
                ),
                SeesturmBottomBarItem(
                    title = "Aktuell",
                    icon = R.drawable.newspaper,
                    iconFilled = R.drawable.newspaper_fill,
                    selected = false,
                    onClick = { }
                ),
                SeesturmBottomBarItem(
                    title = "Anlässe",
                    icon = R.drawable.calendar_dots,
                    iconFilled = R.drawable.calendar_dots_fill,
                    selected = false,
                    onClick = { }
                ),
                SeesturmBottomBarItem(
                    title = "Mehr",
                    icon = R.drawable.dots_three_circle,
                    iconFilled = R.drawable.dots_three_circle_fill,
                    selected = false,
                    onClick = { }
                ),
                SeesturmBottomBarItem(
                    title = "Account",
                    icon = R.drawable.user_circle,
                    iconFilled = R.drawable.user_circle_fill,
                    selected = false,
                    onClick = { }
                )
            ),
            modifier = Modifier
        )
    }
}