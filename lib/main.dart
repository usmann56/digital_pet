import 'dart:async';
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
  Timer? _hungerTimer; // Declare the timer var here with default value
  double energyLevel = 0.5;
  String selectedActivity = 'Play';

  // Duration in multiples of timerPeriodSeconds that is required for a win
  static const int winDuration = 5;
  int _happinessAbove80Seconds = 0;
  bool _hasWon = false;
  static const int timerPeriodSeconds = 3;
  late final int secondsToWin;

  // method to start the hunger timer
  // extracted it as a func so I can manually test also
  void _startHungerTimer() {
    _hungerTimer?.cancel(); // prevent multiple timers
    _hungerTimer = Timer.periodic(Duration(seconds: timerPeriodSeconds), (
      timer,
    ) {
      setState(() {
        // Hunger increases every 30 seconds
        if (timer.tick % 30 == 0) {
          hungerLevel += 5;
          if (hungerLevel > 100) {
            hungerLevel = 100;
            happinessLevel -= 20;
            if (happinessLevel < 10) {
              _showGameOverDialog();
            }
          }
          _updateColorMoodIcon();
          _updateEnergy();
        }

        if (happinessLevel > 80 && !_hasWon) {
          _happinessAbove80Seconds++;
          if (_happinessAbove80Seconds >= winDuration) {
            _hasWon = true;
            // Show a dialog or snackbar
            showDialog(
              context: context,
              builder: (_) => AlertDialog(
                title: Text('Congratulations!'),
                content: Text(
                  'You kept your pet happy for $secondsToWin seconds! You win!',
                ),
                actions: [
                  TextButton(
                    onPressed: () {
                      Navigator.of(context).pop();
                    },
                    child: Text('OK'),
                  ),
                ],
              ),
            );
          }
        } else if (happinessLevel <= 80 && !_hasWon) {
          _happinessAbove80Seconds = 0;
        }
      });
    });
  }

  @override
  void initState() {
    super.initState();
    secondsToWin = winDuration * timerPeriodSeconds;
    _startHungerTimer();
  }

  // override dispose to cancel the timer when the widget is removed
  @override
  void dispose() {
    _hungerTimer?.cancel();
    super.dispose();
  }

  void _playWithPet() {
    setState(() {
      happinessLevel += 10;
      _updateHunger();
      _updateColorMoodIcon();
      _updateEnergy();
    });
  }

  void _feedPet() {
    setState(() {
      hungerLevel -= 10;
      _updateHappiness();
      _updateColorMoodIcon();
      _updateEnergy();
    });
  }

  void _updateColorMoodIcon() {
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

  void _updateEnergy() {
    setState(() {
      energyLevel = ((happinessLevel + (100 - hungerLevel)) / 200);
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
        if (happinessLevel < 10) {
          _showGameOverDialog();
        }
      }
    });
  }

  _showGameOverDialog() {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text('You Lost!'),
        content: Text(
          'Your pet is too unhappy. Try to keep it happier next time!',
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.of(context).pop();
            },
            child: Text('I will try again!'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Digital Pet')),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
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
                  color: petColor,
                  padding: EdgeInsets.all(8.0),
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
                // Dropdown menu for selecting an activity
                Column(
                  children: [
                    DropdownButton<String>(
                      value: selectedActivity,
                      items: <String>['Play', 'Feed']
                          .map(
                            (String value) => DropdownMenuItem<String>(
                              value: value,
                              child: Text(value),
                            ),
                          )
                          .toList(),
                      onChanged: (String? newValue) {
                        if (newValue != null) {
                          setState(() {
                            selectedActivity = newValue;
                          });
                        }
                      },
                    ),
                    SizedBox(height: 16.0),
                    ElevatedButton(
                      onPressed: () {
                        if (selectedActivity == 'Play') {
                          _playWithPet();
                        } else if (selectedActivity == 'Feed') {
                          _feedPet();
                        }
                      },
                      child: Text('Confirm Activity'),
                    ),
                  ],
                ),
                SizedBox(height: 32.0),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 32.0),
                  child: Column(
                    children: [
                      Text(
                        'Energy',
                        style: TextStyle(
                          fontSize: 18.0,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 8.0),
                      LinearProgressIndicator(
                        value: energyLevel,
                        minHeight: 16,
                        backgroundColor: Colors.grey[300],
                        valueColor: AlwaysStoppedAnimation<Color>(
                          Colors.blueAccent,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
