import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../components/custom_button.dart';

class FarmPageMain extends StatefulWidget {
  const FarmPageMain({super.key});

  @override
  State<FarmPageMain> createState() => _FarmPageMainState();
}

class _FarmPageMainState extends State<FarmPageMain> {
  int eggCount = 0;
  int chikenCount = 3;
  int totalMoney = 0;

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: const Color(0xFF00008F),
        title: const Text(
          "Ibrahim's Farm",
          style: TextStyle(color: Colors.white),
        ),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          const Spacer(flex: 1),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              Column(
                children: [
                  SvgPicture.asset("assets/icons/egg.svg", height: 150),
                  Text("Eggs: $eggCount"),
                ],
              ),
              Column(
                children: [
                  SvgPicture.asset("assets/icons/chicken.svg", height: 150),
                  Text("chickens: $chikenCount"),
                ],
              ),
            ],
          ),
          const Spacer(flex: 2),
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
            decoration: BoxDecoration(
              border: Border.all(color: Colors.green),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  "$totalMoney",
                  style: const TextStyle(
                    fontSize: 48,
                    color: Colors.green,
                    fontWeight: FontWeight.w300,
                  ),
                ),
                const Text(
                  "\$",
                  style: TextStyle(
                    fontSize: 48,
                    color: Colors.green,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SizedBox(
                width: size.width * 0.4,
                child: CustomButton(
                  buttonText: "Collect Eggs",
                  onPressed: () {
                    setState(() {
                      eggCount = eggCount + chikenCount;
                    });
                  },
                ),
              ),
              const SizedBox(width: 8),
              SizedBox(
                width: size.width * 0.4,
                child: CustomButton(
                  buttonText: "Buy chicken",
                  onPressed: () {
                    //20 usd
                    if (totalMoney >= 20) {
                      setState(() {
                        chikenCount = chikenCount + 1;
                        totalMoney = totalMoney - 20;
                      });
                    }
                  },
                ),
              ),
            ],
          ),
          Center(
            child: GestureDetector(
              onTap: () {
                setState(() {
                  totalMoney = totalMoney + (eggCount * 10);
                  eggCount = 0;
                });
              },
              child: Container(
                width: size.width * 0.8,
                margin: const EdgeInsets.only(top: 20, bottom: 40),
                padding: const EdgeInsets.symmetric(vertical: 10),
                decoration: BoxDecoration(
                  color: Colors.white,
                  border: Border.all(color: const Color(0xFF00008F)),
                  borderRadius: BorderRadius.circular(80),
                ),
                child: const Center(child: Text("Sell Eggs")),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
