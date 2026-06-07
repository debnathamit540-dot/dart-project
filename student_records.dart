import 'dart:io';

void main() {
  // Student records stored as a List of Maps
  List<Map<String, dynamic>> students = [];

  print("=== Student Record Management System ===");

  while (true) {
    print("\nEnter Student Details (or type 'exit' as Name to finish):");

    // 1. Take Student Name
    stdout.write("Enter Name: ");
    String? name = stdin.readLineSync()?.trim();
    if (name == null || name.isEmpty) continue;
    if (name.toLowerCase() == 'exit') break;

    // 2. Take Unique Student ID
    String id = "";
    while (true) {
      stdout.write("Enter Unique ID: ");
      id = stdin.readLineSync()?.trim() ?? "";

      if (id.isEmpty) {
        print("ID cannot be empty. Please enter a valid ID.");
        continue;
      }

      // Check for uniqueness
      bool isDuplicate = students.any((student) => student['id'] == id);
      if (isDuplicate) {
        print("Error: This ID already exists! Please enter a unique ID.");
      } else {
        break; // ID is unique, break the inner loop
      }
    }

    // 3. Take Student Score
    double score = -1;
    while (true) {
      stdout.write("Enter Score (0 - 100): ");
      String? scoreInput = stdin.readLineSync();
      if (scoreInput != null) {
        double? parsedScore = double.tryParse(scoreInput);
        if (parsedScore != null && parsedScore >= 0 && parsedScore <= 100) {
          score = parsedScore;
          break;
        }
      }
      print("Invalid input! Please enter a valid score between 0 and 100.");
    }

    // 4. Calculate Letter Grade
    String grade = calculateGrade(score);

    // 5. Store record in a Map and add to the List
    Map<String, dynamic> studentRecord = {
      'name': name,
      'id': id,
      'score': score,
      'grade': grade,
    };
    students.add(studentRecord);
    print("Record added successfully for $name!");
  }

  // If no students were entered, exit gracefully
  if (students.isEmpty) {
    print("\nNo student records entered. Exiting program.");
    return;
  }

  // --- Calculations and Outputs ---

  // Total number of students
  int totalStudents = students.length;

  // Sorting students by score in descending order
  students.sort((a, b) => b['score'].compareTo(a['score']));

  // Highest and Lowest scores
  double highestScore = students.first['score'];
  double lowestScore = students.last['score'];

  // Displaying the outputs
  print("\n================ OUTPUT REPORT ================");
  print("Total number of students entered: $totalStudents");
  print("Highest Score: $highestScore");
  print("Lowest Score: $lowestScore");
  print("-----------------------------------------------");
  print("Sorted List of Students (by Score Descending):");
  print("-----------------------------------------------");
  print(
    "${'ID'.padRight(10)} | ${'Name'.padRight(15)} | ${'Score'.padRight(6)} | Grade",
  );
  print("-----------------------------------------------");

  for (var student in students) {
    print(
      "${student['id'].toString().padRight(10)} | "
      "${student['name'].toString().padRight(15)} | "
      "${student['score'].toString().padRight(6)} | "
      "${student['grade']}",
    );
  }
  print("===============================================");
}

// Function to determine the letter grade based on score
String calculateGrade(double score) {
  if (score >= 80) return "A+";
  if (score >= 70) return "A";
  if (score >= 60) return "A-";
  if (score >= 50) return "B";
  if (score >= 40) return "C";
  if (score >= 33) return "D";
  return "F";
}
