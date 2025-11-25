import 'package:flutter/material.dart';
import '../models/Recept.dart';


class ReceptCard extends StatelessWidget {
  final Recept recept;

  const ReceptCard({super.key, required this.recept});

  @override
  Widget build(BuildContext context)
  {
    return GestureDetector(
      onTap: ()
      {
        Navigator.pushNamed(context, "/byCategory", arguments: recept);
      },

      child: Card(
        shape: RoundedRectangleBorder(
          side: BorderSide(color: Colors.black26, width: 3),
          borderRadius: BorderRadius.circular(12)
        ),

      child: Padding(
        padding: EdgeInsets.all(10),
        child: Column(
          children:
          [
            Text(recept.name, style: TextStyle(fontSize: 20)),
            Divider(),
            Expanded(child: Image.network(recept.img)),
            Divider(),
            SizedBox(
              height: 50,
              child: SingleChildScrollView(
                child: Text(recept.desc,style: TextStyle(fontSize: 16),),
              ),
            ),
          ],
        ),
      ),
      ),
    );
  }


}