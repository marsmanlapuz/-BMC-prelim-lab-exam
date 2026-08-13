import 'dart:io';
// ito yung fucntion ng code to show average ng score
double computeAverage(List<double> scores) {
  double sum = 0;
  for (var score in scores) {
    sum += score;
  }
  return sum / scores.length;
}
void main() {
  // Ask for the student name
  stdout.write('Enter student name: ');
  String? name = stdin.readLineSync();

  // ito yung nag Validate and ask for the student age must be a number
  int age = 0;
  while (true) {
    stdout.write('Enter age: ');
    String? inputAge = stdin.readLineSync();
    if (inputAge != null && int.tryParse(inputAge) != null) {
      age = int.parse(inputAge);
      break;
    }
    print('Invalid input. Please enter a valid number for age.');
  }
  //show list to store the three quiz scores
  List<double> quizScores = [];
  // Askking for and validate the three quiz scores
  for (int i = 1; i <= 3; i++) {
    while (true) {
      stdout.write('Enter quiz $i: ');
      String? inputScore = stdin.readLineSync();
      if (inputScore != null && double.tryParse(inputScore) != null) {
        quizScores.add(double.parse(inputScore));
        break;
      }
      print('Invalid input. Please enter a valid number for the quiz score.');
    }
  }
  // Using the function to compute the average score
  double average = computeAverage(quizScores);

  // Determine status and remark using if-else statements
  String status;
  String remark;

  if (average >= 75) {
    status = 'Passed';
    remark = 'Good job, keep it up!';
  } else {
    status = 'Failed';
    remark = 'Needs improvement, strive harder!';
  }
  // Print the final result including student's name, average, and remark
  print('\nAverage: ${average.toStringAsFixed(0)}');
  print('Status: $status');
  print('Remark: $remark');
}
