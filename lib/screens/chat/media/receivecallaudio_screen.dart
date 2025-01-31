import 'dart:convert';
import 'package:automoto/api/api_conversations.dart';
import 'package:automoto/config.dart';
import 'package:automoto/pusher_config.dart';
import 'package:flutter/material.dart';
import 'package:flutter_webrtc/flutter_webrtc.dart';
import 'package:pusher_channels_flutter/pusher_channels_flutter.dart';

class CallScreen extends StatefulWidget {
  final String callerId, calleeId;
  final dynamic offer;

  const CallScreen({
    super.key,
    this.offer,
    required this.callerId,
    required this.calleeId,
  });

  @override
  State<CallScreen> createState() => _CallScreenState();
}

class _CallScreenState extends State<CallScreen> {
  late PusherChannelsFlutter pusher;
  final RTCVideoRenderer _localRTCVideoRenderer = RTCVideoRenderer();
  final RTCVideoRenderer _remoteRTCVideoRenderer = RTCVideoRenderer();
  MediaStream? _localStream;
  RTCPeerConnection? _rtcPeerConnection;
  bool isAudioOn = true, isVideoOn = true, isFrontCameraSelected = true;
  final ApiConversations _apiConversations = ApiConversations();
  @override
  void initState() {
    super.initState();
    _localRTCVideoRenderer.initialize();
    _remoteRTCVideoRenderer.initialize();
    _setupPusher();
    _setupPeerConnection();
    _getUserMedia();
  }

  Future<void> _setupPusher() async {
    try {
      pusher = PusherChannelsFlutter();
      await pusher.init(
        apiKey: PusherConfig.apiKey,
        cluster: PusherConfig.cluster,
        useTLS: PusherConfig.useTLS,
        authEndpoint: '${AppConfig.baseUrl}/pusher/auth',
        onEvent: _onEvent,
      );
      await pusher.subscribe(channelName: "webrtc-signaling.1");
      debugPrint('Connecté à Pusher sur : webrtc-signaling.${widget.calleeId}');
    } catch (e) {
      debugPrint("Erreur d'initialisation de Pusher: $e");
    }
  }

  Future<void> _setupPeerConnection() async {
    _rtcPeerConnection = await createPeerConnection({
      'iceServers': [
        {
          'urls': [
            'stun:stun1.l.google.com:19302',
            'stun:stun2.l.google.com:19302'
          ]
        }
      ]
    });

    _localStream = await navigator.mediaDevices.getUserMedia({
      'audio': isAudioOn,
      'video': isVideoOn
          ? {'facingMode': isFrontCameraSelected ? 'user' : 'environment'}
          : false,
    });

    _localStream?.getTracks().forEach((track) {
      _rtcPeerConnection?.addTrack(track, _localStream!);
    });

    _localRTCVideoRenderer.srcObject = _localStream;
    setState(() {});

    _rtcPeerConnection!.onIceCandidate = (RTCIceCandidate candidate) {
      if (candidate.candidate != null) {
        _sendSignal({
          "type": "candidate",
          "candidate": candidate.candidate,
          "sdpMid": candidate.sdpMid,
          "sdpMLineIndex": candidate.sdpMLineIndex,
        });
      }
    };

    if (widget.offer != null) {
      await _rtcPeerConnection!.setRemoteDescription(
        RTCSessionDescription(widget.offer["sdp"], widget.offer["type"]),
      );

      RTCSessionDescription answer = await _rtcPeerConnection!.createAnswer();
      await _rtcPeerConnection!.setLocalDescription(answer);

      _sendSignal({
        "type": "answer",
        "sdp": answer.sdp,
      });
    }
  }

  Future<void> _onEvent(PusherEvent event) async {
    debugPrint('Event reçu: ${event.eventName}');
    try {
      Map<String, dynamic> data = jsonDecode(event.data);

      switch (data["type"]) {
        case "offer":
          await _rtcPeerConnection?.setRemoteDescription(
              RTCSessionDescription(data["sdp"], "offer"));
          await _makeAnswer();
          break;
        case "answer":
          await _rtcPeerConnection?.setRemoteDescription(
              RTCSessionDescription(data["sdp"], "answer"));
          break;
        case "candidate":
          RTCIceCandidate candidate = RTCIceCandidate(
              data["candidate"], data["sdpMid"], data["sdpMLineIndex"]);
          await _rtcPeerConnection?.addCandidate(candidate);
          break;
      }
    } catch (e) {
      debugPrint("Erreur gestion événement Pusher: $e");
    }
  }

  Future<void> _sendSignal(Map<String, dynamic> signalData) async {
    signalData["callerId"] = widget.callerId;
    signalData["calleeId"] = widget.calleeId;
    try {
      await _apiConversations.webrtcSendSignale(signalData);
      debugPrint("WebRTC signal envoyé: $signalData");
    } catch (e) {
      debugPrint("Erreur lors de l'envoi du signal WebRTC: $e");
    }
  }

  Future<void> _makeAnswer() async {
    RTCSessionDescription answer = await _rtcPeerConnection!.createAnswer();
    await _rtcPeerConnection!.setLocalDescription(answer);

    _sendSignal({
      "type": "answer",
      "sdp": answer.sdp,
    });
  }

  void _leaveCall() {
    Navigator.pop(context);
  }

  void _toggleMic() {
    isAudioOn = !isAudioOn;
    _localStream?.getAudioTracks().forEach((track) {
      track.enabled = isAudioOn;
    });
    setState(() {});
  }

  void _toggleCamera() {
    isVideoOn = !isVideoOn;
    _localStream?.getVideoTracks().forEach((track) {
      track.enabled = isVideoOn;
    });
    setState(() {});
  }

  void _switchCamera() {
    isFrontCameraSelected = !isFrontCameraSelected;
    _localStream?.getVideoTracks().forEach((track) {
      track.switchCamera();
    });
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.background,
      appBar: AppBar(title: const Text("P2P Call App")),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: Stack(
                children: [
                  RTCVideoView(
                    _remoteRTCVideoRenderer,
                    objectFit: RTCVideoViewObjectFit.RTCVideoViewObjectFitCover,
                  ),
                  Positioned(
                    right: 20,
                    bottom: 20,
                    child: SizedBox(
                      height: 150,
                      width: 120,
                      child: RTCVideoView(
                        _localRTCVideoRenderer,
                        mirror: isFrontCameraSelected,
                        objectFit:
                            RTCVideoViewObjectFit.RTCVideoViewObjectFitCover,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 12),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  IconButton(
                      icon: Icon(isAudioOn ? Icons.mic : Icons.mic_off),
                      onPressed: _toggleMic),
                  IconButton(
                      icon: const Icon(Icons.call_end),
                      iconSize: 30,
                      onPressed: _leaveCall),
                  IconButton(
                      icon: const Icon(Icons.cameraswitch),
                      onPressed: _switchCamera),
                  IconButton(
                      icon:
                          Icon(isVideoOn ? Icons.videocam : Icons.videocam_off),
                      onPressed: _toggleCamera),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  _getUserMedia() async {
    final Map<String, dynamic> mediaConstraints = {
      'audio': true,
      'video': {
        'facingMode': 'user',
      }
    };

    MediaStream stream =
        await navigator.mediaDevices.getUserMedia(mediaConstraints);
    _localRTCVideoRenderer.srcObject = stream;
  }

  @override
  void dispose() {
    _localRTCVideoRenderer.dispose();
    _remoteRTCVideoRenderer.dispose();
    _localStream?.dispose();
    _rtcPeerConnection?.dispose();
    super.dispose();
  }
}
