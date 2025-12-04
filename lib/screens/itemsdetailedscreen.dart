import 'package:flutter/material.dart';
import 'package:grocylist/model/items_model.dart';
class ItemsdetailedScreen extends StatelessWidget {
  final ItemsModel itemsModel;
  const ItemsdetailedScreen({super.key,required this.itemsModel});
  @override
  Widget build(BuildContext context){
    return Scaffold(
      appBar:AppBar(title:const Text('Item Info',style:TextStyle(fontSize: 22),)),
      body:Column(
        children: [
          Card(child:ListTile(title:Text('Name:${itemsModel.name}'))),
          Card(child:ListTile(title:Text('Category:${itemsModel.category}'))),
          Card(child:ListTile(title:Text('Quantity:${itemsModel.quantity}'))),
          Card(child:ListTile(title:Text('Price:${itemsModel.price.toDouble()}'))),
        ],)

    );
  }
}