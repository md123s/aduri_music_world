# আদুরী মিউজিক ওয়ার্ল্ড: সেটআপ

## ১. ZEGOCLOUD কনসোল
একটি প্রজেক্ট তৈরি করুন, **AppID** ও **AppSign** কপি করুন এবং **In-app Chat** চালু করুন।

## ২. প্রজেক্ট তৈরি
    flutter create aduri_music_world
    cd aduri_music_world
    flutter pub add zego_uikit_prebuilt_live_streaming zego_uikit_signaling_plugin video_player

প্রজেক্টের `lib` ফোল্ডারটি জিপের `lib` দিয়ে বদলে দিন।

## ৩. অ্যান্ড্রয়েড
`android/app/src/main/AndroidManifest.xml` ফাইলে `<application>` এর উপরে:

    <uses-permission android:name="android.permission.INTERNET"/>
    <uses-permission android:name="android.permission.CAMERA"/>
    <uses-permission android:name="android.permission.RECORD_AUDIO"/>
    <uses-permission android:name="android.permission.ACCESS_NETWORK_STATE"/>

অ্যাপের নাম বাংলায় দেখাতে `<application>` এ লিখুন:

    android:label="আদুরী মিউজিক ওয়ার্ল্ড"

রিলিজ বিল্ডের জন্য `android/app/proguard-rules.pro` ফাইল বানিয়ে লিখুন:

    -keep class **.zego.** { *; }

তারপর অ্যাপের Gradle ফাইলের `release` ব্লকে ফাইলটি যুক্ত করুন।

## ৪. আইওএস
`ios/Runner/Info.plist` ফাইলে:

    <key>CFBundleDisplayName</key>
    <string>আদুরী মিউজিক ওয়ার্ল্ড</string>
    <key>NSCameraUsageDescription</key>
    <string>লাইভ করতে ক্যামেরার অনুমতি দরকার।</string>
    <key>NSMicrophoneUsageDescription</key>
    <string>লাইভ করতে মাইক্রোফোনের অনুমতি দরকার।</string>

`CFBundleDisplayName` আগে থেকে থাকলে শুধু তার মান বদলান।

`ios/Podfile` এর `post_install` অংশে `installer.pods_project.targets.each` লুপের ভেতরে:

    target.build_configurations.each do |config|
      config.build_settings['GCC_PREPROCESSOR_DEFINITIONS'] ||= [
        '$(inherited)', 'PERMISSION_CAMERA=1', 'PERMISSION_MICROPHONE=1']
    end

## ৫. চালানো ও APK বানানো
    flutter run --dart-define=ZEGO_APP_ID=আপনার_আইডি --dart-define=ZEGO_APP_SIGN=আপনার_সাইন
    flutter build apk --dart-define=ZEGO_APP_ID=আপনার_আইডি --dart-define=ZEGO_APP_SIGN=আপনার_সাইন

দুটি ফোনে পরীক্ষা করুন: একটিতে **লাইভ শুরু করুন**, অন্যটিতে একই আইডি দিয়ে **লাইভ দেখুন**।

## প্রকাশের আগে
AppSign অ্যাপের ভেতরে থেকে যায়। আসল ব্যবহারের জন্য নিজের সার্ভার থেকে ZEGOCLOUD টোকেন ব্যবহার করুন।
