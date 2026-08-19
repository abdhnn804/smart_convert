import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';

class HistoryScreen extends StatelessWidget {
  const HistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final box = Hive.box('historyBox');

    return Scaffold(
      appBar: AppBar(
        title: const Text('Conversion History', style: TextStyle(fontWeight: FontWeight.bold)),
        actions: [
          IconButton(
            icon: const Icon(Icons.delete_sweep, color: Colors.red),
            onPressed: () {
              box.clear();
              (context as Element).markNeedsBuild();
            },
            tooltip: 'Clear History',
          ),
        ],
      ),
      body: ValueListenableBuilder(
        valueListenable: box.listenable(),
        builder: (context, Box historyBox, _) {
          if (historyBox.isEmpty) {
            return const Center(
              child: Text(
                'No conversion history yet!',
                style: TextStyle(fontSize: 16, color: Colors.grey),
              ),
            );
          }

          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: historyBox.length,
            itemBuilder: (context, index) {
              // الٹا ترتیب دیں تاکہ نیا ریکارڈ سب سے اوپر آئے
              var reverseIndex = historyBox.length - 1 - index;
              var item = historyBox.getAt(reverseIndex);

              return Card(
                elevation: 1,
                margin: const EdgeInsets.only(bottom: 12),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                child: ListTile(
                  leading: const CircleAvatar(
                    backgroundColor: Colors.teal,
                    child: Icon(Icons.history, color: Colors.white),
                  ),
                  title: Text(
                    item['record'] ?? '',
                    style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 15),
                  ),
                  subtitle: Text(
                    item['time'].toString().substring(0, 16),
                    style: const TextStyle(color: Colors.grey, fontSize: 12),
                  ),
                  trailing: IconButton(
                    icon: const Icon(Icons.close, size: 18, color: Colors.grey),
                    onPressed: () {
                      historyBox.deleteAt(reverseIndex);
                    },
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}