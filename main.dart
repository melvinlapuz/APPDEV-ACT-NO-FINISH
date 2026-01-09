import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

void main(){
  runApp(CupertinoApp(
    home: Homepage(),
    debugShowCheckedModeBanner: false,
  ));
}
class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
  bool isLike = false;
  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
        navigationBar: CupertinoNavigationBar(
          leading: Icon(CupertinoIcons.back, color: CupertinoColors.systemGrey,),
          middle: Text("Charlotte Gagne", style: TextStyle(fontSize: 20),),
        ),
        child: SafeArea(child: Padding(
          padding: const EdgeInsets.all(5.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Stack(children: [
                    Image.asset("assets/bg.jpg", height: 250, width: 600,),

                    Positioned(

                        bottom: 0,
                        left: 260,

                    child:
                    ClipRRect(
                      borderRadius: BorderRadius.circular(100),
                      child: Image.asset("assets/prof.jfif", height:100,),)

                    ),

                  ],)

                ],
              ),
              Column(
                children: [
                  Text("Charlotte Gagne", style: TextStyle(fontSize: 28, color: Colors.black),),
                  Text("Art. Travel. Fashion", style: TextStyle(fontSize: 14, color: CupertinoColors.inactiveGray)),
                ],
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Column(
                    children: [
                      Icon(CupertinoIcons.person_badge_plus_fill, color: CupertinoColors.systemGrey, size: 30,),
                      Text("Add Friend")
                    ],
                  ),
                  Column(
                    children: [
                      Icon(CupertinoIcons.folder_badge_plus, color: CupertinoColors.systemGrey, size: 30,),
                      Text("Follow")
                    ],
                  ),
                  Column(
                    children: [
                      Icon(Icons.messenger, color: CupertinoColors.systemGrey, size: 30,),
                      Text("Message")
                    ],
                  ),
                  Column(
                    children: [
                      Icon(CupertinoIcons.ellipsis_circle_fill, color: CupertinoColors.black, size: 30,),
                      Text("More")

                    ],
                  ),
                ],
              ),
              Padding(
                padding: const EdgeInsets.all(10),
                child: Column(
                  children: [
                    Row(
                      children: [
                        Icon(CupertinoIcons.briefcase_fill, color: Colors.grey, size: 30,),
                        SizedBox(width: 7,),
                        Text("Works at Uptown Gallery", style: TextStyle(fontSize: 20),),
                      ],
                    ),
                    SizedBox(height: 30,),
                    Row(
                      children: [
                        Icon(CupertinoIcons.house_fill, color: Colors.grey, size: 30,),
                        SizedBox(width: 7,),
                        Text("Lives in San Francisco, California", style: TextStyle(fontSize: 20),),
                      ],
                    ),
                  ],
                ),
              ),

              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    Column(
                      children: [
                        Icon(CupertinoIcons.house, color: CupertinoColors.systemGrey, size: 28,),
                      ],
                    ),
                    Column(
                      children: [
                        Icon(CupertinoIcons.profile_circled, color: CupertinoColors.systemBlue,  size: 28,),
                      ],
                    ),
                    Column(
                      children: [
                        Icon(Icons.people, color: CupertinoColors.systemGrey,  size: 28,),
                      ],
                    ),
                    Column(
                      children: [
                        Icon(CupertinoIcons.bell_fill, color: CupertinoColors.systemGrey,  size: 28,),
                      ],
                    ),
                    Column(
                      children: [
                        Icon(CupertinoIcons.line_horizontal_3, color: CupertinoColors.systemGrey,  size: 28,),
                      ],
                    ),
                  ],
                ),
              )
            ],
          ),
        )));
  }
}