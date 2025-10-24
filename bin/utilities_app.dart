import 'dart:io';
import 'package:intl/intl.dart';

void main() {
  print("=== Dart Utilities Application ===");

  // 1️⃣ STRING MANIPULATION
  stdout.write("Enter a string: ");
  String input = stdin.readLineSync() ?? "";

  // Concatenation
  String concat = input + " is awesome!";

  // Interpolation
  String interpolated = "You entered: $input";

  // Substring extraction
  String substring = input.length > 3 ? input.substring(0, 3) : input;

  // Case conversion
  String upper = input.toUpperCase();
  String lower = input.toLowerCase();

  // Reverse string
  String reversed = input.split('').reversed.join();

  // Length
  int length = input.length;

  print("\n--- String Manipulation Results ---");
  print("Concatenation: $concat");
  print("Interpolation: $interpolated");
  print("Substring (first 3 chars): $substring");
  print("Uppercase: $upper");
  print("Lowercase: $lower");
  print("Reversed: $reversed");
  print("Length: $length");

  // 2️⃣ COLLECTIONS (List, Set, Map)
  List<String> stringList = [input, reversed, upper, lower];
  Set<String> uniqueSet = stringList.toSet(); // removes duplicates
  Map<String, dynamic> stringMap = {
    "original": input,
    "reversed": reversed,
    "length": length,
    "timestamp": DateTime.now().toString()
  };

  print("\n--- Collections ---");
  print("List: $stringList");
  print("Set (unique): $uniqueSet");
  print("Map: $stringMap");

  // 3️⃣ FILE HANDLING
  try {
    File outputFile = File('output.txt');

    String now = DateFormat('yyyy-MM-dd HH:mm:ss').format(DateTime.now());
    String content = """
=== Dart Utilities Log ===
Date: $now
Input: $input
Reversed: $reversed
Length: $length
==========================

""";

    // Write data to file
    outputFile.writeAsStringSync(content, mode: FileMode.append);
    print("\n✅ Data successfully written to 'output.txt'");

    // Read the file back
    String fileContent = outputFile.readAsStringSync();
    print("\n--- File Content ---");
    print(fileContent);
  } catch (e) {
    print("❌ Error handling file: $e");
  }

  // 4️⃣ DATE & TIME UTILITIES
  DateTime now = DateTime.now();
  DateTime futureDate = now.add(Duration(days: 7));
  DateTime pastDate = now.subtract(Duration(days: 3));

  Duration difference = futureDate.difference(pastDate);

  print("\n--- Date and Time ---");
  print("Current Date: ${DateFormat('yyyy-MM-dd').format(now)}");
  print("Future (+7 days): ${DateFormat('yyyy-MM-dd').format(futureDate)}");
  print("Past (-3 days): ${DateFormat('yyyy-MM-dd').format(pastDate)}");
  print("Difference between past and future: ${difference.inDays} days");

  print("\n=== Program Completed Successfully ===");
}
