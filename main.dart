import 'dart:typed_data';

import 'package:flutter/material.dart';

void main() {
  runApp(MainApp());

}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: BottomNavExample(),
      title: 'FlutterDemo',
      theme:ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.pinkAccent)
      ) ,
    );
  }
}

// class SecondApp extends StatefulWidget{
//   @override
//   State<StatefulWidget> createState() {
//     return SecondAppState();
//
//   }
// }
class BottomNavExample extends StatefulWidget {
  const BottomNavExample({super.key});

  @override
  State<BottomNavExample> createState() => _BottomNavExampleState();
}

class _BottomNavExampleState extends State<BottomNavExample> {
  int currentindex = 0;
  String title = "Home";

  final List<Widget>pages=[
    const HomePage(),
    const SearchPage(),
    const ProfilePage(),
  ];
  void onItemTapped(int index){
    setState(() {
      currentindex=index;
    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: pages[currentindex],
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: Colors.lightGreenAccent,
        onTap: onItemTapped,
        items: const[
          BottomNavigationBarItem(icon:Icon(Icons.home_outlined),label: "Home"),
          BottomNavigationBarItem(icon:Icon(Icons.search),label: "Search"),
          BottomNavigationBarItem(icon:Icon(Icons.person),label: "Profile"),

        ],
      ),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(child: Text("Homepage")),
    );
  }
}
class SearchPage extends StatelessWidget {
  const SearchPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
            centerTitle: true,
            toolbarHeight:120,
            title: Column(
              children: [
                Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Center(child: Text("Search Result")),
                    SizedBox(height: 5,),
                    Padding(
                        padding: const EdgeInsets.all(18.0),
                        child:
                        SizedBox(
                          height: 40,
                          child: TextField(decoration: InputDecoration(labelText: "search",
                              filled:true,
                              fillColor:Colors.white,
                              border: OutlineInputBorder(),
                              prefixIcon: Icon(Icons.arrow_back_sharp),
                              suffixIcon: Row(
                                mainAxisAlignment: MainAxisAlignment.end,
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Icon(Icons.drag_handle),
                                  Icon(Icons.search),
                                  Icon(Icons.settings),
                                ],
                              )
                          ),
                          ),
                        )
                    )
                  ],
                ),
              ],
            ),
            backgroundColor: Colors.lightGreenAccent
        ),
        body:SingleChildScrollView(
          child:  Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SizedBox(height: 40,),
                  Padding(
                    padding: const EdgeInsets.all(8.0),

                    child:
                    Row(
                      children: [
                        SizedBox(height: 40,),
                        CircleAvatar(radius: 30,
                          backgroundImage: NetworkImage('assets/cat.jpg'),
                        ),
                      ],
                    ),
                  ),
                  Column(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      SizedBox(height: 40,),
                      Text("Lorem ipusem",style: TextStyle(fontSize: 15),),
                      Text("Lorem ipusm dolor sit amet",style: TextStyle(fontSize: 10)),
                      Text("Conseteturf sadipscing eliter,set",style: TextStyle(fontSize: 10)),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround, // Aligns icons horizontally
                        children: <Widget>[
                          Icon(Icons.star, color: Colors.yellowAccent,size: 15,),
                          SizedBox(width: 5), // Adds space between icons
                          Icon(Icons.star, color: Colors.yellowAccent,size: 15,),
                          SizedBox(width: 5),
                          Icon(Icons.star, color: Colors.yellowAccent,size: 15,),
                          SizedBox(width: 5),
                          Icon(Icons.star, color: Colors.yellowAccent,size: 15,),
                          SizedBox(width: 5),
                          Icon(Icons.star_half_sharp, color: Colors.yellowAccent,size: 15,),
                          SizedBox(width: 5),
                          Text("49. 09.05/Pm",style: TextStyle(fontSize: 10)
                          )
                        ],
                      ),


                      SizedBox(height: 30,)

                    ],
                  ),
                ],
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SizedBox(
                    width: 130,
                    height: 30,
                    child: ElevatedButton(
                      child: Text('PROFILE',),
                      onPressed: () {
                      },
                      style: ElevatedButton.styleFrom(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10.0),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(
                    width: 130,
                    height: 30,
                    child: ElevatedButton(
                      child: Text('HIRE'),
                      onPressed: () {
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.lightGreenAccent,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10.0),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 50,),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [

                  SizedBox(height: 40,),
                  Padding(
                    padding: const EdgeInsets.all(8.0),

                    child: Row(
                      children: [
                        SizedBox(height: 40,),
                        CircleAvatar(radius: 30,
                          backgroundImage: NetworkImage('assets/puppy.jpg'),
                        ),
                      ],
                    ),
                  ),
                  Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text("Lorem ipusem",style: TextStyle(fontSize: 15),),
                      Text("Lorem ipusm dolor sit amet",style: TextStyle(fontSize: 10),),
                      Text("Conseteturf sadipscing eliter,set",style: TextStyle(fontSize: 10),),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.center, // Aligns icons horizontally
                        children: <Widget>[
                          Icon(Icons.star, color: Colors.yellowAccent,size: 15,),
                          SizedBox(width: 5), // Adds space between icons
                          Icon(Icons.star, color: Colors.yellowAccent,size: 15,),
                          SizedBox(width: 5),
                          Icon(Icons.star, color: Colors.yellowAccent,size: 15,),
                          SizedBox(width: 5),
                          Icon(Icons.star, color: Colors.yellowAccent,size: 15,),
                          SizedBox(width: 5),
                          Icon(Icons.star_half_sharp, color: Colors.yellowAccent,size: 15,),
                          SizedBox(width: 5),
                          Text("49. 09.05/Pm",style: TextStyle(fontSize: 10),)
                        ],
                      ),
                      SizedBox(height: 30,)
                    ],
                  ),
                ],
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SizedBox(
                    width: 130,
                    height: 30,
                    child: ElevatedButton(
                      child: Text('PROFILE',),
                      onPressed: () {
                      },
                      style: ElevatedButton.styleFrom(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10.0),
                        ),
                      ),

                    ),
                  ),
                  SizedBox(
                    width: 130,
                    height: 30,
                    child: ElevatedButton(
                      child: Text('HIRE'),
                      onPressed: () {
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.lightGreenAccent,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10.0),
                        ),
                      ),
                    ),
                  ),
                ],
              ),

            ],
          ),
        )
    );

  }
}

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(child: Text("ProfilePage")),
    );
  }
}



class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  Widget build(BuildContext context) {
    return  Scaffold(
        body:Padding(
          padding: const EdgeInsets.all(58),
          child: SingleChildScrollView(
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Icon(Icons.call,color: Colors.grey) ,
                    Icon(Icons.route,color: Colors.grey),
                    Icon(Icons.share,color: Colors.grey),
                  ],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Text("CALL"),
                    Text("ROUTE"),
                    Text("SHARE"),
                  ],
                ),
                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SizedBox(height: 10,),
                    Text("Lake Oeschinen lies at the foot of the "
                        "Blüemlisalp in the Bernese Alps. Situated 1,578 "
                        "meters above sea level, it is one of the larger "
                        "Alpine Lakes. A gondola ride from Kandersteg, followed by a half-hour walk through pastures"
                        " and pine forest, leads you to the lake, which warms to 20 degrees Celsius in the summer. Activitie"
                        "s enjoyed here include rowing, and"),
                  ],
                )

              ],
            ),
          ),
        ),
        endDrawer: Drawer(
          child: ListView(
            children: [
              Column(
                children: [
                  ListTile(
                    onTap: (){
                      print("LogIn");
                    },
                    title: Text("LogIn"),leading: Icon(Icons.login),
                  ),
                  ListTile(
                    onTap: (){
                      print("Messages");
                    },
                    title: Text("Messages"),leading: Icon(Icons.inbox),
                  ),
                  ListTile(
                    onTap: (){
                      print("Settings");
                    },
                    title: Text("Settings"),leading: Icon(Icons.settings),
                  ),
                  ListTile(
                    onTap: (){
                      print("Deleted");
                    },
                    title: Text("Delete"),leading: Icon(Icons.delete),
                  ),
                  ListTile(
                    onTap: (){
                      print("My Account");
                    },
                    title: Text("My Account"),leading: Icon(Icons.person),
                  ),
                ],
              )
            ],
          ),
        ),
        appBar:AppBar(
          iconTheme: IconThemeData(
            size: 50,
          ),
          title: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("Oeschinen Lake Ground",style: TextStyle(fontWeight: FontWeight.bold),),
              Text(
                "Kandersteg, Switzerland",style: TextStyle(fontSize: 15,color: Colors.grey),
              ),
            ],
          ),


        )
    );
  }
}

