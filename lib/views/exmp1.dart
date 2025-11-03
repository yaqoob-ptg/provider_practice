import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:provider_practice/providers/example1Provider.dart';

class Example1 extends StatefulWidget {
  const Example1({super.key});

  @override
  State<Example1> createState() => _Example1State();
}

class _Example1State extends State<Example1> {
  @override
  Widget build(BuildContext context) {
    // double value = 1;
    // final provider = Provider.of<Example1provider>(context);
    print("rebuild ex 1");
    return Scaffold(
      appBar: AppBar(title: Text("Example 1")),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Consumer<Example1provider>(
            builder: (context, value, child) {
              return Slider(
                value: value.value,
                onChanged: (val) {
                  value.setValue(val);
                },
              );
            },
          ),
          Consumer<Example1provider>(
            builder: (context, value, child) {
              return Padding(
                padding: const EdgeInsets.all(8.0),
                child: Row(
                  children: [
                    Expanded(
                      child: Container(
                        height: 100,
                        decoration: BoxDecoration(
                          border: Border.all(),
                          color: Colors.green.withOpacity(value.value),
                        ),
                        child: Center(child: Text('Container 1')),
                      ),
                    ),
                    Expanded(
                      child: Container(
                        height: 100,
                        decoration: BoxDecoration(
                          border: Border.all(),
                          color: Colors.red.withOpacity(value.value),
                        ),
                        child: Center(child: Text('Container 2')),
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
