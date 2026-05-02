import 'package:flutter/material.dart';

class BoradingScreen extends StatelessWidget {
  const BoradingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: SingleChildScrollView(
        child: Column(
          children: [



            Container(
              margin: EdgeInsets.only(top: 100, left: 50, right: 50),
              child: Image.asset('assets/images/bo_im.png'),
            ),

            Container(
              alignment: Alignment.center,
              child: Text(
                'Fast and responsibily \n delivery by our courir ',
                style: TextStyle(
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                ),
              ),
            ),


            Container(
              margin: EdgeInsets.only(top: 50, left: 0, right: 0),
              alignment: Alignment.center,
              child: Text(
                'Lorem ipsum dolor sit amet, consectetur \n adipiscing elit, sed do eiusmod tempor ',
                style: TextStyle(
                  color: Colors.black,
                  fontWeight: FontWeight.w300,
                  fontSize: 14,
                ),
              ),
            ),


            Container(
              margin: EdgeInsets.only(top: 100, left: 0, right: 0),
              child:ElevatedButton(
                onPressed: () {
                  // هنا تكتبين الأكشن الذي سيحدث عند الضغط على الزر
                  print('تم الضغط على الزر!');
                },
                child: Text('Create an account'),
              ),
            ),


            Container(
              margin: EdgeInsets.only(top: 100, left: 0, right: 0),
              child:ElevatedButton(
                onPressed: () {
                  // هنا تكتبين الأكشن الذي سيحدث عند الضغط على الزر
                  print('تم الضغط على الزر!');
                },
                child: Text('Login'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
