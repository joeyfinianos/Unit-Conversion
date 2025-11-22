import 'package:flutter/material.dart';

class ConversionPage extends StatefulWidget {
  final String conversionType;
  ConversionPage({required this.conversionType});

  @override
  _ConversionPageState createState() => _ConversionPageState();
}

class _ConversionPageState extends State<ConversionPage> {
  final TextEditingController _controller = TextEditingController();
  String fromUnit = '';
  String toUnit = '';
  double? result;

  late List<String> units;

  @override
  void initState() {
    super.initState();
    units = getUnits(widget.conversionType);
    fromUnit = units[0];
    toUnit = units[1];
  }

  List<String> getUnits(String type) {
    switch (type) {
      case "Length":
        return ["Meter", "Kilometer", "Centimeter", "Mile"];
      case "Weight":
        return ["Kilogram", "Gram", "Pound", "Ounce"];
      case "Temperature":
        return ["Celsius", "Fahrenheit", "Kelvin"];
      default:
        return [];
    }
  }

  void convert() {
    double value = double.tryParse(_controller.text) ?? 0;
    double res = 0;

    switch (widget.conversionType) {
      case "Length":
        res = convertLength(value, fromUnit, toUnit);
        break;
      case "Weight":
        res = convertWeight(value, fromUnit, toUnit);
        break;
      case "Temperature":
        res = convertTemperature(value, fromUnit, toUnit);
        break;
    }

    setState(() {
      result = res;
    });
  }

  double convertLength(double value, String from, String to) {
    double meters = 0;
    switch (from) {
      case "Meter": meters = value; break;
      case "Kilometer": meters = value * 1000; break;
      case "Centimeter": meters = value / 100; break;
      case "Mile": meters = value * 1609.34; break;
    }
    switch (to) {
      case "Meter": return meters;
      case "Kilometer": return meters / 1000;
      case "Centimeter": return meters * 100;
      case "Mile": return meters / 1609.34;
      default: return 0;
    }
  }

  double convertWeight(double value, String from, String to) {
    double kg = 0;
    switch (from) {
      case "Kilogram": kg = value; break;
      case "Gram": kg = value / 1000; break;
      case "Pound": kg = value * 0.453592; break;
      case "Ounce": kg = value * 0.0283495; break;
    }
    switch (to) {
      case "Kilogram": return kg;
      case "Gram": return kg * 1000;
      case "Pound": return kg / 0.453592;
      case "Ounce": return kg / 0.0283495;
      default: return 0;
    }
  }

  double convertTemperature(double value, String from, String to) {
    double c = 0;
    switch (from) {
      case "Celsius": c = value; break;
      case "Fahrenheit": c = (value - 32) * 5/9; break;
      case "Kelvin": c = value - 273.15; break;
    }
    switch (to) {
      case "Celsius": return c;
      case "Fahrenheit": return c * 9/5 + 32;
      case "Kelvin": return c + 273.15;
      default: return 0;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("${widget.conversionType} Converter"),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            // Input Card
            Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(15),
              ),
              elevation: 4,
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  children: [
                    TextField(
                      controller: _controller,
                      keyboardType: TextInputType.number,
                      decoration: InputDecoration(
                        labelText: "Enter value",
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                    ),
                    SizedBox(height: 20),
                    Row(
                      children: [
                        Expanded(
                          child: DropdownButtonFormField<String>(
                            value: fromUnit,
                            items: units
                                .map((e) => DropdownMenuItem(
                              child: Text(e),
                              value: e,
                            ))
                                .toList(),
                            onChanged: (val) => setState(() => fromUnit = val!),
                            decoration: InputDecoration(
                              labelText: "From",
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(10),
                              ),
                              contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                            ),
                          ),
                        ),
                        SizedBox(width: 15),
                        Expanded(
                          child: DropdownButtonFormField<String>(
                            value: toUnit,
                            items: units
                                .map((e) => DropdownMenuItem(
                              child: Text(e),
                              value: e,
                            ))
                                .toList(),
                            onChanged: (val) => setState(() => toUnit = val!),
                            decoration: InputDecoration(
                              labelText: "To",
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(10),
                              ),
                              contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 20),
                    ElevatedButton.icon(
                      onPressed: convert,
                      icon: Icon(Icons.swap_horiz),
                      label: Text("Convert"),
                      style: ElevatedButton.styleFrom(
                        minimumSize: Size(double.infinity, 50),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 30),
            if (result != null)
              Container(
                width: double.infinity,
                padding: EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.teal[50],
                  borderRadius: BorderRadius.circular(15),
                  border: Border.all(color: Colors.teal, width: 1),
                ),
                child: Text(
                  "Result: ${result!.toStringAsFixed(2)}",
                  style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Colors.teal[900]),
                  textAlign: TextAlign.center,
                ),
              ),
          ],
        ),
      ),
    );
  }
}
