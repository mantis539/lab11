import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'radius_model.dart';
import 'control_section.dart';
import 'preview_container.dart';

void main() {
  
  runApp(
    ChangeNotifierProvider(create: (context) => RadiusModel(),
      child: const MyApp(),
    )
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Lab11',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const RadiusConfiguratorScreen(),
    );
  }
}

class RadiusConfiguratorScreen extends StatelessWidget {
  const RadiusConfiguratorScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Lab11'),
        backgroundColor: Colors.blueGrey,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: const <Widget>[
              Padding(
                padding: EdgeInsets.symmetric(vertical: 30.0),
                child: PreviewContainer(),
              ),

              Divider(height: 30, thickness: 2),

              ControlSection(),
            ],
          ),
        ),
      ),
    );
  }
}