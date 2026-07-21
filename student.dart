import 'dart:io';

List<Map<String,dynamic>> students=[];
int counter = 0;
void main(){
  String appname = "student Management";
  print(appname);
  bool  work = true;

  while(work){

    
  ShowMessage();
  String?  Number = stdin.readLineSync() ?? "";
    stdout.write("choose Number:");

  switch(Number){
    
    case"1":
     Addstudent();
     break;
    case "2":
      Removestudent();
      break;

    case "3":
     showstudent();
     break;

    case "4":
     findstudent();
     break;

    case"5":
     work=false;
     break;
    default:
     print("invalid Number");


  }
  }
}

void ShowMessage(){
  print("Choose 1 to Add student");
  print("Choose 2 to Remove student");
  print("Choose 3 to Show student");
  print("Choose 4 to Find student");
  print("Choose 5 to Stop the system");
}

void Addstudent(){
  stdout.write("Enter Name:");
  String?  name = stdin.readLineSync() ?? "";
  stdout.write("Enter Level:");
  int  Level = int.tryParse(stdin.readLineSync() ?? "")?? 1;
  stdout.write("Enter department:");
  String  department = stdin.readLineSync()??"" ;
   stdout.write("Enter GPA:");
  double  gpa = double.tryParse(stdin.readLineSync() ?? "")?? 0;
  students.add({
    "id": counter++,
    "name":name,
    "department":department,
    "Level":Level,
    "gpa":gpa
  });
  print("Add Successful");

}

void Removestudent(){
  stdout.write("Enter ID:");
  int?  id = int.tryParse(stdin.readLineSync() ?? "");
  if(id==null){
    print("Invalid");
    return;
  }
students.removeWhere((students)=>students['id']==id);
print("Removedant");

}


void showstudent(){
  if(students.isEmpty){
    print("The List is empty");
    return;
  }
  for(var student in students ){
    print("ID: ${student['id']} | Name: ${student['name']} | Department: ${student['department']} | Level: ${student['Level']} | GPA: ${student['gpa']}");
  }
}


void findstudent(){
    stdout.write("Enter ID:");
  int?  id = int.tryParse(stdin.readLineSync() ?? "");
  if(id==null){
    print("Invalid");
    return;
  }

  for(var student in students){
    if(student['id']==id) {
          print("ID: ${student['id']} | Name: ${student['name']} | Department: ${student['department']} | Level: ${student['Level']} | GPA: ${student['gpa']}");
          return;

    }
  }
  print("Student is not found");

}