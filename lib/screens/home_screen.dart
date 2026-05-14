import 'package:flutter/material.dart';

import 'call_screen.dart';

class HomeScreen extends StatelessWidget {

  final TextEditingController callIDController= TextEditingController();

  HomeScreen({super.key});

  void _startCall(BuildContext context){
    final callID = callIDController.text.trim();
    if(callID.isEmpty){
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Please enter a call ID'))
      );
      return;
    }
    Navigator.push(context, MaterialPageRoute(builder: (context){
      return CallScreen(callID: callID);
    }));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Video Call App'),
        centerTitle: true,
        backgroundColor: Colors.grey.shade800,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text('Start a Video Call',style: TextStyle(fontSize: 20),),
              SizedBox(height: 20,),

              TextField(
                controller: callIDController,
                decoration: InputDecoration(
                  hintText: 'Enter Call ID',
                  labelText: 'Enter Call ID',
                  filled: true,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),

              SizedBox(height: 15,),

              ElevatedButton.icon(
                icon: const Icon(Icons.video_call),
                label: const Text('Start Call'),
                onPressed: () => _startCall(context),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.amber,
                  foregroundColor: Colors.black,
                  padding: const EdgeInsets.all(20),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),

        //       ElevatedButton.icon(
        //           icon: const Icon(Icons.video_call),
        //           label: const Text('Start Call'),
        //           style:ElevatedButton.styleFrom(50),
        //           backgroundColor: Colors.amber,
        //           foregroundColor: Colors.black,
        //           shape:RoundedRectangleBorder(
        //             borderRadius: BorderRadius.circular(12),
        //           ),
        //       ),
        //   onPressed: ()=> _startCall(context),
        // ),
            ],
          ),
        ),
      ),
    );
  }
}
