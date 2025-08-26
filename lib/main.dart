import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

void main() => runApp(MyApp());

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'HTTP GET Demo',
      home: HttpGetDemo(),
    );
  }
}

class HttpGetDemo extends StatefulWidget {
  @override
  _HttpGetDemoState createState() => _HttpGetDemoState();
}

class _HttpGetDemoState extends State<HttpGetDemo> {
  String _response = 'Press the button to fetch data';

  Future<void> _fetchData() async {
    final url = Uri.parse('https://proj-latest.onrender.com/users');
    try {
      final res = await http.get(url);
      setState(() {
        _response = res.body;
      });
    } catch (e) {
      setState(() {
        _response = 'Error: $e';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('HTTP GET Demo')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            ElevatedButton(
              onPressed: _fetchData,
              child: Text('Fetch Data'),
            ),
            SizedBox(height: 20),
            Expanded(
              child: SingleChildScrollView(
                child: SelectableText(_response),
              ),
            ),
          ],
        ),
      ),
    );
  }
}