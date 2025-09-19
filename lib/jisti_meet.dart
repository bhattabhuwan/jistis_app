import 'package:flutter/material.dart';
import 'package:jitsi_meet_flutter_sdk/jitsi_meet_flutter_sdk.dart';

class JitsiDemoPage extends StatelessWidget {
  const JitsiDemoPage({super.key});

  void joinMeeting() async {
    var options = JitsiMeetConferenceOptions(
      serverURL: "https://meet.jit.si",
      room: "jitsiIsAwesomeWithFlutter",
      configOverrides: {
        "startWithAudioMuted": false,
        "startWithVideoMuted": false,
        "subject": "Jitsi Demo with Flutter",
      },
      featureFlags: {
        "chat.enabled": true,
        "invite.enabled": false,
        "raise-hand.enabled": false,
      },
      userInfo: JitsiMeetUserInfo(
        displayName: "Flutter Demo User",
        email: "demo@example.com",
      ),
    );

    JitsiMeet().join(options);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Jitsi Demo")),
      body: Center(
        child: ElevatedButton(
          onPressed: joinMeeting,
          child: const Text("Join Demo Meeting"),
        ),
      ),
    );
  }
}
