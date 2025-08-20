import 'package:flutter/material.dart';
import 'color.dart';
import 'result.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  bool isMale = true;
  double height = 180;
  int weight = 50;
  int age = 24;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.backgroundcolor,
      appBar: AppBar(
        title: Text('Bmindex', style: TextStyle(color: AppColor.whitecolor)),
        backgroundColor: AppColor.backgroundcolor,
        elevation: 0,
      ),
      body: Column(
        children: [
          // Gender
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              GestureDetector(
                onTap: () => setState(() => isMale = true),
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                    color: isMale ? AppColor.secondcolor : AppColor.grycolor,
                  ),
                  width: 150,
                  height: 150,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.male, color: AppColor.whitecolor, size: 50),
                      Text('male',
                          style: TextStyle(
                              color: AppColor.whitecolor, fontSize: 15)),
                    ],
                  ),
                ),
              ),
              SizedBox(width: 10),
              GestureDetector(
                onTap: () => setState(() => isMale = false),
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                    color: !isMale ? AppColor.secondcolor : AppColor.grycolor,
                  ),
                  width: 150,
                  height: 150,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.female, color: AppColor.whitecolor, size: 50),
                      Text('female',
                          style: TextStyle(
                              color: AppColor.whitecolor, fontSize: 15)),
                    ],
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 20),

          // Height
          Container(
            width: 300,
            height: 150,
            decoration: BoxDecoration(
                color: AppColor.grycolor,
                borderRadius: BorderRadius.circular(16)),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text('Height', style: TextStyle(color: AppColor.whitecolor)),
                Text('${height.toInt()} cm',
                    style: TextStyle(
                        color: AppColor.whitecolor,
                        fontSize: 30,
                        fontWeight: FontWeight.bold)),
                Slider(
                  value: height,
                  min: 100,
                  max: 220,
                  activeColor: AppColor.secondcolor,
                  onChanged: (value) {
                    setState(() {
                      height = value;
                    });
                  },
                )
              ],
            ),
          ),
          SizedBox(height: 20),

          // Weight & Age
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                    color: AppColor.grycolor),
                width: 150,
                height: 150,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text('Weight',
                        style: TextStyle(
                            color: AppColor.whitecolor, fontSize: 15)),
                    Text('$weight',
                        style: TextStyle(
                            color: AppColor.whitecolor,
                            fontSize: 30,
                            fontWeight: FontWeight.bold)),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        IconButton(
                          onPressed: () =>
                              setState(() => weight > 10 ? weight-- : weight),
                          icon: Icon(Icons.remove, color: AppColor.whitecolor),
                        ),
                        IconButton(
                          onPressed: () => setState(() => weight++),
                          icon: Icon(Icons.add, color: AppColor.whitecolor),
                        ),
                      ],
                    )
                  ],
                ),
              ),
              SizedBox(width: 10),
              Container(
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                    color: AppColor.grycolor),
                width: 150,
                height: 150,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text('Age',
                        style: TextStyle(
                            color: AppColor.whitecolor, fontSize: 15)),
                    Text('$age',
                        style: TextStyle(
                            color: AppColor.whitecolor,
                            fontSize: 30,
                            fontWeight: FontWeight.bold)),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        IconButton(
                          onPressed: () =>
                              setState(() => age > 5 ? age-- : age),
                          icon: Icon(Icons.remove, color: AppColor.whitecolor),
                        ),
                        IconButton(
                          onPressed: () => setState(() => age++),
                          icon: Icon(Icons.add, color: AppColor.whitecolor),
                        ),
                      ],
                    )
                  ],
                ),
              ),
            ],
          ),

          SizedBox(height: 20),
          // button
          SizedBox(
            width: double.infinity,
            height: 50,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColor.secondcolor,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              onPressed: () {
                double bmi = weight / ((height / 100) * (height / 100));
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => ResultScreen(bmi: bmi),
                  ),
                );
              },
              child: Text(
                'Calculate',
                style: TextStyle(
                  color: AppColor.whitecolor,
                  fontSize: 18,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
