import 'dart:math';
import 'package:flutter/material.dart';
import 'package:zego_uikit_prebuilt_call/zego_uikit_prebuilt_call.dart';
import 'package:zego_uikit_signaling_plugin/zego_uikit_signaling_plugin.dart';

class CallScreen extends StatelessWidget {
  final String callID;
  final String userID = 'User_${Random().nextInt(1000000)}';

  CallScreen({super.key, required this.callID});

  @override
  Widget build(BuildContext context) {
    return ZegoUIKitPrebuiltCall(
      appID: 1473994659,
      appSign: 'a0a91905cd3e0eb4d785622552fcf90ab7d01efb8c97ff54423c3d7f003aaa46',
      callID: callID,
      userID: userID,
      userName: userID,
      config: ZegoUIKitPrebuiltCallConfig.oneOnOneVideoCall(),
    );
  }
}
