import 'dart:io';

class Quizz
{
  String question;
  String opt1;
  String opt2;
  String opt3;
  String ans;

  Quizz(this.question, this.opt1, this.opt2, this.opt3, this.ans);
}

class Teacher
{
  String name;
  String password;
  Teacher(this.name, this .password);

  islogin()
  {
    if(name=="Teacher" && password =="123")
    {
      return true;
    }
    else
      return false;
  }

  void createQuizz(List<Quizz>quizz)
  {
    print("Enter number of questions :");
    int n = int.parse(stdin.readLineSync()!);
    for(int i=0;i<n;i++)
    {
      print("Enter Question ${i+1}");
      String question = stdin.readLineSync()!;
      print("Enter option 1");
      String op1= stdin.readLineSync()!;
      print("Enter option 2");
      String op2= stdin.readLineSync()!;
      print("Enter option 3");
      String op3= stdin.readLineSync()!;

      print("Enter correct option code as a,b or c: ");
      String ans1=stdin.readLineSync()!;

      quizz.add(Quizz(question, op1, op2, op3, ans1));
    }
  }

  viewMarkList(List<Student>student)
  {
    for (var i in student)
    {
      print("Name       : ${i.name}");
      print("Marks      : ${i.total_mark}");
    
      print("-------------------");
    }
  }
}

class Student
{
  String name;
  int total_mark=0;
  Student(this.name);

  islogin()
  {
    print("Login done $name");
  }

  attempt_quizz(List<Quizz>quizz)
  {
    int no =1;
    for (var q in quizz)
    {
      print("$no, ${q.question}");
      print("a.${q.opt1}");
      print("b.${q.opt2}");
      print("c.${q.opt3}");

      print("Enter an option as a,b,c");
      String anwer = stdin.readLineSync()!;

      if(anwer == q.ans)
      {
        print("correct answer");
        total_mark=total_mark+1;
      }
      else
        print("Wrong,\n Correct ans is ${q.ans}");  
        no++;  
    }
  }

  showMark()
  {
    print("Name       : $name");
    print("Marks      : $total_mark");
    print("-------------------");
  }
}




void main()
{
  List<Quizz>quizz =[];
  List<Student>student=[];
   while(true)
   {
    print("1.Login as Teacher");
    print("2.Login as Student");
    print("3.Exit");
    int choice = int.parse(stdin.readLineSync()!);

    switch(choice)
    {
      case 1:
        print("Selected as Teacher login");
        myTeacher(quizz,student);
        break;
      case 2:
        print("Selected as Student");
        myStudent(quizz,student);
        break;
      default:
        print("Exiting");
        return;
    }

   }
}

void myTeacher(List<Quizz>q, List<Student>stu)
{
  print("Enter name : ");
  String name = stdin.readLineSync()!;
  print("Enter password : ");
  String password = stdin.readLineSync()!;

  Teacher t1=Teacher(name, password);
  if(t1.islogin()==false)
  {
      print("Unathorized access...!"); 
  }
  else
  {
    print("Login done Teacher");

    while(true)
    {
        print("1.Create quizz");
        print("2.See results");
        print("3.Logout");

       int option = int.parse(stdin.readLineSync()!);
        switch(option)
        {
            case 1:
              print("Quizz creation");
              t1.createQuizz(q);
              break;           
           case 2:
              print("Mark list");
              if(stu.length == 0)
              {
                print("No response yet !");
                break;
              }
              else
              {
                print("Mark List");
                t1.viewMarkList(stu);
               break;
              }
            case 3:
              print("Logout");
              return;
            default:
              print("enter valid key !");
              break;
        }
    }
  }
}

void myStudent(List<Quizz> q, List<Student>stu)
{
  print("Enter name : ");
  String name = stdin.readLineSync()!;
  Student st = Student(name);
  stu.add(st);
  st.islogin();

  while(true)
  {
    print("1.Attempt Quizz ");
    print("2.View mark");
    print("3.Logout");

    int option = int.parse(stdin.readLineSync()!);
    switch(option)
    {
      case 1:
        print("Quizz Started");
        if(q.isEmpty)
        {
          print("No quiz available!");
          break;
        }
        else
          st.attempt_quizz(q);
        break;
      case 2:
        print("Mark List");
        st.showMark(); 
        break;
      case 3:
        print("Logouted...");
        return;
      default:
        print("Enter valid keys only!");
        break;
    }
  }
}


