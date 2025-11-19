// void main() {  
  
//   // Define three scores  
//   double score1 = 85;  
//   double score2 = 90;  
//   double score3 = 75;  

//   // Calculate the sum  
//   double sum = score1 + score2 + score3;  

//   // Calculate the average  
//   double average = sum / 3;  

//   // Calculate the percentage (assuming maximum score is 100)  
//   double maximumScore = 100;  

//   // Calculate the percentage of the average score  
//   double percentage = (average / maximumScore) * 100;

//   // Determine grade based on average  
//   String grade = getGrade(average);  

//   // Print the results  
//   print("Sum: $sum");  
//   print("Average: $average");  
//   print("Percentage: $percentage%");  
//   print("Grade: $grade");  
// }  

// // Function to determine grade based on average score  
// String getGrade(double average) {  
//   if (average >= 90) {  
//     return "A";  
//   } else if (average >= 80) {  
//     return "B";  
//   } else if (average >= 70) {  
//     return "C";  
//   } else if (average >= 60) {  
//     return "D";  
//   } else {  
//     return "F";  
//   }  
// }


// class Employee {  
//   String name;  
//   double totalSalary;  
//   double deductions;  

//   Employee(this.name, this.totalSalary, this.deductions);  
// }  

// void main() {  

//   // Creating a list of employee objects with total salary and deductions  
//   List<Employee> employees = [  
//     Employee('Alice', 50000, 10000),  
//     Employee('Bobby', 60000, 12000),  
//     Employee('Charlie', 70000, 14000),  
//   ];  

//   // Allowance and PF percentages  
//   const double taPercentage = 0.15; // 15%  
//   const double daPercentage = 0.20; // 20%  
//   const double hrPercentage = 0.10;  // 10%  
//   const double pfPercentage = 0.15;  // 15%  

//   // Calculating and printing the basic salaries and allowances  
//   for (var employee in employees) {  
//     double basicSalary = calculateBasicSalary(employee.totalSalary, employee.deductions);  

//     double ta = basicSalary * taPercentage;  
//     double da = basicSalary * daPercentage;  
//     double hr = basicSalary * hrPercentage;  
//     double pf = basicSalary * pfPercentage;  

//     // Output the results  
//     print('Employee: ${employee.name}');  
//     print('  Basic Salary: \$${basicSalary.toStringAsFixed(2)}');  
//     print('  TA (15%): \$${ta.toStringAsFixed(2)}');  
//     print('  DA (20%): \$${da.toStringAsFixed(2)}');  
//     print('  HR (10%): \$${hr.toStringAsFixed(2)}');  
//     print('  PF (15%): \$${pf.toStringAsFixed(2)}');  
//     print('Total Salary after allowances and deductions: \$${(basicSalary + ta + da + hr - pf).toStringAsFixed(2)}');  
//     print('');  
//   }  
// }  

// double calculateBasicSalary(double totalSalary, double deductions) {  
//   return totalSalary - deductions;  
// }

