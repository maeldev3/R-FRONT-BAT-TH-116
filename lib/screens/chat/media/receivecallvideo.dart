// import 'package:flutter/material.dart';
// import 'package:flutter_webrtc/flutter_webrtc.dart';
// import 'package:pusher_channels_flutter/pusher_channels_flutter.dart';

// class Receivecallvideo extends StatefulWidget {
//   final bool isCaller;
//   final String userId;
//   final String peerId;

//   const Receivecallvideo(
//       {super.key,
//       required this.isCaller,
//       required this.userId,
//       required this.peerId});

//   @override
//   _VideoCallScreenState createState() => _VideoCallScreenState();
// }

// class _VideoCallScreenState extends State<Receivecallvideo> {
//   late PusherChannelsFlutter pusher;
//   RTCPeerConnection? _peerConnection;
//   MediaStream? _localStream;
//   final _localRenderer = RTCVideoRenderer();
//   final _remoteRenderer = RTCVideoRenderer();

//   @override
//   void initState() {
//     super.initState();
//     _initRenderers();
//     _setupPusher();
//     _createPeerConnection().then((_) {
//       if (widget.isCaller) {
//         _makeOffer();
//       }
//     });
//   }

//   @override
//   void dispose() {
//     _localRenderer.dispose();
//     _remoteRenderer.dispose();
//     _peerConnection?.close();
//     pusher = PusherChannelsFlutter.getInstance();

//     if (_localRenderer != null) {
//       _localRenderer.dispose();
//     }
//     navigator.mediaDevices.ondevicechange = null;
//     super.dispose();
//   }

//   Future<void> _initRenderers() async {
//     await _localRenderer.initialize();

//     await _localRenderer.initialize();
//     if (mounted) {
//       setState(() async {
//         await _remoteRenderer.initialize();
//       });
//     }
//   }

//   Future<void> _setupPusher() async {
//     pusher = PusherChannelsFlutter();
//     await pusher.init(
//       apiKey: "your_pusher_key",
//       cluster: "your_cluster",
//       onEvent: (event) async {
//         Map<String, dynamic> data = event.data;
//         if (data["type"] == "offer") {
//           await _peerConnection?.setRemoteDescription(
//               RTCSessionDescription(data["sdp"], data["type"]));
//           _makeAnswer();
//         } else if (data["type"] == "answer") {
//           await _peerConnection?.setRemoteDescription(
//               RTCSessionDescription(data["sdp"], data["type"]));
//         } else if (data["type"] == "candidate") {
//           RTCIceCandidate candidate = RTCIceCandidate(
//               data["candidate"], data["sdpMid"], data["sdpMLineIndex"]);
//           await _peerConnection?.addCandidate(candidate);
//         }
//       },
//     );
//     await pusher.subscribe(channelName: "immatriculations.1");
//   }

//   Future<void> _createPeerConnection() async {
//     _peerConnection = await createPeerConnection({
//       "iceServers": [
//         {"urls": "stun:stun.l.google.com:19302"}
//       ]
//     }, {});
//     _localStream = await navigator.mediaDevices
//         .getUserMedia({"video": true, "audio": true});
//     _localRenderer.srcObject = _localStream;
//     _localStream?.getTracks().forEach((track) {
//       _peerConnection?.addTrack(track, _localStream!);
//     });
//     _peerConnection?.onTrack = (event) {
//       setState(() {
//         _remoteRenderer.srcObject = event.streams[0];
//       });
//     };
//   }

//   Future<void> _makeOffer() async {
//     RTCSessionDescription offer = await _peerConnection!.createOffer();
//     await _peerConnection!.setLocalDescription(offer);
//     _sendSignal("offer", offer);
//   }

//   Future<void> _makeAnswer() async {
//     RTCSessionDescription answer = await _peerConnection!.createAnswer();
//     await _peerConnection!.setLocalDescription(answer);
//     _sendSignal("answer", answer);
//   }

//   Future<void> _sendSignal(
//       String type, RTCSessionDescription description) async {
//     // await pusher.trigger(
//     //   "private-call-${widget.peerId}", // Nom du canal sans clé "channelName"
//     //   "client-webrtc-signal",
//     //   {"type": type, "sdp": description.sdp},
//     // );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//           title: Text(
//               widget.isCaller ? "Calling ${widget.peerId}" : "Incoming Call")),
//       body: Column(
//         children: [
//           Expanded(child: RTCVideoView(_localRenderer, mirror: true)),
//           Expanded(child: RTCVideoView(_remoteRenderer)),
//           Row(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: [
//               FloatingActionButton(
//                 onPressed: () => _peerConnection?.close(),
//                 backgroundColor: Colors.red,
//                 child: Icon(Icons.call_end),
//               ),
//             ],
//           ),
//         ],
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:flutter_webrtc/flutter_webrtc.dart';
import 'package:pusher_channels_flutter/pusher_channels_flutter.dart';

class ReceiveCallVideo extends StatefulWidget {
  final bool isCaller;
  final String userId;
  final String peerId;

  const ReceiveCallVideo(
      {super.key,
      required this.isCaller,
      required this.userId,
      required this.peerId});

  @override
  _VideoCallScreenState createState() => _VideoCallScreenState();
}

class _VideoCallScreenState extends State<ReceiveCallVideo> {
  late PusherChannelsFlutter pusher;
  RTCPeerConnection? _peerConnection;
  MediaStream? _localStream;
  MediaStream? _remoteStream;
  final _localRenderer = RTCVideoRenderer();
  final _remoteRenderer = RTCVideoRenderer();
  bool isVideoEnabled = true;

  @override
  void initState() {
    super.initState();
    _initRenderers();
    _setupPusher();
    _createPeerConnection().then((_) {
      if (widget.isCaller) {
        _makeOffer();
      }
    });
  }

  @override
  void dispose() {
    _localRenderer.dispose();
    _remoteRenderer.dispose();
    _peerConnection?.close();
    pusher = PusherChannelsFlutter.getInstance();

    super.dispose();
  }

  Future<void> _initRenderers() async {
    await _localRenderer.initialize();
    await _remoteRenderer.initialize();
    if (mounted) {
      setState(() {});
    }
  }

  Future<void> _setupPusher() async {
    pusher = PusherChannelsFlutter();
    await pusher.init(
      apiKey: "your_pusher_key",
      cluster: "your_cluster",
      onEvent: (event) async {
        Map<String, dynamic> data = event.data;
        if (data["type"] == "offer") {
          await _peerConnection?.setRemoteDescription(
              RTCSessionDescription(data["sdp"], data["type"]));
          _makeAnswer();
        } else if (data["type"] == "answer") {
          await _peerConnection?.setRemoteDescription(
              RTCSessionDescription(data["sdp"], data["type"]));
        } else if (data["type"] == "candidate") {
          RTCIceCandidate candidate = RTCIceCandidate(
              data["candidate"], data["sdpMid"], data["sdpMLineIndex"]);
          await _peerConnection?.addCandidate(candidate);
        }
      },
    );
    await pusher.subscribe(channelName: "immatriculations.1");
  }

  Future<void> _createPeerConnection() async {
    _peerConnection = await createPeerConnection({
      "iceServers": [
        {"urls": "stun:stun.l.google.com:19302"}
      ]
    }, {});

    _localStream = await navigator.mediaDevices
        .getUserMedia({"video": true, "audio": true});
    _localRenderer.srcObject = _localStream;
    _localStream?.getTracks().forEach((track) {
      _peerConnection?.addTrack(track, _localStream!);
    });

    _peerConnection?.onTrack = (event) {
      setState(() {
        _remoteRenderer.srcObject = event.streams[0];
      });
    };
  }

  Future<void> _makeOffer() async {
    RTCSessionDescription offer = await _peerConnection!.createOffer();
    await _peerConnection!.setLocalDescription(offer);
    _sendSignal("offer", offer);
  }

  Future<void> _makeAnswer() async {
    RTCSessionDescription answer = await _peerConnection!.createAnswer();
    await _peerConnection!.setLocalDescription(answer);
    _sendSignal("answer", answer);
  }

  Future<void> _sendSignal(
      String type, RTCSessionDescription description) async {
    // await pusher.trigger(
    //   "private-call-${widget.peerId}", // Nom du canal sans clé "channelName"
    //   "client-webrtc-signal",
    //   {"type": type, "sdp": description.sdp},
    // );
  }

  void _toggleVideo() {
    setState(() {
      isVideoEnabled = !isVideoEnabled;
      _localStream?.getVideoTracks().forEach((track) {
        track.enabled = isVideoEnabled;
      });
    });
  }

  void _toggleAudio() {
    _localStream?.getAudioTracks().forEach((track) {
      track.enabled = !track.enabled;
    });
  }

  void _endCall() {
    _peerConnection?.close();
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
          title: Text(
              widget.isCaller ? "Calling ${widget.peerId}" : "Incoming Call")),
      body: Column(
        children: [
          Expanded(child: RTCVideoView(_localRenderer, mirror: true)),
          Expanded(child: RTCVideoView(_remoteRenderer)),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              FloatingActionButton(
                onPressed: _toggleAudio,
                backgroundColor: Colors.green,
                child: Icon(Icons.mic),
              ),
              SizedBox(width: 10),
              FloatingActionButton(
                onPressed: _toggleVideo,
                backgroundColor: isVideoEnabled ? Colors.blue : Colors.grey,
                child:
                    Icon(isVideoEnabled ? Icons.videocam : Icons.videocam_off),
              ),
              SizedBox(width: 10),
              FloatingActionButton(
                onPressed: _endCall,
                backgroundColor: Colors.red,
                child: Icon(Icons.call_end),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
