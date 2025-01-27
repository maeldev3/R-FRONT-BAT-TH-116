import 'package:automoto/src/capture_frame_sample.dart';
import 'package:automoto/src/device_enumeration_sample.dart';
import 'package:automoto/src/get_display_media_sample.dart';
import 'package:automoto/src/get_user_media_sample.dart';
import 'package:automoto/src/loopback_data_channel_sample.dart';
import 'package:automoto/src/loopback_sample_unified_tracks.dart';
import 'package:flutter/material.dart';

// Exemple de classe RouteItem pour organiser les routes
class RouteItem {
  final String title;
  final Function(BuildContext) push;

  RouteItem({required this.title, required this.push});
}

// Exemple de page principale
class CallVideoAudioPage extends StatefulWidget {
  @override
  _CallVideoAudioPageState createState() => _CallVideoAudioPageState();
}

class _CallVideoAudioPageState extends State<CallVideoAudioPage> {
  late List<RouteItem> items;

  @override
  void initState() {
    super.initState();
    _initItems();
  }

  void _initItems() {
    items = <RouteItem>[
      RouteItem(
          title: 'GetUserMedia',
          push: (BuildContext context) {
            // Navigator.push(
            //     context,
            //     MaterialPageRoute(
            //         builder: (BuildContext context) => GetUserMediaSample()));
          }),
      RouteItem(
          title: 'Device Enumeration',
          push: (BuildContext context) {
            Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (BuildContext context) =>
                        DeviceEnumerationSample()));
          }),
      RouteItem(
          title: 'GetDisplayMedia',
          push: (BuildContext context) {
            Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (BuildContext context) =>
                        GetDisplayMediaSample()));
          }),
      RouteItem(
          title: 'LoopBack Sample (Unified Tracks)',
          push: (BuildContext context) {
            Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (BuildContext context) =>
                        LoopBackSampleUnifiedTracks()));
          }),
      RouteItem(
          title: 'DataChannelLoopBackSample',
          push: (BuildContext context) {
            Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (BuildContext context) =>
                        DataChannelLoopBackSample()));
          }),
      RouteItem(
          title: 'Capture Frame',
          push: (BuildContext context) {
            Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (BuildContext context) => CaptureFrameSample()));
          }),
    ];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Call Video/Audio Samples'),
      ),
      body: ListView.builder(
        itemCount: items.length,
        itemBuilder: (context, index) {
          return ListTile(
            title: Text(items[index].title),
            trailing: Icon(Icons.arrow_forward),
            onTap: () => items[index].push(context),
          );
        },
      ),
    );
  }
}
