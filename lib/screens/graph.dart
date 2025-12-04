import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:grocylist/functions/functions.dart';

class GraphScreen extends StatefulWidget {
  const GraphScreen({super.key});
  @override
  State<GraphScreen> createState() => _GraphScreenState();
}

class _GraphScreenState extends State<GraphScreen> {
  @override
  void initState() {
    super.initState();
    calculateCategory();
    setState(() {});
  }

  Widget legend(Color color, String text) {
    return Row(
      children: [
        Container(
          width: 10,
          height: 10,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(3),
          ),
        ),
        SizedBox(width: 10),
        Text(text),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    int total = categoryCount.values.reduce((a, b) => a + b);
    bool isEmpty = total == 0;
    if (total == 0) total = 1;
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text(
          "Category Overview",
          style: TextStyle(fontSize: 28, color: Color.fromRGBO(255, 179, 0, 1)),
        ),
        centerTitle: true,
        backgroundColor: Colors.white,
      ),
      body: Column(
        children: [
          SizedBox(height: 50),
          SizedBox(
            height: 300,
            child: isEmpty
                ? Center(
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        Container(
                          width: 200,
                          height: 200,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: Colors.grey[300],
                          ),
                        ),
                        Text(
                          "No items added",
                          style: TextStyle(
                            fontSize: 18,
                            color: const Color.fromARGB(255, 77, 61, 61),
                          ),
                        ),
                      ],
                    ),
                  )
                : PieChart(
                    PieChartData(
                      centerSpaceRadius: 0,
                      sectionsSpace: 2,
                      sections: [
                        PieChartSectionData(
                          value: categoryCount["Fruits"]!.toDouble(),
                          color: Colors.orange,
                          title:
                              "${((categoryCount["Fruits"]! / total) * 100).toInt()}%",
                          radius: 90,
                        ),
                        PieChartSectionData(
                          value: categoryCount["Vegetables"]!.toDouble(),
                          color: Colors.yellow,
                          title:
                              "${((categoryCount["Vegetables"]! / total) * 100).toInt()}%",
                          radius: 90,
                        ),
                        PieChartSectionData(
                          value: categoryCount["Dairy"]!.toDouble(),
                          color: Colors.amber,
                          title:
                              "${((categoryCount["Dairy"]! / total) * 100).toInt()}%",
                          radius: 90,
                        ),
                        PieChartSectionData(
                          value: categoryCount["Snacks"]!.toDouble(),
                          color: Colors.deepOrange,
                          title:
                              "${((categoryCount["Snacks"]! / total) * 100).toInt()}%",
                          radius: 90,
                        ),
                        PieChartSectionData(
                          value: categoryCount["Others"]!.toDouble(),
                          color: Colors.grey,
                          title:
                              "${((categoryCount["Others"]! / total) * 100).toInt()}%",
                          radius: 90,
                        ),
                      ],
                    ),
                  ),
          ),
          SizedBox(height: 20),
          Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                legend(Colors.orange, "Fruits"),
                SizedBox(height: 5),
                legend(Colors.yellow, "Vegetables"),
                SizedBox(height: 5),
                legend(Colors.amber, "Dairy"),
                SizedBox(height: 5),
                legend(Colors.deepOrange, "Snacks"),
                SizedBox(height: 5),
                legend(Colors.grey, "Others"),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
