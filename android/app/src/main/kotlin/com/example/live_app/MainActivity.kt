package com.example.live_app

import android.os.Bundle
import com.tencent.effect.tencent_effect_flutter.XmagicProcesserFactory
import com.tencent.trtcplugin.TRTCCloudPlugin
import io.flutter.embedding.android.FlutterActivity

class MainActivity : FlutterActivity() {

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)

        TRTCCloudPlugin.register(XmagicProcesserFactory())
    }
}
