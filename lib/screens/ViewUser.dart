import 'package:flutter/material.dart';
import 'package:persistence/models/User.dart';

class Viewusers extends StatefulWidget {
  final User user;
  const Viewusers({super.key, required this.user});

  @override
  State<Viewusers> createState() => _ViewusersState();
}

class _ViewusersState extends State<Viewusers> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("CRUD pada SQLite"),
      ),
      body: Container(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            const Text(
              "Detail",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            Row(
              children: <Widget>[
                const Text('Nama', style: TextStyle(fontSize: 16)),
                Padding(
                  padding: const EdgeInsets.only(left: 20),
                  child: Text(widget.user.name ?? '',
                      style: const TextStyle(fontSize: 16)),
                ),
              ],
            ),
            const SizedBox(height: 20),
            Row(
              children: <Widget>[
                const Text('No Telepon', style: TextStyle(fontSize: 16)),
                Padding(
                  padding: const EdgeInsets.only(left: 20),
                  child: Text(widget.user.telepon ?? '',
                      style: const TextStyle(fontSize: 16)),
                ),
              ],
            ),
            const SizedBox(height: 20),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                const Text('Deskripsi', style: TextStyle(fontSize: 16)),
                const SizedBox(height: 10), 
                Text(widget.user.deskripsi ?? '',
                    style: const TextStyle(fontSize: 16)),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

