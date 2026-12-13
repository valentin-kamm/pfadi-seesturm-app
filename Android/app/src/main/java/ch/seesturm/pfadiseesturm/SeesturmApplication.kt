package ch.seesturm.pfadiseesturm

import android.app.Application

class SeesturmApplication: Application() {

    override fun onCreate() {
        super.onCreate()

        // needed for skip to work (import model library)
        System.loadLibrary("TravelPostersModel")
        skip.foundation.ProcessInfo.launch(context = this)
    }
}