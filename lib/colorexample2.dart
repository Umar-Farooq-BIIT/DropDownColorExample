import 'package:flutter/material.dart';
class ColorManger
{
  String name;
  Color color;
  ColorManger({required this.color,required this.name});
}
List<ColorManger> colorPalete=[
 ColorManger(color: Colors.white, name: 'White'),
 ColorManger(color: Colors.red, name: 'Red'),
 ColorManger(color: Colors.orange, name: 'Orange')
];

class ColorMangerExample extends StatefulWidget {
  const ColorMangerExample({super.key});

  @override
  State<ColorMangerExample> createState() => _ColorMangerExampleState();
}

class _ColorMangerExampleState extends State<ColorMangerExample> {

 
 ColorManger? _selectedColor;
  List<DropdownMenuItem<ColorManger>> getItems()
  {
    List<DropdownMenuItem<ColorManger>> itemList=[];
    for(ColorManger color in colorPalete)
    {
      var newItem=DropdownMenuItem(
        value:color, child:Text(color.name));
      itemList.add(newItem);
    }
    return itemList;
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Color Selection'),),
      backgroundColor: _selectedColor==null?Colors.white:_selectedColor!.color,
      body: Padding(padding: 
      EdgeInsets.all(15),
      child: Container(
        height: 50,
        width: 200,
        decoration: BoxDecoration(border: Border.all()),
        child: DropdownButton(
          isExpanded: true,
          value:_selectedColor,
         items: getItems(), 
        
          onChanged: (ColorManger? color){
            _selectedColor=color;
            setState(() {
              
            });
          }),
      ),
      ),
    );
  }
}