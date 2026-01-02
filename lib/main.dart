import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(title: 'DropDown Example', home: App1());
  }
}

class App1 extends StatefulWidget {
  const App1({super.key});

  @override
  State<App1> createState() => _App1State();
}

class _App1State extends State<App1> {
  String? _selectedValue;
  String _displayedValue = '';

  final List<String> _options = ['Apple', 'Orange', 'Mango', 'Banana'];

  void _showSelectedValue() {
    setState(() {
      if (_selectedValue != null) {
        _displayedValue = 'You selected: $_selectedValue';
      } else {
        _displayedValue = 'Please select a value first.';
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Selection Example!')),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            DropdownButton<String>(
              value: _selectedValue,
              hint: Text('Select a fruit'),
              isExpanded: true,
              items: _options.map((String value) {
                return DropdownMenuItem<String>(
                  value: value,
                  child: Text(value),
                );
              }).toList(),
              onChanged: (String? newValue) {
                setState(() {
                  _selectedValue = newValue;
                });
              },
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: _showSelectedValue,
              child: Text('Show Selected Value'),
            ),
            SizedBox(height: 20),
            Text(
              _displayedValue,
              style: TextStyle(fontSize: 18, color: Colors.teal),
            ),
          ],
        ),
      ),
    );
  }
}
