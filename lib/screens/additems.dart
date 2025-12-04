import 'package:flutter/material.dart';
import 'package:grocylist/model/items_model.dart';
import 'package:grocylist/functions/functions.dart';
class AddScreen extends StatefulWidget {
  const AddScreen({super.key});
  @override
  State<AddScreen> createState() => _AddScreenState();
}

class _AddScreenState extends State<AddScreen> {
    Widget buildoption(TextEditingController controller,String label, String hint){
      return TextField(
        controller: controller,
        style:TextStyle(color:Colors.black),
        decoration: InputDecoration(
          labelText: label,
          labelStyle: TextStyle(color:Colors.black),
          hintText:hint,
          hintStyle:TextStyle(color:Colors.black),
        ),
      );
    }
  TextEditingController namecntrl= TextEditingController();
  TextEditingController catgrycntrl = TextEditingController();
  TextEditingController cntrl= TextEditingController();
  TextEditingController pricecntrl= TextEditingController();
  @override
  void dispose(){
    namecntrl.dispose();
    catgrycntrl.dispose();
    cntrl.dispose();
    pricecntrl.dispose();
    super.dispose();
  }

  void _saveItem() async{
    final item = ItemsModel(
      name: namecntrl.text.trim(), 
    category: catgrycntrl.text.trim(), 
    quantity: cntrl.text.trim(), 
    price: int.tryParse(pricecntrl.text.trim()) ?? 0,
    );
    await addItem(item);
    Navigator.pop(context);
  }
  @override
  Widget build(BuildContext context) { 
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(title: Text("Add Items",style:TextStyle(fontSize: 32),),
      backgroundColor: Colors.white,
      ),
      body: Container(
        margin: EdgeInsets.all(20),
        height:double.infinity,
        width:double.infinity,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          border:Border.all(color:Colors.white,width:2),
        ),
        child: Padding(padding: EdgeInsets.all(10),
        child: Center(
        child: ListView(
          children:[
            buildoption(namecntrl, "Name:", "Enter grocery name"),
            SizedBox(height: 10,),
            buildoption(catgrycntrl, "Category:", "Enter item category"),
            SizedBox(height: 10,),
            buildoption(cntrl, "Quantity:", "Enter grocery quantity"),
            SizedBox(height: 10,),
            buildoption(pricecntrl, "Price:", "Enter price"),
            const SizedBox(height:70),
            ElevatedButton(
              style: ButtonStyle(
              foregroundColor: WidgetStateProperty.all(Colors.white),
              backgroundColor: WidgetStateProperty.all( const Color.fromRGBO(255, 179, 0, 1) ),),
              onPressed: _saveItem,
            child: Text('SAVE'))
          ],
        ),
        ),
      ),
      ),
      );
  }
}