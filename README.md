Application
📋 Project Overview

Utilities App is a Dart console-based application that demonstrates several important programming concepts in Dart — including string manipulation, collections, file handling, and date & time operations.

It is designed as a hands-on project to help learners understand how Dart handles data processing, storage, and formatting in real-world scenarios.

🚀 Features
🧩 1. String Manipulation

Concatenation (+)

String interpolation ($variable)

Substring extraction

Case conversion (upper/lowercase)

Reverse a string

Count string length

🧺 2. Collections (List, Set, Map)

Create and manipulate Lists, Sets, and Maps

Add, remove, and iterate through items

Demonstrate differences between collection types

📁 3. File Handling

Read from and write to text files using dart:io

Append data logs with timestamps

Handle file errors safely with try-catch

⏰ 4. Date & Time Utilities

Format and parse dates using the intl package

Add or subtract days

Calculate the difference between two dates

🛠️ Project Setup
1️⃣ Create a new Dart project
cd $env:USERPROFILE\Desktop
mkdir utilities_app
cd utilities_app
dart create -t console . --force

2️⃣ Add dependency
dart pub add intl

3️⃣ Replace default code

Open the file:

bin/utilities_app.dart


and paste the full program provided in this project.

▶️ Run the Application

In the terminal:

dart run


You’ll be prompted to enter a string.
The program will then:

Perform multiple string operations

Store results in collections

Write logs to a file (output.txt)

Display formatted date/time operations

🧾 Example Output

Input:

hello


Console Output:

Concatenation: hello is awesome!
Interpolation: You entered: hello
Substring (first 3 chars): hel
Uppercase: HELLO
Lowercase: hello
Reversed: olleh
Length: 5

List: [hello, olleh, HELLO, hello]
Set: {hello, olleh, HELLO}
Map: {original: hello, reversed: olleh, length: 5, timestamp: 2025-10-23 19:30:00.000}

✅ Data successfully written to 'output.txt'

📦 File Output (output.txt)
=== Dart Utilities Log ===
Date: 2025-10-23 19:30:00
Input: hello
Reversed: olleh
Length: 5
==========================

💡 Learning Outcomes

By completing this project, you will:

Understand Dart’s syntax for string and collection handling

Learn how to perform asynchronous file operations safely

Gain experience with DateTime and intl formatting

See how to combine multiple Dart utilities into a working mini-app

👨‍💻 Author

Justus Mwendwa
ICT Trainer | Network Administrator | Dart Developer