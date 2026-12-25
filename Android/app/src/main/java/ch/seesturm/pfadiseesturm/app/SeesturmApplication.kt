package ch.seesturm.pfadiseesturm.app

import android.app.Application
import seesturm.model.AppContainer
import skip.foundation.ProcessInfo

class SeesturmApplication: Application() {

    companion object {
        lateinit var appContainer: AppContainer
            private set
    }

    override fun onCreate() {
        super.onCreate()

        // needed for skip to work (import model library)
        System.loadLibrary("SeesturmModel")
        ProcessInfo.launch(context = this)

        // initialize dependency injection
        appContainer = AppContainer()
    }
}