import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  var firestoreDatabase = FirebaseFirestore.instance
      .collection("notes")
      .snapshots();

  final TextEditingController titleController = TextEditingController();
  final TextEditingController descriptionController = TextEditingController();


  var firestoreDB = FirebaseFirestore.instance.collection('notes').snapshots();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Welcome")),
      body: StreamBuilder(
        stream: firestoreDB,
        builder: (context, snapshots) {
          if (!snapshots.hasData) {
            return CircularProgressIndicator();
          }
          return ListView.builder(
            itemCount: snapshots.data!.docs.length,
            itemBuilder: (context, int index) {
              return Text(snapshots.data!.docs[index]['description']);
            },
          );
        },
      ),
      
    );
  }
}

