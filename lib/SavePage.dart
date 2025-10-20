import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
// class SavePage extends StatelessWidget {
//   const SavePage({super.key});

//   @overrideflutter
//   Widget build(BuildContext context) {
//     return CircleAvatar(radius: 80.r, child: Text("welcome to Save page"));
//   }
// }
class Savepage extends StatelessWidget {
  const Savepage({super.key});

  @override
  Widget build(BuildContext context) {
    final isPortrait =
        MediaQuery.of(context).orientation == Orientation.portrait;
    return Center(
      child: CircleAvatar(
        radius: 80.r, // responsive circle radius
        backgroundColor: Colors.purple,
        child: isPortrait
            ? Column(
                children: [
                  Text(
                    'Peter',
                    style: TextStyle(fontSize: 20.sp, color: Colors.white),
                  ),
                ],
              )
            : Row(children: [Text("Peter")]),
        // Text(
        //   'Peter',
        //   style: TextStyle(fontSize: 20.sp, color: Colors.white),
        // ),
      ),
    );
  }
}
