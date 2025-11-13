import 'dart:math';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class SmartDeviceBox extends StatefulWidget {
  final String smartDeviceName;
  final IconData deviceIcon;
  final bool powerOn;
  final void Function(bool)? onChanged;
  const SmartDeviceBox({
    super.key,
    required this.smartDeviceName,
    required this.deviceIcon,
    required this.powerOn,
    required this.onChanged,
  });

  @override
  State<SmartDeviceBox> createState() => _SmartDeviceBoxState();
}

class _SmartDeviceBoxState extends State<SmartDeviceBox> {
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: widget.powerOn ? Colors.grey[900] : Colors.grey[100],
        borderRadius: BorderRadius.circular(24),
      ),
      padding: EdgeInsets.symmetric(vertical: 25),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Icon(
            widget.deviceIcon,
            size: 50,
            color: widget.powerOn ? Colors.white : Colors.black,
          ),
          Row(
            children: [
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.only(left: 25),
                  child: Text(
                    widget.smartDeviceName,
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: widget.powerOn ? Colors.white : Colors.black,
                    ),
                  ),
                ),
              ),
              Transform.rotate(
                angle: pi / 2,
                child: CupertinoSwitch(
                  value: widget.powerOn,
                  onChanged: widget.onChanged,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
