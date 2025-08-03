
abstract class Role {
  void displayRole();
}


class Person implements Role {
  String name;
  int age;
  String address;

  Person(this.name, this.age, this.address);


  String getName() => name;
  int getAge() => age;
  String getAddress() => address;

  @override
  void displayRole() {

  }
}


class Student extends Person {
  String studentID;
  String grade;
  List<double> courseScores;

  Student(String name, int age, String address, this.studentID, this.grade, this.courseScores)
      : super(name, age, address);

  @override
  void displayRole() {
    print('Role: Student');
  }

  double calculateAverageScore() {
    if (courseScores.isEmpty) {
      return 0.0;
    }
    double totalScore = courseScores.reduce((sum, score) => sum + score);
    return totalScore / courseScores.length;
  }
}

class Teacher extends Person {
  String teacherID;
  List<String> coursesTaught;

  Teacher(String name, int age, String address, this.teacherID, this.coursesTaught)
      : super(name, age, address);

  @override
  void displayRole() {
    print('Role: Teacher');
  }

  void displayCoursesTaught() {
    print('Courses Taught:');
    for (var course in coursesTaught) {
      print('- $course');
    }
  }
}


class StudentManagementSystem {
  static void main(List<String> args) {

    Student student = Student(
      'John Doe',
      20,
      '123 Main St',
      'S12345',
      'A',
      [90.0, 85.0, 82.0],
    );

    print('Student Information:');
    student.displayRole();
    print('Name: ${student.getName()}');
    print('Age: ${student.getAge()}');
    print('Address: ${student.getAddress()}');
    print('Average Score: ${student.calculateAverageScore().toStringAsFixed(1)}');


    Teacher teacher = Teacher(
      'Mrs. Smith',
      35,
      '456 Oak St',
      'T98765',
      ['Math', 'English', 'Bangla'],
    );

    print('Teacher Information:');
    teacher.displayRole();
    print('Name: ${teacher.getName()}');
    print('Age: ${teacher.getAge()}');
    print('Address: ${teacher.getAddress()}');
    teacher.displayCoursesTaught();
  }
}

void main() {
  StudentManagementSystem.main([]);
}