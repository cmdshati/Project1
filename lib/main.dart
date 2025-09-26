// // // // import 'package:flutter/material.dart';
// // // //
// // // // void main(){
// // // //   runApp(const Myapp());
// // // // }
// // // //
// // // // class Myapp extends StatelessWidget {
// // // //   const Myapp({super.key});
// // // //
// // // //   @override
// // // //   Widget build(BuildContext context) {
// // // //     return MaterialApp(
// // // //       title: "My first app",
// // // //       debugShowCheckedModeBanner: false,
// // // //       home: Scaffold(
// // // //         appBar: AppBar(
// // // //           title: const Text("Flutter app"),
// // // //           backgroundColor: Colors.lightGreen,
// // // //         ),
// // // //
// // // //         body: const Center(child: Text("Welcome"),),
// // // //       ),
// // // //     );
// // // //
// // // //   }
// // // // }
// // //
// // //
// // // import 'package:flutter/material.dart';
// // //
// // // void main(){
// // //   runApp(const Myapp());
// // // }
// // //
// // // class Myapp extends StatefulWidget{
// // //   const Myapp({super.key});
// // //
// // //   @override
// // //   State<Myapp> createState()=> _MyappState();
// // //
// // //
// // //
// // //   }
// // //
// // // class _MyappState  extends State<Myapp>{
// // //   int count=0;
// // //
// // //   void increment(){
// // //     setState(() {
// // //       count++;
// // //     });
// // //   }
// // //
// // //
// // //
// // //   @override
// // //   Widget build(BuildContext context) {
// // //        return MaterialApp(
// // //          title: "My app",
// // //          debugShowCheckedModeBanner: false,
// // //          home: Scaffold(
// // //            appBar: AppBar(
// // //              title: const Text("Welcome"),
// // //              backgroundColor: Colors.lightGreen,
// // //            ),
// // //            body:Center
// // //              (child:
// // //            Column(
// // //              mainAxisAlignment: MainAxisAlignment.center,
// // //              children: [
// // //                  const Text("Button Press"),
// // //                const SizedBox(height: 8,),
// // //                Text("$count times",
// // //                style: const TextStyle(
// // //                  fontWeight: FontWeight.w400,
// // //                  fontSize: 8,
// // //                ),),
// // //                const SizedBox(height: 20,),
// // //                ElevatedButton(
// // //                    onPressed:increment,
// // //                    child:const Text("press me"),),
// // //              ],
// // //            ),)
// // //          ),
// // //        );
// // //   }
// // // }
// // //
// //
// //
// import 'package:flutter/material.dart';
//
// void main(){
//   runApp(const Myapp());
// }
//
// class Myapp extends StatefulWidget {
//   const Myapp({super.key});
//
//   @override
//   State<Myapp> createState() => _MyappState();
// }
//
// class _MyappState extends State<Myapp> {
//
//   int _count=0;
//
//   void increment(){
//     setState(() {
//       _count++;
//     });
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return  MaterialApp(
//       debugShowCheckedModeBanner: false,
//       title: "My app",
//       home: Scaffold(
//         backgroundColor: Colors.white10,
//         appBar: AppBar(
//           title:const Center(child: Text("Inventory App")),
//           backgroundColor: Colors.lightGreen,
//         ),
//         body: Padding(
//           padding: const EdgeInsets.symmetric(horizontal: 8.0),
//           child: Center(
//             child: Column(
//               mainAxisAlignment: MainAxisAlignment.center,
//               children: [
//                 const Text(" Button press"),
//                 const SizedBox(height: 8,),
//                 Text("$_count times",
//                   style: const TextStyle(fontWeight: FontWeight.w400,
//                   fontSize: 15,
//                   ),
//                 ),
//                 SizedBox(height: 10,),
//                 ElevatedButton(
//                   onPressed: increment,
//                     child: const Text("Press Button"),),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }
//

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';

void main() {
  runApp(const Myapp());
}

class Myapp extends StatelessWidget {
  const Myapp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Homepage(),
    );
  }
}

class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Flutter layout example"),
        backgroundColor: Colors.lightBlue,
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Text(
            "Hello",
            style: TextStyle(
                fontWeight: FontWeight.w400, fontSize: 20, color: Colors.black),
          ),
          const SizedBox(
            height: 8,
          ),
          const Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.star,
                color: Colors.red,
              ),
              SizedBox(
                width: 8,
              ),
              Icon(
                Icons.star,
                color: Colors.blue,
              ),
              SizedBox(
                width: 8,
              ),
              Icon(
                Icons.star,
                color: Colors.green,
              ),
            ],
          ),
          const SizedBox(
            height: 8,
          ),
          Container(
            height: 200,
            width: 300,
            margin: const EdgeInsets.all(8.0),
            padding: const EdgeInsets.all(8.0),
            decoration: BoxDecoration(
              color: Colors.amber,
              borderRadius: BorderRadius.circular(25),
              boxShadow: const [
                BoxShadow(
                  color: Colors.black26,
                  blurRadius: 25,
                  offset: Offset(3, 5),
                )
              ],
            ),
            child: const Center(
              child: Text(
                "layout",
                style: TextStyle(
                    fontSize: 100,
                    fontWeight: FontWeight.bold,),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
