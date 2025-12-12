import 'package:calculator_app/functionality.dart';
import 'package:flutter/material.dart';
import 'package:calculator_app/buttons.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.only(bottom: 20, left: 6, right: 6),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.end,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              reverse: true,
              child: Text(
                Functionality.myInput,
                style: TextStyle(fontSize: 50, fontWeight: FontWeight.bold),
              ),
            ),
            Wrap(
              children: Buttons.allButtons
                  .map(
                    (e) => Padding(
                      padding: const EdgeInsets.all(4.0),
                      child: OutlinedButton(
                        style: OutlinedButton.styleFrom(
                          fixedSize: e != "0"
                              ? Size(screenWidth * .22, 80)
                              : Size(screenWidth * .46, 80),
                          backgroundColor: Buttons.topRowButtons.contains(e)
                              ? Colors.grey
                              : Buttons.operatorButtons.contains(e)
                              ? Colors.orangeAccent
                              : Colors.grey.shade900,

                          side: BorderSide.none,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadiusGeometry.circular(40),
                          ),
                        ),
                        onPressed: () {
                          Functionality.appendInput(e, setState);
                        },
                        child: Text(
                          e,
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 25,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  )
                  .toList(),
            ),
          ],
        ),
      ),
    );
  }
}
