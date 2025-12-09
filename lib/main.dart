import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:state_manage/counter_provider.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      themeMode: ThemeMode.dark,
      darkTheme: ThemeData.dark(),
      theme: ThemeData(),
      home: ChangeNotifierProvider(
        create: (_) => CounterProvider(),
        child: MyHomePage(),
      ),
    );
  }
}

class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Home'), centerTitle: true),
      floatingActionButton: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          FloatingActionButton(
            onPressed: () {
              // Provider.of<CounterProvider>(
              //   context,
              //   listen: false,
              // ).decrementCounter();
              context.read<CounterProvider>().decrementCounter();
            },
            child: Icon(Icons.remove),
          ),
          FloatingActionButton(
            onPressed: () {
              Provider.of<CounterProvider>(
                context,
                listen: false,
              ).incrementCounter();
            },
            child: Icon(Icons.add),
          ),
        ],
      ),
      body: Center(
        child: Consumer<CounterProvider>(
          builder: (ctx, provider, __) {
            return Text(
              // '${ctx.watch<CounterProvider>().getCounter()}',
              '${provider.getCounter()}',
              style: TextStyle(fontSize: 24),
            );
          },
        ),
      ),
    );
  }
}
