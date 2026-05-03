import 'package:e_commerce/widgets/customText.dart';
import 'package:flutter/material.dart';

class ListViewProduct extends StatelessWidget {
  const ListViewProduct({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 350,
      child: ListView.separated(
        separatorBuilder: (context, index) => SizedBox(width: 20),
        itemCount: 5,
        scrollDirection: Axis.horizontal,
        itemBuilder: (context, index) {
          return SizedBox(
            width: MediaQuery.of(context).size.width * .4,
            child: Column(
              children: [
                SizedBox(
                  height: 220,
                  width: MediaQuery.of(context).size.width * .4,
                  child: Image.asset(
                    'assets/images/chaire.png',
                    fit: BoxFit.fill,
                  ),
                ),
                SizedBox(height: 20),
                CustomText(
                  text: "BeoPlay Speaker",
                  fontsize: 22,
                  alignment: Alignment.bottomLeft,
                ),
                SizedBox(height: 10),
                CustomText(
                  text: "Bang and Olufsen",
                  alignment: Alignment.bottomLeft,
                  color: Colors.grey,
                ),
                SizedBox(height: 20),
                CustomText(
                  text: "\$755",
                  alignment: Alignment.bottomLeft,
                  color: Color.fromRGBO(0, 197, 105, 1),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
