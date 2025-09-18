import 'package:flutter/material.dart';

void main() {
  runApp(MaterialApp(home: DigitalPetApp()));
}

class DigitalPetApp extends StatefulWidget {
  @override
  _DigitalPetAppState createState() => _DigitalPetAppState();
}

class _DigitalPetAppState extends State<DigitalPetApp> {
  String petName = "Your Pet";
  int happinessLevel = 50;
  int hungerLevel = 50;
  Color petColor = Colors.green;
  Icon petIcon = Icon(Icons.mood_outlined, size: 100, color: Colors.brown);
  String petMood = "Happy";

  void _playWithPet() {
    setState(() {
      happinessLevel += 10;
      _updateHunger();
      _updateColor();
    });
  }

  void _feedPet() {
    setState(() {
      hungerLevel -= 10;
      _updateHappiness();
      _updateColor();
    });
  }

  void _updateColor() {
    setState(() {
      if (happinessLevel > 70) {
        petColor = Colors.green;
        petIcon = Icon(Icons.mood_outlined, size: 100, color: Colors.brown);
        petMood = "Happy";
      } else if (happinessLevel > 30) {
        petColor = Colors.yellow;
        petIcon = Icon(Icons.sentiment_neutral, size: 100, color: Colors.brown);
        petMood = "Neutral";
      } else {
        petColor = Colors.red;
        petIcon = Icon(Icons.mood_bad, size: 100, color: Colors.brown);
        petMood = "Unhappy";
      }
    });
  }

  void _updateHappiness() {
    if (hungerLevel < 30) {
      happinessLevel -= 20;
    } else {
      happinessLevel += 10;
    }
  }

  void _updateHunger() {
    setState(() {
      hungerLevel += 5;
      if (hungerLevel > 100) {
        hungerLevel = 100;
        happinessLevel -= 20;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Digital Pet')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            if (petName == "Your Pet")
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 32.0,
                  vertical: 8.0,
                ),
                child: Column(
                  children: [
                    TextField(
                      decoration: InputDecoration(
                        labelText: 'Enter your pet\'s name',
                        border: OutlineInputBorder(),
                      ),
                      onSubmitted: (value) {
                        setState(() {
                          petName = value;
                        });
                      },
                    ),
                    SizedBox(height: 8.0),
                    ElevatedButton(
                      onPressed: () {
                        if (petName.trim().isEmpty) {
                          setState(() {
                            petName = "Your Pet";
                          });
                        }
                        FocusScope.of(context).unfocus();
                      },
                      child: Text('Confirm Name'),
                    ),
                    SizedBox(height: 16.0),
                  ],
                ),
              ),
            Container(
              color: petColor, // Set your desired background color here
              padding: EdgeInsets.all(8.0), // Optional: add some padding
              child: Image.asset(
                'assets/GSU-Pantherhead.png',
                height: 120,
                width: 120,
              ),
            ),
            SizedBox(height: 16.0),
            Text('Mood: $petMood', style: TextStyle(fontSize: 20.0)),
            SizedBox(height: 16.0),
            petIcon,
            SizedBox(height: 16.0),
            Text('Name: $petName', style: TextStyle(fontSize: 20.0)),
            SizedBox(height: 16.0),
            Text(
              'Happiness Level: $happinessLevel',
              style: TextStyle(fontSize: 20.0),
            ),
            SizedBox(height: 16.0),
            Text(
              'Hunger Level: $hungerLevel',
              style: TextStyle(fontSize: 20.0),
            ),
            SizedBox(height: 32.0),
            ElevatedButton(
              onPressed: _playWithPet,
              child: Text('Play with Your Pet'),
            ),
            SizedBox(height: 16.0),
            ElevatedButton(onPressed: _feedPet, child: Text('Feed Your Pet')),
          ],
        ),
      ),
    );
  }
}
