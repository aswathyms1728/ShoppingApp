import 'package:flutter/material.dart' hide Key;
import 'package:encrypt/encrypt.dart';
import 'package:flutter/foundation.dart' hide Key;

import 'new_screen.dart';

class MinfoPage extends StatefulWidget {
  @override
  _MinfoPageState createState() => _MinfoPageState();
}

class _MinfoPageState extends State<MinfoPage> {
  TextEditingController textController = TextEditingController();   // INPUT
  TextEditingController outputController = TextEditingController(); // OUTPUT

  static const String pkc7Key = 'MML@1869-2015!A1';

  // Encryption Function
  static encryption(String password) {
    final key = Key.fromUtf8(pkc7Key);
    final iv = IV.fromUtf8(pkc7Key);
    final encrypter = Encrypter(AES(key, mode: AESMode.cbc));
    final encrypted = encrypter.encrypt(password, iv: iv);
    return encrypted.base64;
  }

  // Decryption Function
  static decryption(String value) {
    final key = Key.fromUtf8(pkc7Key);
    final iv = IV.fromUtf8(pkc7Key);
    final encrypter = Encrypter(AES(key, mode: AESMode.cbc));
    return encrypter.decrypt64(value, iv: iv);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Encryption and Decryption"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            const Text("Enter Your Text Below:"),
            const SizedBox(height: 10),

            Expanded(
              child: Row(
                children: [
                  //expanded - same size ayit edukum.equal equal ayit size edukum
                  // LEFT SIDE INPUT
                  Expanded(
                    child: Container(
                      padding: const EdgeInsets.all(8),
                      child: TextField(
                        controller: textController,
                        maxLines: null,
                        expands: true,
                        decoration: const InputDecoration(
                          border: OutlineInputBorder(),
                          labelText: "Paste or type text here...",
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(width: 20),

                  // RIGHT SIDE OUTPUT
                  Expanded(
                    child: Container(
                      padding: const EdgeInsets.all(8),
                      child: TextField(
                        controller: outputController,
                        readOnly: false,
                        maxLines: null,
                        expands: true,
                        decoration: const InputDecoration(
                          border: OutlineInputBorder(),
                          labelText: "Output",
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),


            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // ENCRYPT BUTTON
                ElevatedButton(
                  onPressed: () {
                    final encrypted = encryption(textController.text);

                    setState(() {
                      outputController.text = encrypted;
                    });
                  },
                  child: const Text("Encrypt"),
                ),

                const SizedBox(width: 20),

                // DECRYPT BUTTON
                ElevatedButton(
                  onPressed: () {
                    try {
                      final decrypted = decryption(textController.text);

                      setState(() {
                        outputController.text = decrypted;
                      });
                    } catch (e) {
                      setState(() {
                        outputController.text = "Invalid encrypted text!";
                      });
                    }
                  },
                  child: const Text("Decrypt"),
                ),
                const SizedBox(width:20),

                ElevatedButton(onPressed: (){
                  // setState(() {
                  //   outputController.clear();
                  //   textController.clear();
                  //
                  // });


                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => NewScreen()),
                  );
                }, child: const Text("Clear"))

              ],
            ),
          ],
        ),
      ),
    );
  }



}
