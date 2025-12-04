import 'package:grocylist/model/items_model.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<void>saveUser(String username,String password)async{
  final prefs= await SharedPreferences.getInstance();
  await prefs.setString('username', username);
  await prefs.setString('password',password);
}
Future<String?>getUser() async{
  final prefs= await SharedPreferences.getInstance();
  return prefs.getString('username');
}
Future<String?>getPass() async{
  final prefs= await SharedPreferences.getInstance();
  return prefs.getString('password');
}
Future<void>logout() async{
  final prefs= await SharedPreferences.getInstance();
  await prefs.clear();
}




final itemBox=Hive.box<ItemsModel>('items');
Future<void> addItem(ItemsModel item) async{
  await itemBox.add(item);
}
Future<void>deleteItem(int index) async{
  await itemBox.deleteAt(index);
}
Future<void>updateItem(int index, ItemsModel item) async{
  await itemBox.putAt(index, item);
}




  Map<String, int> categoryCount = {
    "Fruits": 0,
    "Vegetables": 0,
    "Dairy": 0,
    "Snacks": 0,
    "Others": 0,
  };
  
  void calculateCategory() {
    final box = Hive.box<ItemsModel>('items');
    categoryCount.updateAll((key, value) => 0);
    for (var item in box.values) {
      if (categoryCount.containsKey(item.category)) {
        categoryCount[item.category] = categoryCount[item.category]! + 1;
      } else {
        categoryCount["Others"] = categoryCount["Others"]! + 1;
      }
    }
  }







