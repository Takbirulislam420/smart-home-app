import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:modern_smart_home/features/home/widgets/smart_device_box.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  //padding
  final double horizontalPadding = 40;
  final double verticalPadding = 15;

  // List of smart devices
  List mySmartDevices = [
    // [deviceName, iconData, powerStatus]
    ["Smart Light", Icons.light_mode, true],
    ["Smart AC", Icons.ac_unit, false],
    ["Smart TV", Icons.tv, true],
    ["Smart Fan", Icons.toys, false],
    ["Smart Speaker", Icons.speaker, true],
    ["Smart Door", Icons.door_front_door, false],
    ["Smart Camera", Icons.videocam, false],
    ["Smart Lock", Icons.lock, true],
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[300],
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // header section
              Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: horizontalPadding,
                  vertical: verticalPadding,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Icon(Icons.menu, size: 45),
                    Icon(Icons.person, size: 45),
                  ],
                ),
              ),
              SizedBox(height: 5),
              // Text section
              Padding(
                padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Welcome Home",
                      style: TextStyle(fontSize: 20, color: Colors.grey[700]),
                    ),
                    Text(
                      "Make your life easy",
                      style: GoogleFonts.bebasNeue(
                        fontSize: 40,
                        color: Colors.blueGrey[700],
                        letterSpacing: 1,
                      ),
                    ),
                  ],
                ),
              ),
              // Full example with all parameters
              Padding(
                padding:  EdgeInsets.symmetric(horizontal: horizontalPadding),
                child: const Divider(
                  key: ValueKey('myDivider'),
                  height: 30, // total space (line + margins)
                  thickness: 2, // line thickness
                  // indent: 20, // space from left edge
                  // endIndent: 20, // space from right edge
                  color: Colors.red, // line color
                  //radius: BorderRadius.all(Radius.circular(8)), // rounded corners
                ),
              ),
              // smart device + grid
              Padding(
                padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
                child: Text(
                  "Smart Device",
                  style: TextStyle(fontSize: 24, color: Colors.grey[800]),
                ),
              ),
              GridView.builder(
                physics: const NeverScrollableScrollPhysics(),
                padding: EdgeInsets.all(33),
                shrinkWrap: true,
                itemCount: mySmartDevices.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: 10,
                  crossAxisSpacing: 10,
                  childAspectRatio: 1 / 1.2,
                ),
                itemBuilder: (context, index) {
                  return SmartDeviceBox(
                    smartDeviceName: mySmartDevices[index][0],
                    deviceIcon: mySmartDevices[index][1],
                    powerOn: mySmartDevices[index][2],
                    onChanged: (newValue) {
                      setState(() {
                        mySmartDevices[index][2] = newValue;
                      });
                    },
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
