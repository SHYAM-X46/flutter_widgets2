import 'package:flutter/material.dart';

class HomePageScreen extends StatefulWidget {
  const HomePageScreen({super.key});

  @override
  State<HomePageScreen> createState() => _HomePageScreenState();
}

class _HomePageScreenState extends State<HomePageScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: const Text(
          "Myapp",
          style: TextStyle(color: Colors.white),
        ),
      ),

      // ✅ Drawer must be here
      drawer: Drawer(
        child: ListView(
          children: const [
            DrawerHeader(child: Text('Menu')),
            ListTile(title: Text('Home')),
          ],
        ),
      ),

      body: SingleChildScrollView( //  prevents overflow
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              // ROW + FLEXIBLE
              Row(
                children: [
                  Flexible(
                    flex: 2,
                    child: Container(
                      height: 50,
                      color: Colors.green,
                    ),
                  ),
                  Flexible(
                    flex: 1,
                    child: Container(
                      height: 50,
                      color: Colors.yellow,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 10),

              const Align(
                alignment: Alignment.centerRight,
                child: Text('Bottom Right'),
              ),

              const SizedBox(height: 10),

              DecoratedBox(
                decoration: BoxDecoration(
                  color: Colors.orange,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Padding(
                  padding: EdgeInsets.all(16),
                  child: Text('Decorated Box'),
                ),
              ),

              const SizedBox(height: 10),

              const Card(
                elevation: 4,
                child: Padding(
                  padding: EdgeInsets.all(16),
                  child: Text('This is a card'),
                ),
              ),

              const SizedBox(height: 10),

              GestureDetector(
                onTap: () {
                  debugPrint('Tapped');
                },
                child: Container(
                  padding: const EdgeInsets.all(20),
                  color: Colors.lightBlue,
                  child: const Text('Tap Me'),
                ),
              ),

              const SizedBox(height: 10),

              InkWell(
                onTap: () {},
                child: const Padding(
                  padding: EdgeInsets.all(16),
                  child: Text('Tap with Ripple'),
                ),
              ),

              const SizedBox(height: 10),

              Form(
                child: Column(
                  children: [
                    const TextField(),
                    ElevatedButton(
                      onPressed: () {},
                      child: const Text('Submit'),
                    ),
                  ],
                ),
              ),

              Checkbox(value: true, onChanged: (_) {}),
              Switch(value: false, onChanged: (_) {}),

              const ListTile(
                leading: Icon(Icons.person),
                title: Text('John'),
                subtitle: Text('Developer'),
                trailing: Icon(Icons.arrow_forward),
              ),

              const SizedBox(height: 10),

              GridView.count(
                crossAxisCount: 2,
                shrinkWrap: true, // ✅ important
                physics: const NeverScrollableScrollPhysics(),
                children: const [
                  ColoredBox(color: Colors.red),
                  ColoredBox(color: Colors.blue),
                  ColoredBox(color: Colors.green),
                  ColoredBox(color: Colors.yellow),
                ],
              ),

              const SizedBox(height: 10),

              const SafeArea(child: Text('Safe Content')),

              const Visibility(
                visible: true,
                child: Text('Visible Text'),
              ),

              const Icon(Icons.favorite, color: Colors.red, size: 30),

              const CircleAvatar(
                radius: 30,
                child: Text('J'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
