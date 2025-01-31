// import 'dart:convert';
// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'package:flutter_webrtc/flutter_webrtc.dart';

// class Signalisation extends StatefulWidget {
//   @override
//   State<Signalisation> createState() => _SignalisationState();
// }

// class _SignalisationState extends State<Signalisation> {
//   final _localVideoRenderer = RTCVideoRenderer();
//   final _remoteVideoRenderer = RTCVideoRenderer();
//   final TextEditingController sdpController = TextEditingController();
//   RTCPeerConnection? _peerConnection;
//   MediaStream? _localStream;
//   bool _offer = false;
//   TextEditingController desAnswerController = TextEditingController();
//   TextEditingController desOfferController = TextEditingController();

//   final Map<String, dynamic> configuration = {
//     "iceServers": [
//       {"urls": "stun:stun.l.google.com:19302"},
//     ]
//   };

//   final Map<String, dynamic> offerSdpConstraints = {
//     "mandatory": {
//       "OfferToReceiveAudio": true,
//       "OfferToReceiveVideo": true,
//     },
//     "optional": [],
//   };

//   @override
//   void initState() {
//     super.initState();
//     initRenderers();
//     _getUserMedia();
//     _createPeerConnection();
//   }

//   void initRenderers() async {
//     await _localVideoRenderer.initialize();
//     await _remoteVideoRenderer.initialize();
//   }

//   @override
//   void dispose() {
//     _localVideoRenderer.dispose();
//     _remoteVideoRenderer.dispose();
//     sdpController.dispose();
//     super.dispose();
//   }

//   Future<void> _getUserMedia() async {
//     final Map<String, dynamic> mediaConstraints = {
//       'audio': true,
//       'video': {
//         'facingMode': 'user',
//       }
//     };

//     MediaStream stream =
//         await navigator.mediaDevices.getUserMedia(mediaConstraints);
//     setState(() {
//       _localStream = stream;
//       _localVideoRenderer.srcObject = stream;
//     });
//   }

//   Future<void> _createPeerConnection() async {
//     _peerConnection =
//         await createPeerConnection(configuration, offerSdpConstraints);

//     if (_localStream != null) {
//       _peerConnection!.addStream(_localStream!);
//     }

//     _peerConnection!.onIceCandidate = (RTCIceCandidate e) {
//       if (e.candidate != null) {
//         print(json.encode({
//           'candidate': e.candidate,
//           'sdpMid': e.sdpMid,
//           'sdpMlineIndex': e.sdpMLineIndex
//         }));
//       }
//     };

//     _peerConnection!.onIceConnectionState = (RTCIceConnectionState? state) {
//       print(state);
//     };

//     _peerConnection!.onAddStream = (MediaStream stream) {
//       print('addStream: ${stream.id}');
//       setState(() {
//         _remoteVideoRenderer.srcObject = stream;
//       });
//     };
//   }

//   void _createOffer() async {
//     RTCSessionDescription description =
//         await _peerConnection!.createOffer(offerSdpConstraints);
//     await _peerConnection!.setLocalDescription(description);
//     print(json.encode(description.toMap()));
//     desOfferController.text = json.encode(description.toMap());
//     setState(() {
//       _offer = true;
//     });
//   }

//   void _createAnswer() async {
//     RTCSessionDescription description =
//         await _peerConnection!.createAnswer(offerSdpConstraints);
//     await _peerConnection!.setLocalDescription(description);
//     print(json.encode(description.toMap()));
//     desAnswerController.text = json.encode(description.toMap());
//   }

//   void _setRemoteDescription() async {
//     try {
//       dynamic session = jsonDecode(sdpController.text);
//       RTCSessionDescription description =
//           RTCSessionDescription(session['sdp'], _offer ? 'answer' : 'offer');
//       await _peerConnection!.setRemoteDescription(description);
//       print(description.toMap());
//     } catch (e) {
//       print("Error setting remote description: $e");
//     }
//   }

//   void _addCandidate() async {
//     try {
//       dynamic session = jsonDecode(sdpController.text);
//       RTCIceCandidate candidate = RTCIceCandidate(
//           session['candidate'], session['sdpMid'], session['sdpMlineIndex']);
//       await _peerConnection!.addCandidate(candidate);
//     } catch (e) {
//       print("Error adding candidate: $e");
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//         appBar: AppBar(
//           title: const Text("Signalisation wertc"),
//         ),
//         body: Column(
//           children: [
//             videoRenderers(),
// Row(
//   children: [
//     Expanded(
//       child: Padding(
//         padding: const EdgeInsets.all(8.0),
//         child: TextField(
//           controller: desOfferController,
//           readOnly: true,
//           maxLines: 2,
//           decoration: InputDecoration(
//             border: OutlineInputBorder(),
//             labelText: "Offer SDP",
//             suffixIcon: IconButton(
//               icon: Icon(Icons.copy),
//               onPressed: () {
//                 Clipboard.setData(
//                     ClipboardData(text: desOfferController.text));
//                 ScaffoldMessenger.of(context).showSnackBar(
//                   SnackBar(content: Text("Offer SDP copié !")),
//                 );
//               },
//             ),
//           ),
//         ),
//       ),
//     ),
//     Expanded(
//       child: Padding(
//         padding: const EdgeInsets.all(8.0),
//         child: TextField(
//           controller: desAnswerController,
//           readOnly: true,
//           maxLines: 2,
//           decoration: InputDecoration(
//             border: OutlineInputBorder(),
//             labelText: "Answer SDP",
//             suffixIcon: IconButton(
//               icon: Icon(Icons.copy),
//               onPressed: () {
//                 Clipboard.setData(
//                     ClipboardData(text: desAnswerController.text));
//                 ScaffoldMessenger.of(context).showSnackBar(
//                   SnackBar(content: Text("Answer SDP copié !")),
//                 );
//               },
//             ),
//           ),
//         ),
//       ),
//     ),
//   ],
// ),
// Padding(
//   padding: const EdgeInsets.all(16.0),
//   child: SizedBox(
//     width: MediaQuery.of(context).size.width *
//         0.8, // Définir une largeur relative
//     child: TextField(
//       controller: sdpController,
//       keyboardType: TextInputType.multiline,
//       maxLines: 4,
//       decoration: InputDecoration(
//         border: OutlineInputBorder(),
//         labelText: "SDP",
//       ),
//     ),
//   ),
// ),
// Row(
//   crossAxisAlignment: CrossAxisAlignment.center,
//   children: [
//     ElevatedButton(
//       onPressed: _createOffer,
//       child: const Text("Offer"),
//     ),
//     const SizedBox(
//       height: 10,
//     ),
//     ElevatedButton(
//       onPressed: _createAnswer,
//       child: const Text("Answer"),
//     ),
//     const SizedBox(
//       height: 10,
//     ),
//   ],
// ),
// Row(
//   crossAxisAlignment: CrossAxisAlignment.center,
//   children: [
//     const SizedBox(
//       height: 10,
//     ),
//     ElevatedButton(
//       onPressed: _setRemoteDescription,
//       child: const Text("Set Remote Description"),
//     ),
//     const SizedBox(
//       height: 10,
//     ),
//     ElevatedButton(
//       onPressed: _addCandidate,
//       child: const Text("Set Candidate"),
//     ),
//   ],
// )
//           ],
//         ));
//   }

//   SizedBox videoRenderers() => SizedBox(
//         height: 210,
//         child: Row(children: [
//           Flexible(
//             child: Container(
//               key: const Key('local'),
//               margin: const EdgeInsets.all(5.0),
//               decoration: const BoxDecoration(color: Colors.black),
//               child: RTCVideoView(_localVideoRenderer),
//             ),
//           ),
//           Flexible(
//             child: Container(
//               key: const Key('remote'),
//               margin: const EdgeInsets.all(5.0),
//               decoration: const BoxDecoration(color: Colors.black),
//               child: RTCVideoView(_remoteVideoRenderer),
//             ),
//           ),
//         ]),
//       );
// }
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_webrtc/flutter_webrtc.dart';

class Signalisation extends StatefulWidget {
  @override
  State<Signalisation> createState() => _SignalisationState();
}

class _SignalisationState extends State<Signalisation> {
  final RTCVideoRenderer _localVideoRenderer = RTCVideoRenderer();
  final RTCVideoRenderer _remoteVideoRenderer = RTCVideoRenderer();
  final TextEditingController sdpController = TextEditingController();
  final TextEditingController desAnswerController = TextEditingController();
  final TextEditingController desOfferController = TextEditingController();

  RTCPeerConnection? _peerConnection;
  MediaStream? _localStream;
  bool _offer = false;

  final Map<String, dynamic> configuration = {
    "iceServers": [
      {"urls": "stun:stun.l.google.com:19302"},
    ]
  };

  final Map<String, dynamic> offerSdpConstraints = {
    "mandatory": {
      "OfferToReceiveAudio": true,
      "OfferToReceiveVideo": true,
    },
    "optional": [],
  };

  @override
  void initState() {
    super.initState();
    initRenderers();
    _getUserMedia();
    _createPeerConnection();
  }

  Future<void> initRenderers() async {
    await _localVideoRenderer.initialize();
    await _remoteVideoRenderer.initialize();
    setState(() {});
  }

  @override
  void dispose() {
    _localVideoRenderer.dispose();
    _remoteVideoRenderer.dispose();
    sdpController.dispose();
    desAnswerController.dispose();
    desOfferController.dispose();
    _peerConnection?.dispose();
    super.dispose();
  }

  Future<void> _getUserMedia() async {
    try {
      final Map<String, dynamic> mediaConstraints = {
        'audio': true,
        'video': {
          'facingMode': 'user',
        }
      };

      MediaStream stream =
          await navigator.mediaDevices.getUserMedia(mediaConstraints);
      setState(() {
        _localStream = stream;
        _localVideoRenderer.srcObject = stream;
      });
    } catch (e) {
      print("Erreur lors de l'accès aux médias : $e");
    }
  }

  Future<void> _createPeerConnection() async {
    try {
      _peerConnection =
          await createPeerConnection(configuration, offerSdpConstraints);

      if (_localStream != null) {
        for (var track in _localStream!.getTracks()) {
          _peerConnection!.addTrack(track, _localStream!);
        }
      }

      _peerConnection!.onIceCandidate = (RTCIceCandidate candidate) {
        if (candidate.candidate != null) {
          print(json.encode({
            'candidate': candidate.candidate,
            'sdpMid': candidate.sdpMid,
            'sdpMlineIndex': candidate.sdpMLineIndex
          }));
        }
      };

      _peerConnection!.onIceConnectionState = (RTCIceConnectionState? state) {
        print("ICE Connection State: $state");
      };

      _peerConnection!.onTrack = (RTCTrackEvent event) {
        if (event.streams.isNotEmpty) {
          setState(() {
            _remoteVideoRenderer.srcObject = event.streams[0];
          });
        }
      };
    } catch (e) {
      print("Erreur lors de la création de la connexion WebRTC : $e");
    }
  }

  void _createOffer() async {
    if (_peerConnection == null) return;
    try {
      RTCSessionDescription description =
          await _peerConnection!.createOffer(offerSdpConstraints);
      await _peerConnection!.setLocalDescription(description);
      print(json.encode(description.toMap()));
      desOfferController.text = json.encode(description.toMap());
      setState(() {
        _offer = true;
      });
    } catch (e) {
      print("Erreur lors de la création de l'offre : $e");
    }
  }

  void _createAnswer() async {
    if (_peerConnection == null) return;
    try {
      RTCSessionDescription description =
          await _peerConnection!.createAnswer(offerSdpConstraints);
      await _peerConnection!.setLocalDescription(description);
      print(json.encode(description.toMap()));
      desAnswerController.text = json.encode(description.toMap());
    } catch (e) {
      print("Erreur lors de la création de la réponse : $e");
    }
  }

  void _setRemoteDescription() async {
    if (_peerConnection == null) return;
    try {
      dynamic session = jsonDecode(sdpController.text);
      RTCSessionDescription description =
          RTCSessionDescription(session['sdp'], _offer ? 'answer' : 'offer');
      await _peerConnection!.setRemoteDescription(description);
      print("Remote description définie : ${description.toMap()}");
    } catch (e) {
      print("Erreur lors de la définition de la description distante : $e");
    }
  }

  void _addCandidate() async {
    if (_peerConnection == null) return;
    try {
      dynamic session = jsonDecode(sdpController.text);
      RTCIceCandidate candidate = RTCIceCandidate(
        session['candidate'],
        session['sdpMid'],
        session['sdpMlineIndex'],
      );
      await _peerConnection!.addCandidate(candidate);
      print("ICE candidate ajouté avec succès");
    } catch (e) {
      print("Erreur lors de l'ajout du candidat ICE : $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(title: const Text("Signalisation WebRTC")),
        body: Column(
          children: [
            videoRenderers(),
            Row(
              children: [
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: TextField(
                      controller: desOfferController,
                      readOnly: true,
                      maxLines: 2,
                      decoration: InputDecoration(
                        border: OutlineInputBorder(),
                        labelText: "Offer SDP",
                        suffixIcon: IconButton(
                          icon: Icon(Icons.copy),
                          onPressed: () {
                            Clipboard.setData(
                                ClipboardData(text: desOfferController.text));
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(content: Text("Offer SDP copié !")),
                            );
                          },
                        ),
                      ),
                    ),
                  ),
                ),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: TextField(
                      controller: desAnswerController,
                      readOnly: true,
                      maxLines: 2,
                      decoration: InputDecoration(
                        border: OutlineInputBorder(),
                        labelText: "Answer SDP",
                        suffixIcon: IconButton(
                          icon: Icon(Icons.copy),
                          onPressed: () {
                            Clipboard.setData(
                                ClipboardData(text: desAnswerController.text));
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(content: Text("Answer SDP copié !")),
                            );
                          },
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: SizedBox(
                width: MediaQuery.of(context).size.width *
                    0.8, // Définir une largeur relative
                child: TextField(
                  controller: sdpController,
                  keyboardType: TextInputType.multiline,
                  maxLines: 4,
                  decoration: InputDecoration(
                    border: OutlineInputBorder(),
                    labelText: "SDP",
                  ),
                ),
              ),
            ),
            controlButtons(),
          ],
        ));
  }

  Widget videoRenderers() => SizedBox(
        height: 210,
        child: Row(children: [
          Flexible(
            child: Container(
              margin: const EdgeInsets.all(5.0),
              decoration: const BoxDecoration(color: Colors.black),
              child: RTCVideoView(_localVideoRenderer),
            ),
          ),
          Flexible(
            child: Container(
              margin: const EdgeInsets.all(5.0),
              decoration: const BoxDecoration(color: Colors.black),
              child: RTCVideoView(_remoteVideoRenderer),
            ),
          ),
        ]),
      );

  Widget controlButtons() => Column(
        children: [
          // ElevatedButton(onPressed: _createOffer, child: const Text("Offer")),
          // ElevatedButton(onPressed: _createAnswer, child: const Text("Answer")),
          // ElevatedButton(
          //     onPressed: _setRemoteDescription,
          //     child: const Text("Set Remote Description")),
          // ElevatedButton(
          //     onPressed: _addCandidate, child: const Text("Set Candidate")),

          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              ElevatedButton(
                onPressed: _createOffer,
                child: const Text("Offer"),
              ),
              const SizedBox(
                height: 10,
              ),
              ElevatedButton(
                onPressed: _createAnswer,
                child: const Text("Answer"),
              ),
              const SizedBox(
                height: 10,
              ),
            ],
          ),
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(
                height: 10,
              ),
              ElevatedButton(
                onPressed: _setRemoteDescription,
                child: const Text("Set Remote Description"),
              ),
              const SizedBox(
                height: 10,
              ),
              ElevatedButton(
                onPressed: _addCandidate,
                child: const Text("Set Candidate"),
              ),
            ],
          )
        ],
      );
}
