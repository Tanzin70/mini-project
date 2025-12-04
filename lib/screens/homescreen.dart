import 'package:flutter/material.dart';
import 'package:grocylist/model/items_model.dart';
import 'package:grocylist/screens/itemsdetailedscreen.dart';
import 'dart:async';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:grocylist/functions/functions.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  Widget textfield(TextEditingController controller, String text) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        TextField(
          controller: controller,
          decoration: InputDecoration(labelText: text),
        ),
      ],
    );
  }

  void editItem(int index, ItemsModel itemsmodel) {
    final nameeditcntrl = TextEditingController(text: itemsmodel.name);
    final catgryeditcntrl = TextEditingController(text: itemsmodel.category);
    final qntityeditcntrl = TextEditingController(text: itemsmodel.quantity);
    final prceditcntrl = TextEditingController(text: itemsmodel.price.toString(),);
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text("Edit Items"),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              textfield(nameeditcntrl, "Name:"),
              textfield(catgryeditcntrl, "Category:"),
              textfield(qntityeditcntrl, "Quantity:"),
              textfield(prceditcntrl, "Price:"),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () async {
                final newtext= ItemsModel(
                  name: nameeditcntrl.text.trim(),
                  category: catgryeditcntrl.text.trim(),
                  quantity: qntityeditcntrl.text.trim(),
                  price: int.tryParse(prceditcntrl.text.trim()) ?? itemsmodel.price,
                );
                await updateItem(index, newtext);
                Navigator.pop(context);
              },
              child: Text("Save"),
            ),
          ],
        );
      },
    );
  }

  PageController pagecntrl = PageController();
  int currentPage = 0;
  List<String> images = [
    'assets/images/banner1.jpg',
    'assets/images/banner2.jpg',
    'assets/images/banner3.jpg',
    'assets/images/banner4.jpg',
    'assets/images/banner5.jpg',
  ];
  @override
  void initState() {
    super.initState();
    Timer.periodic(Duration(seconds: 3), (Timer timer) {
      if (currentPage < images.length - 1) {
        currentPage++;
      } else {
        currentPage = 0;
      }
      pagecntrl.animateToPage(
        currentPage,
        duration: Duration(milliseconds: 300),
        curve: Curves.easeIn,
      );
      setState(() {});
    });
  }

  @override
  void dispose() {
    pagecntrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        leading: Image.asset('assets/images/logo.png'),
      ),
      backgroundColor: Colors.white,
      body: Column(
        children: [
          SizedBox(
            height: 200,
            child: PageView.builder(
              controller: pagecntrl,
              itemCount: images.length,
              itemBuilder: (context, index) {
                return Padding(
                  padding: const EdgeInsets.all(15),
                  child: ClipRRect(
                  borderRadius: BorderRadius.circular(15),
                    child: Image.asset(images[index], fit: BoxFit.cover),
                  ),
                );
              },
            ),
          ),
          Expanded(
            child: ValueListenableBuilder(
              valueListenable: itemBox.listenable(),
              builder: (context, Box<ItemsModel> box, _) {
                if (box.isEmpty) {
                  return const Center(child: Text("No items yet!!"));
                }
                return ListView.builder(
                  itemCount: box.length,
                  itemBuilder: (context, index) {
                    final items = box.getAt(index);

                    return Container(
                      margin: EdgeInsets.all(10),
                      padding: EdgeInsets.all(15),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(15),
                        color: Colors.blue.shade50,
                      ),
                      child: ListTile(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) =>
                                  ItemsdetailedScreen(itemsModel: items!),
                            ),
                          );
                        },
                        title: Text(items?.name ?? "No Name"),
                        subtitle: Text('₹${items?.price.toDouble()}'),
                        leading: IconButton(
                          icon: Icon(Icons.edit_note, color: Colors.green),
                          onPressed: () => editItem(index, items!),
                        ),
                        trailing: IconButton(
                          icon: Icon(
                            Icons.delete_forever_outlined,
                            color: Colors.red,
                          ),
                          onPressed: () => deleteItem(index),
                        ),
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
