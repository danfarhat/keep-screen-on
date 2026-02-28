[app]
title = Screen Alive - Air Monitor
package.name = screenalive
package.domain = com.screenalive
source.dir = .
source.include_exts = py,png,jpg,kv,atlas,java,xml,gradle,properties
version = 1.0
requirements = python3,kivy,android
orientation = all
fullscreen = 1
android.permissions = INTERNET,WAKE_LOCK,ACCESS_NETWORK_STATE
android.api = 34
android.minapi = 21
android.sdk = 34
android.ndk = 25b
android.arch = armeabi-v7a
[buildozer]
log_level = 2
warn_on_root = 1
