import 'package:flutter/material.dart';
import 'package:http/http.dart' as http; // Internet se data lane ke liye
import 'dart:convert'; // JSON ko samajhne ke liye
import 'dart:math'; // Random meme pick karne ke liye

class Memehomepage extends StatefulWidget {
  const Memehomepage({super.key});

  @override
  State<Memehomepage> createState() => _MemehomepageState();
}

class _MemehomepageState extends State<Memehomepage> {
  // Variables: Jo screen par change honge
  String imageLink = "https://i.imgflip.com/30b1gx.jpg"; // Default image
  String memeName = "Press the button to start!";
  bool isLoading = false; // Loading spinner dikhane ke liye

  // Function: Meme fetch karne ki machine
  Future<void> getMeme() async {
    setState(() {
      isLoading = true; // Loading shuru
    });

    try {
      var url = Uri.parse("https://api.imgflip.com/get_memes");
      var response = await http.get(url);

      if (response.statusCode == 200) {
        var data = jsonDecode(response.body);
        List allMemes = data['data']['memes'];

        // Random meme select karna
        int randomIndex = Random().nextInt(allMemes.length);

        setState(() {
          imageLink = allMemes[randomIndex]['url'];
          memeName = allMemes[randomIndex]['name'];
          isLoading = false; // Loading khatam
        });
      }
    } catch (e) {
      setState(() {
        isLoading = false;
        memeName = "Error loading meme!";
      });
      print("Error: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Random Memes App'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Meme Ka Naam
              Text(
                memeName,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 20),

              // Meme Photo Box
              Container(
                height: 350,
                width: double.infinity,
                decoration: BoxDecoration(
                  border: Border.all(
                    color: const Color.fromARGB(255, 52, 5, 67),
                  ),
                  borderRadius: BorderRadius.circular(15),
                ),
                child: isLoading
                    ? const Center(
                        child: CircularProgressIndicator(),
                      ) // Spinner
                    : ClipRRect(
                        borderRadius: BorderRadius.circular(15),
                        child: Image.network(imageLink, fit: BoxFit.contain),
                      ),
              ),
              const SizedBox(height: 30),

              // Button
              ElevatedButton.icon(
                onPressed: getMeme,
                icon: const Icon(Icons.refresh),
                label: const Text('Get New Meme'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.deepPurple,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 30,
                    vertical: 15,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
