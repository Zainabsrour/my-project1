import 'package:flutter/material.dart';
import 'dart:math';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Password Generator',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: PasswordGeneratorScreen(),
    );
  }
}

class PasswordGeneratorScreen extends StatefulWidget {
  @override
  _PasswordGeneratorScreenState createState() => _PasswordGeneratorScreenState();
}

class _PasswordGeneratorScreenState extends State<PasswordGeneratorScreen> {
  // Variables to store user settings
  double passwordLength = 10;
  bool lowercase = false;
  bool uppercase = false;
  bool numbers = false;
  bool symbols = false;
  bool excludeDuplicates = false;
  bool includeSpaces = false;
  String generatedPassword = '';

  // Function to generate password
  void generatePassword() {
    // Check if at least one character type is selected
    if (!lowercase && !uppercase && !numbers && !symbols) {
      setState(() {
        generatedPassword = 'Please select at least one option';
      });
      return;
    }

    // Build character pool based on user selections
    String chars = '';
    if (lowercase) chars += 'abcdefghijklmnopqrstuvwxyz';
    if (uppercase) chars += 'ABCDEFGHIJKLMNOPQRSTUVWXYZ';
    if (numbers) chars += '0123456789';
    if (symbols) chars += '!\$^+';
    if (includeSpaces) chars += ' ';

    // Check if character pool is not empty
    if (chars.isEmpty) {
      setState(() {
        generatedPassword = 'No characters available';
      });
      return;
    }

    final random = Random();
    String password = '';

    // Generate password character by character
    for (int i = 0; i < passwordLength; i++) {
      if (excludeDuplicates && password.isNotEmpty) {
        // Remove already used characters from available pool
        String availableChars = chars;
        for (int j = 0; j < password.length; j++) {
          availableChars = availableChars.replaceAll(password[j], '');
        }
        if (availableChars.isEmpty) {
          // If no unique characters left, reuse all characters
          availableChars = chars;
        }
        password += availableChars[random.nextInt(availableChars.length)];
      } else {
        // Add random character from available pool
        password += chars[random.nextInt(chars.length)];
      }
    }

    // Update UI with generated password
    setState(() {
      generatedPassword = password;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blue[50],
      body: SingleChildScrollView(
          padding: EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // App Title
              Center(
                child: Text(
                  'Password Generator',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.blue[800],
                  ),
                ),
              ),
              SizedBox(height: 30),

              // Password Length Section
              Text(
                'Password Length',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 10),
              Text(
                passwordLength.round().toString(),
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.blue[700],
                ),
              ),
              Slider(
                value: passwordLength,
                min: 1,
                max: 50,
                divisions: 49,
                onChanged: (value) {
                  setState(() {
                    passwordLength = value;
                  });
                },
              ),
              SizedBox(height: 20),

              // Divider Line
              Divider(
                color: Colors.grey[400],
                thickness: 1,
              ),
              SizedBox(height: 20),

              // Password Settings Section
              Text(
                'Password Settings',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 15),

              // Checkboxes for character types
              CheckboxListTile(
                title: Text('Lowercase (a-z)'),
                value: lowercase,
                onChanged: (value) {
                  setState(() {
                    lowercase = value!;
                  });
                },
              ),
              CheckboxListTile(
                title: Text('Uppercase (A-Z)'),
                value: uppercase,
                onChanged: (value) {
                  setState(() {
                    uppercase = value!;
                  });
                },
              ),
              CheckboxListTile(
                title: Text('Numbers (0-9)'),
                value: numbers,
                onChanged: (value) {
                  setState(() {
                    numbers = value!;
                  });
                },
              ),
              CheckboxListTile(
                title: Text('Symbols (!-\$^+)'),
                value: symbols,
                onChanged: (value) {
                  setState(() {
                    symbols = value!;
                  });
                },
              ),
              CheckboxListTile(
                title: Text('Exclude Duplicate'),
                value: excludeDuplicates,
                onChanged: (value) {
                  setState(() {
                    excludeDuplicates = value!;
                  });
                },
              ),
              CheckboxListTile(
                title: Text('Include Spaces'),
                value: includeSpaces,
                onChanged: (value) {
                  setState(() {
                    includeSpaces = value!;
                  });
                },
              ),
              SizedBox(height: 30),

              // Generate Password Button
              Center(
                child: ElevatedButton(
                  onPressed: generatePassword,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue[700],
                    padding: EdgeInsets.symmetric(horizontal: 40, vertical: 15),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  child: Text(
                    'GENERATE PASSWORD',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
              SizedBox(height: 30),

              // Display Generated Password
              if (generatedPassword.isNotEmpty)
                Container(
                  width: double.infinity,
                  padding: EdgeInsets.all(15),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: Colors.blue[300]!),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Generated Password:',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Colors.blue[800],
                        ),
                      ),
                      SizedBox(height: 10),
                      SelectableText(
                        generatedPassword,
                        style: TextStyle(
                          fontSize: 16,
                          fontFamily: 'Monospace',
                        ),
                      ),
                    ],
                  ),
                ),
            ],
          ),
        ),
    
    );
  }
}