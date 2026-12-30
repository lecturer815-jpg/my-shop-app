import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: ShopPage(),
    );
  }
}

class Item {
  String name;
  double price;
  Item(this.name, this.price);
}

class ShopPage extends StatefulWidget {
  const ShopPage({super.key});
  @override
  State<ShopPage> createState() => _ShopPageState();
}

class _ShopPageState extends State<ShopPage> {
  final nameCtrl = TextEditingController();
  final priceCtrl = TextEditingController();
  final items = <Item>[];

  double get total {
    double s = 0;
    for (var i in items) s += i.price;
    return s;
  }

  void addItem() {
    String name = nameCtrl.text.trim();
    double? price = double.tryParse(priceCtrl.text.trim());
    if (name.isEmpty || price == null) return;
    setState(() {
      items.add(Item(name, price));
    });
    nameCtrl.clear();
    priceCtrl.clear();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('My Shop')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              children: [
                TextField(controller: nameCtrl, decoration: const InputDecoration(labelText: 'Item name', border: OutlineInputBorder())),
                const SizedBox(height: 10),
                TextField(controller: priceCtrl, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'Price', border: OutlineInputBorder())),
                const SizedBox(height: 10),
                SizedBox(width: double.infinity, child: ElevatedButton(onPressed: addItem, child: const Text('Add Item'))),
              ],
            ),
          ),
          const Divider(),
          Expanded(
            child: items.isEmpty
                ? const Center(child: Text('No items yet. Add your first sale.'))
                : ListView.builder(
                    itemCount: items.length,
                    itemBuilder: (context, index) {
                      var item = items[index];
                      return ListTile(
                        title: Text(item.name),
                        trailing: Row(mainAxisSize: MainAxisSize.min, children: [
                          Text('UGX ${item.price.toStringAsFixed(0)}'),
                          IconButton(icon: const Icon(Icons.delete, color: Colors.red), onPressed: () { setState(() { items.removeAt(index); }); }),
                        ]),
                      );
                    },
                  ),
          ),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            color: Colors.green.shade100,
            child: Text('Total: UGX ${total.toStringAsFixed(0)}', style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          ),
        ],
      ),
    );
  }
}
