import 'package:flutter/material.dart';

// Langkah 1: counter dengan setState.
// State (count) dan logika (count++) tinggal di dalam widget.
class CounterPage extends StatefulWidget {
  const CounterPage({super.key});

  @override
  State<CounterPage> createState() => _CounterPageState();
}

class _CounterPageState extends State<CounterPage> {
  int count = 0;

  @override
  Widget build(BuildContext context) {
    // Setiap setState, seluruh build() ini jalan ulang.
    return Scaffold(
      appBar: AppBar(title: const Text('Counter + setState')),
      body: Center(
        child: Text('$count', style: Theme.of(context).textTheme.displayLarge),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => setState(() => count++),
        child: const Icon(Icons.add),
      ),
    );
  }
}
