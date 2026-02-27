import 'package:flutter/material.dart';

class ColorExample extends StatefulWidget {
  const ColorExample({super.key});

  @override
  State<ColorExample> createState() => _ColorExampleState();
}

class _ColorExampleState extends State<ColorExample> {
  List<String> colorList=["White","Orange","Pink","Blue"];
  String selectedColor="White";
  Color scaffoldColor=Colors.white;
  List<DropdownMenuItem<String>> getItems()
  {
    List<DropdownMenuItem<String>> itemList=[];
    for(String colorName in colorList)
    {
      var newItem=DropdownMenuItem(value:colorName, child:Text(colorName));
      itemList.add(newItem);
    }
    return itemList;
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Color Selection'),),
      backgroundColor: scaffoldColor,
      body: Padding(padding: 
      EdgeInsets.all(15),
      child: Container(
        height: 50,
        width: 200,
        decoration: BoxDecoration(border: Border.all()),
        child: DropdownButton(
          isExpanded: true,
          value: selectedColor,
         // items: getItems(), 
         items: colorList.map((colorName)=>
         DropdownMenuItem(value:colorName, child:Text(colorName))
         ).toList(),
          
          onChanged: (String? color){
            selectedColor=color!;
            if(selectedColor=="White")
            scaffoldColor=Colors.white;
            else if(selectedColor=="Orange")
            scaffoldColor=Colors.orange;
            else if(selectedColor=="Pink")
            scaffoldColor=Colors.pink;
            else if(selectedColor=="Blue")
            scaffoldColor=Colors.blue;
            setState(() {
              
            });
          }),
      ),
      ),
    );
  }
}