import 'package:flutter/material.dart';
import 'package:zego_uikit_prebuilt_live_streaming/zego_uikit_prebuilt_live_streaming.dart';
import 'package:zego_uikit_signaling_plugin/zego_uikit_signaling_plugin.dart';

// Passed at run time with --dart-define, so keys stay out of your code.
const appId = int.fromEnvironment('ZEGO_APP_ID');
const appSign = String.fromEnvironment('ZEGO_APP_SIGN');

class LivePage extends StatelessWidget {
  const LivePage({
    super.key,
    required this.liveId,
    required this.userId,
    required this.userName,
    required this.isHost,
  });

  final String liveId;
  final String userId;
  final String userName;
  final bool isHost;

  @override
  Widget build(BuildContext context) {
    if (appId == 0 || appSign.isEmpty) {
      return Scaffold(
        appBar: AppBar(),
        body: const Center(
            child: Text('ZEGO_APP_ID ও ZEGO_APP_SIGN দিয়ে আবার চালান।')),
      );
    }

    final plugins = [ZegoUIKitSignalingPlugin()]; // co-host requests

    final config = isHost
        ? ZegoUIKitPrebuiltLiveStreamingConfig.host(plugins: plugins)
        : ZegoUIKitPrebuiltLiveStreamingConfig.audience(plugins: plugins);

    config.innerText
      ..startLiveStreamingButton = 'লাইভ শুরু করুন'
      ..noHostOnline = 'হোস্ট এখন অনলাইনে নেই'
      ..endCoHostButton = 'শেষ করুন'
      ..requestCoHostButton = 'যোগ দিতে অনুরোধ করুন'
      ..cancelRequestCoHostButton = 'অনুরোধ বাতিল'
      ..removeCoHostButton = 'কো-হোস্ট থেকে সরান'
      ..inviteCoHostButton = '%0 কে কো-হোস্ট হতে ডাকুন'
      ..removeUserMenuDialogButton = '%0 কে বের করে দিন'
      ..cancelMenuDialogButton = 'বাতিল'
      ..agreeButton = 'রাজি'
      ..disagreeButton = 'রাজি নই'
      ..memberListTitle = 'দর্শক তালিকা'
      ..memberListRoleYou = 'আপনি'
      ..memberListRoleHost = 'হোস্ট'
      ..memberListRoleCoHost = 'কো-হোস্ট'
      ..sendRequestCoHostToast = 'অনুরোধ পাঠানো হয়েছে'
      ..hostRejectCoHostRequestToast = 'হোস্ট অনুরোধ গ্রহণ করেননি'
      ..requestCoHostFailedToast = 'অনুরোধ পাঠানো যায়নি'
      ..inviteCoHostFailedToast = 'আমন্ত্রণ পাঠানো যায়নি'
      ..audienceRejectInvitationToast = '%0 আমন্ত্রণ গ্রহণ করেননি'
      ..userEnter = 'যোগ দিয়েছেন'
      ..userLeave = 'চলে গেছেন'
      ..audioEffectTitle = 'অডিও ইফেক্ট'
      ..beautyEffectTitle = 'বিউটি ইফেক্ট';

    config.confirmDialogInfo = isHost
        ? ZegoLiveStreamingDialogInfo(
            title: 'লাইভ বন্ধ করবেন?',
            message: 'আপনি কি নিশ্চিত?',
            cancelButtonName: 'না',
            confirmButtonName: 'হ্যাঁ, বন্ধ করুন',
          )
        : null;

    return SafeArea(
      child: ZegoUIKitPrebuiltLiveStreaming(
        appID: appId,
        appSign: appSign,
        userID: userId,
        userName: userName,
        liveID: liveId,
        config: config,
      ),
    );
  }
}
