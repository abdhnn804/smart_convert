class HistoryItem {
  final String category;
  final String fromUnit;
  final String toUnit;
  final String inputValue;
  final String resultValue;
  final DateTime timestamp;

  HistoryItem({
    required this.category,
    required this.fromUnit,
    required this.toUnit,
    required this.inputValue,
    required this.resultValue,
    required this.timestamp,
  });

  // Hive میں ڈیٹا Save کرنے کے لیے اسے Map میں بدلنا ہوگا
  Map<String, dynamic> toMap() {
    return {
      'category': category,
      'fromUnit': fromUnit,
      'toUnit': toUnit,
      'inputValue': inputValue,
      'resultValue': resultValue,
      'timestamp': timestamp.toIso8601String(),
    };
  }

  // Hive سے ڈیٹا واپس لانے کے لیے Map کو HistoryItem میں بدلنا ہوگا
  factory HistoryItem.fromMap(Map<dynamic, dynamic> map) {
    return HistoryItem(
      category: map['category'] ?? '',
      fromUnit: map['fromUnit'] ?? '',
      toUnit: map['toUnit'] ?? '',
      inputValue: map['inputValue'] ?? '',
      resultValue: map['resultValue'] ?? '',
      timestamp: DateTime.parse(map['timestamp']),
    );
  }
}