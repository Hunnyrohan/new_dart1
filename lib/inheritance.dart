//parent class -> super
class Faculty {
  //properties
  final String fname;
  final String lname;
  final String department;

  Faculty({required this.fname, required this.lname, required this.department});
  void displayFullname() {
    print('Full Name: $fname $lname');
  }

  double calculateAnnualSalary() {
    return 0;
  }
}

// parent -> child
class FullTimeFaculty extends Faculty {
  final double salary;

  FullTimeFaculty({
    required String fname,
    required String lname,
    required String department,
    required this.salary,
  }) : super(fname: fname, lname: lname, department: department);

  @override
  double calculateAnnualSalary() {  // Fixed method name typo
    return salary * 12;
  }
}

class PartTimeFaculty extends Faculty {  // Fixed class name capitalization
  final double hourlysal;
  final int noOfDays;

  PartTimeFaculty({
    required String fname,
    required String lname,
    required String department,
    required this.hourlysal,
    required this.noOfDays,
  }) : super(fname: fname, lname: lname, department: department);

  @override
  double calculateAnnualSalary() {
    return hourlysal * noOfDays * 12;
  }
}

void main() {
  var partTimeFac = PartTimeFaculty(
    fname: 'Ravi',
    lname: 'Abhishek',
    department: 'Computer Science',
    hourlysal: 2000,
    noOfDays: 25,
  );

  partTimeFac.displayFullname();
  print('Part Time Faculty Annual Salary: ${partTimeFac.calculateAnnualSalary()}');

  var fullTimeFac = FullTimeFaculty(
    fname: 'Ravi',
    lname: 'Abhishek',
    department: 'Mathematics',
    salary: 50000,
  );
  
  fullTimeFac.displayFullname();
  print('Full Time Faculty Annual Salary: ${fullTimeFac.calculateAnnualSalary()}');
}



//vehicle parent class 
//properies  model dailyrate vehicle id year delivery
//method get details calulate cost "no of days"
// child car / truck
// car has 3 properies no of seats , has ac, fuel type
//capacity,