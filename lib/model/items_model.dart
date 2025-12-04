import 'package:hive/hive.dart';
part 'items_model.g.dart';

@HiveType(typeId: 1)
class ItemsModel extends HiveObject {
  @HiveField(0)
  String name;
  @HiveField(1)
  String category;
  @HiveField(2)
  String quantity;
  @HiveField(3)
  int price;

  ItemsModel({
    required this.name,
    required this.category,
    required this.quantity,
    required this.price,
  });
}
