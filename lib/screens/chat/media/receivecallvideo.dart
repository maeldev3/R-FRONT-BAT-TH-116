import 'dart:async';
import 'dart:convert';

import 'package:automoto/api/api_conversations.dart';
import 'package:automoto/config.dart';
import 'package:automoto/pusher_config.dart';
import 'package:automoto/services/auth_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter_webrtc/flutter_webrtc.dart';
import 'package:pusher_channels_flutter/pusher_channels_flutter.dart';

class ReceiveCallVideo extends StatefulWidget {
  final bool isCaller;
  final String userId;
  final String peerId;

  const ReceiveCallVideo({
    Key? key,
    required this.isCaller,
    required this.userId,
    required this.peerId,
  }) : super(key: key);

  @override
  _ReceiveCallVideoState createState() => _ReceiveCallVideoState();
}

class _ReceiveCallVideoState extends State<ReceiveCallVideo> {
  late PusherChannelsFlutter pusher;
  RTCPeerConnection? _peerConnection;
  MediaStream? _localStream;
  MediaStream? _remoteStream;
  final RTCVideoRenderer _localRenderer = RTCVideoRenderer();
  final RTCVideoRenderer _remoteRenderer = RTCVideoRenderer();
  bool isVideoEnabled = true;
  bool isAudioEnabled = true;
  bool isFrontCamera = true;
  int callDuration = 0;
  Timer? _callTimer;

  final AuthService authService = AuthService();
  final ApiConversations _apiConversations = ApiConversations();

  @override
  void initState() {
    super.initState();
    _initialize();
    print('user id ${widget.userId}');
  }

  Future<void> _initialize() async {
    await _initRenderers();
    await _setupPusher();
    await _createPeerConnection();
    if (widget.isCaller) {
      await _makeOffer();
    }
    _startTimer();
  }

  @override
  void dispose() {
    _disposeResources();
    super.dispose();
  }

  Future<void> _initRenderers() async {
    try {
      await _localRenderer.initialize();
      await _remoteRenderer.initialize();
      if (mounted) setState(() {});
    } catch (e) {
      debugPrint("Error initializing renderers: $e");
    }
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
      await pusher.subscribe(channelName: "webrtc-signaling.${widget.userId}");
      debugPrint(
          'Connected to Pusher channel: webrtc-signaling.${widget.userId}');
    } catch (e) {
      debugPrint("Error setting up Pusher: $e");
    }
  }

  Future<void> _makeOffer() async {
    RTCSessionDescription offer = await _peerConnection!.createOffer();
    await _peerConnection!.setLocalDescription(offer);
    _sendSignal({"type": "offer", "sdp": offer.sdp});
  }

  Future<void> _makeAnswer() async {
    RTCSessionDescription answer = await _peerConnection!.createAnswer();
    await _peerConnection!.setLocalDescription(answer);
    _sendSignal({"type": "answer", "sdp": answer.sdp});
  }

  Future<void> _sendSignal(Map<String, dynamic> signalData) async {
    try {
      await _apiConversations.webrtcSendSignale(signalData);
      debugPrint("WebRTC signal sent: $signalData");
    } catch (e) {
      debugPrint("Error sending WebRTC signal: $e");
    }
  }

  Future<void> _onEvent(PusherEvent event) async {
    debugPrint('Event received: ${event.eventName}');
    try {
      Map<String, dynamic> data = jsonDecode(event.data);
      switch (data["type"]) {
        case "offer":
          await _peerConnection?.setRemoteDescription(
              RTCSessionDescription(data["sdp"], "offer"));
          await _makeAnswer();
          break;
        case "answer":
          await _peerConnection?.setRemoteDescription(
              RTCSessionDescription(data["sdp"], "answer"));
          break;
        case "candidate":
          RTCIceCandidate candidate = RTCIceCandidate(
              data["candidate"], data["sdpMid"], data["sdpMLineIndex"]);
          await _peerConnection?.addCandidate(candidate);
          break;
      }
    } catch (e) {
      debugPrint("Error handling Pusher event: $e");
    }
  }

  Future<void> _createPeerConnection() async {
    try {
      _peerConnection = await createPeerConnection({
        "iceServers": [
          {"urls": "stun:stun.l.google.com:19302"},
          {
            "urls": "turn:your.turn.server",
            "username": "user",
            "credential": "password"
          }
        ]
      });

      _peerConnection!.onIceCandidate = (RTCIceCandidate candidate) {
        print('candidate.candidate');
        if (candidate.candidate != null) {
          debugPrint("New ICE Candidate: ${candidate.toMap()}");
          _sendSignal({
            "type": "candidate",
            "candidate": candidate.candidate,
            "sdpMid": candidate.sdpMid,
            "sdpMLineIndex": candidate.sdpMLineIndex,
          });
        }
      };

      _localStream = await navigator.mediaDevices
          .getUserMedia({"video": true, "audio": true});
      _localRenderer.srcObject = _localStream;
      _localStream?.getTracks().forEach((track) {
        _peerConnection?.addTrack(track, _localStream!);
      });

      _peerConnection!.onTrack = (RTCTrackEvent event) {
        if (event.streams.isNotEmpty) {
          setState(() {
            _remoteStream = event.streams.first;
            _remoteRenderer.srcObject = _remoteStream;
          });
        }
      };
    } catch (e) {
      debugPrint("Error creating peer connection: $e");
    }
  }

  void _startTimer() {
    _callTimer = Timer.periodic(Duration(seconds: 1), (timer) {
      setState(() {
        callDuration++;
      });
    });
  }

  void _toggleVideo() {
    setState(() {
      isVideoEnabled = !isVideoEnabled;
    });
    _localStream?.getVideoTracks().forEach((track) {
      track.enabled = isVideoEnabled;
    });
  }

  void _toggleAudio() {
    setState(() {
      isAudioEnabled = !isAudioEnabled;
    });
    _localStream?.getAudioTracks().forEach((track) {
      track.enabled = isAudioEnabled;
    });
  }

  void _switchCamera() async {
    if (_localStream != null) {
      for (var track in _localStream!.getVideoTracks()) {
        await track.switchCamera();
      }
      setState(() {
        isFrontCamera = !isFrontCamera;
      });
    }
  }

  Future<void> _disposeResources() async {
    _callTimer?.cancel();
    await _peerConnection?.close();
    await _localStream?.dispose();
    await _remoteStream?.dispose();
    await _localRenderer.dispose();
    await _remoteRenderer.dispose();
    pusher.disconnect();
  }

  void _endCall() {
    _disposeResources();
    Navigator.of(context).pop();
  }

  String _formatDuration(int seconds) {
    int minutes = seconds ~/ 60;
    int remainingSeconds = seconds % 60;
    return '${minutes.toString().padLeft(2, '0')}:${remainingSeconds.toString().padLeft(2, '0')}';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Column(
          children: [
            Text(
                widget.isCaller ? "Calling ${widget.peerId}" : "Incoming Call"),
            Text(_formatDuration(callDuration), style: TextStyle(fontSize: 14)),
          ],
        ),
      ),
      body: Column(
        children: [
          Expanded(child: RTCVideoView(_localRenderer, mirror: isFrontCamera)),
          Expanded(child: RTCVideoView(_remoteRenderer)),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              IconButton(
                icon:
                    Icon(isVideoEnabled ? Icons.videocam : Icons.videocam_off),
                onPressed: _toggleVideo,
              ),
              IconButton(
                icon: Icon(isAudioEnabled ? Icons.mic : Icons.mic_off),
                onPressed: _toggleAudio,
              ),
              IconButton(
                icon: Icon(Icons.switch_camera),
                onPressed: _switchCamera,
              ),
              IconButton(
                icon: Icon(Icons.call_end, color: Colors.red),
                onPressed: _endCall,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
