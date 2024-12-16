import 'package:flutter/material.dart';

class CallsPage extends StatelessWidget {
  final List<Map<String, dynamic>> calls = [
    {
      'name': 'Larry Marshall',
      'time': 'now',
      'type': 'outgoing',
      'image': 'https://via.placeholder.com/150'
    },
    {
      'name': 'Julie Alvarado',
      'time': '3 min ago',
      'type': 'incoming',
      'image': 'https://via.placeholder.com/150'
    },
    {
      'name': 'Beatrice Wagner',
      'time': '20 min ago',
      'type': 'missed',
      'image': 'https://via.placeholder.com/150'
    },
    {
      'name': 'Francine Boyd',
      'time': '2 hours ago',
      'type': 'outgoing',
      'image': 'https://via.placeholder.com/150'
    },
    {
      'name': 'Randy Young',
      'time': '3 days ago',
      'type': 'incoming',
      'image': 'https://via.placeholder.com/150'
    },
    {
      'name': 'Frank Lee',
      'time': '3 days ago',
      'type': 'missed',
      'image': 'https://via.placeholder.com/150'
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Calls",
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.white,
        elevation: 1,
        foregroundColor: Colors.black,
        actions: [
          TextButton(
            onPressed: () {},
            child: const Text("All", style: TextStyle(color: Colors.blue)),
          ),
          TextButton(
            onPressed: () {},
            child: const Text("Missed", style: TextStyle(color: Colors.blue)),
          ),
        ],
      ),
      body: Column(
        children: [
          const SizedBox(height: 8),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: TextField(
              decoration: InputDecoration(
                prefixIcon: const Icon(Icons.search),
                hintText: "Search for calls",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30),
                  borderSide: BorderSide.none,
                ),
                filled: true,
                fillColor: Colors.grey[200],
              ),
            ),
          ),
          const SizedBox(height: 16),
          ListTile(
            leading: const Icon(Icons.do_not_disturb_on, color: Colors.blue),
            title: const Text(
              "Don't disturb me",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            subtitle: const Text("Snooze all incoming calls"),
            trailing: Switch(
              value: true,
              onChanged: (value) {},
              activeColor: Colors.blue,
            ),
          ),
          const Divider(height: 1),
          Expanded(
            child: ListView.builder(
              itemCount: calls.length,
              itemBuilder: (context, index) {
                final call = calls[index];
                return ListTile(
                  leading: CircleAvatar(
                    backgroundImage: NetworkImage(call['image']),
                  ),
                  title: Text(
                    call['name'],
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  subtitle: Text(call['time']),
                  trailing: Icon(
                    call['type'] == 'outgoing'
                        ? Icons.north_east
                        : call['type'] == 'incoming'
                            ? Icons.south_west
                            : Icons.call_missed,
                    color: call['type'] == 'missed' ? Colors.red : Colors.grey,
                  ),
                );
              },
            ),
          ),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 1,
        onTap: (index) {},
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.chat),
            label: "Chats",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.call),
            label: "Calls",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.contacts),
            label: "Contacts",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.label),
            label: "Labels",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.settings),
            label: "Settings",
          ),
        ],
      ),
    );
  }
}
