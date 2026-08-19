class ConversionLogic {
  static final Map<String, Map<String, double>> conversionTable = {
    'Length': {
      'Meter': 1.0,           
      'Kilometer': 1000.0,
      'Centimeter': 0.01,
      'Millimeter': 0.001,
      'Mile': 1609.34,
      'Yard': 0.9144,
      'Foot': 0.3048,
      'Inch': 0.0254,
    },
    'Weight': {
      'Kilogram': 1.0,        
      'Gram': 0.001,
      'Milligram': 0.000001,
      'Pound': 0.453592,
      'Ounce': 0.0283495,
      'Ton': 1000.0,
    },
    'Area': {
      'Square Meter': 1.0,    
      'Square Kilometer': 1000000.0,
      'Square Centimeter': 0.0001,
      'Square Millimeter': 0.000001,
      'Hectare': 10000.0,
      'Acre': 4046.86,
      'Square Mile': 2589988.11,
      'Square Yard': 0.836127,
      'Square Foot': 0.092903,
    },
    'Volume': {
      'Cubic Meter': 1.0,     
      'Liter': 0.001,
      'Milliliter': 0.000001,
      'Gallon (US)': 0.00378541,
      'Quart (US)': 0.000946353,
      'Pint (US)': 0.000473176,
      'Cup (US)': 0.000236588,
    },
    'Speed': {
      'Meter per second': 1.0, 
      'Kilometer per hour': 0.277778,
      'Mile per hour': 0.44704,
      'Foot per second': 0.3048,
      'Knot': 0.514444,
    },
    'Time': {
      'Second': 1.0,          // Base Unit
      'Millisecond': 0.001,
      'Minute': 60.0,
      'Hour': 3600.0,
      'Day': 86400.0,
      'Week': 604800.0,
      'Month (30 days)': 2592000.0,
      'Year (365 days)': 31536000.0,
    },
    'Data Storage': {
      'Byte': 1.0,            // Base Unit
      'Bit': 0.125,
      'Kilobyte (KB)': 1024.0,
      'Megabyte (MB)': 1048576.0,
      'Gigabyte (GB)': 1073741824.0,
      'Terabyte (TB)': 1099511627776.0,
      'Petabyte (PB)': 1125899906842624.0,
    }
  };

  static String convert(String category, String fromUnit, String toUnit, double value) {
    if (category == 'Temperature') {
      return _convertTemperature(fromUnit, toUnit, value).toStringAsFixed(2);
    }

    final units = conversionTable[category];
    if (units == null || !units.containsKey(fromUnit) || !units.containsKey(toUnit)) {
      return '0.0';
    }

    double fromMultiplier = units[fromUnit]!;
    double toMultiplier = units[toUnit]!;

    double baseValue = value * fromMultiplier;
    double result = baseValue / toMultiplier;

    // Data Storage کی بڑی ویلیوز کو ہینڈل کرنے کے لیے سائنسی فارمیٹ سے بچنے کا طریقہ
    if (result == result.toInt()) {
      return result.toInt().toString();
    }
    
    // اگر رزلٹ بہت چھوٹا ہو تو سائنسی (e.g. 1.2e-5) سے بچنے کے لیے زیادہ ڈیسیمل پوائنٹس
    if(result < 0.0001 && result > 0) {
        return result.toStringAsFixed(8);
    }
    
    return result.toStringAsFixed(4);
  }

  static double _convertTemperature(String from, String to, double value) {
    if (from == to) return value;
    
    double celsius;
    if (from == 'Fahrenheit') {
      celsius = (value - 32) * 5 / 9;
    } else if (from == 'Kelvin') {
      celsius = value - 273.15;
    } else {
      celsius = value;
    }

    if (to == 'Fahrenheit') return (celsius * 9 / 5) + 32;
    if (to == 'Kelvin') return celsius + 273.15;
    
    return celsius;
  }
  
  static List<String> getUnitsForCategory(String category) {
    if (category == 'Temperature') {
      return ['Celsius', 'Fahrenheit', 'Kelvin'];
    }
    return conversionTable[category]?.keys.toList() ?? [];
  }
}