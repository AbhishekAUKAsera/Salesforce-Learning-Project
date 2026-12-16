public class University_Student_Wrapper {
    public string course;
    public integer duration;
    public list<Student> lststd;
    
    public University_Student_Wrapper(){
        course = 'Electronics and Communication';
        duration = 4;
        
        Student st = new Student();
        st.Name = 'Ram Prakash';
        st.Age = 18;
        
        Student st1 = new Student();
        st1.Name='Suresh D';
        st1.Age=18;
        
        list<Student> lststud = new list<Student>();
        lststud.add(st);
        lststud.add(st1);
        
        System.debug('@@@ Course: ' + course);
        System.debug('@@@ Duration ' + duration);
        System.debug('@@@ Name ' + st.Name);
        System.debug('@@@ Age ' + st.Age);
        System.debug('@@@ lststud ' + lststud);
    }
    public University_Student_Wrapper(String courseName, Integer CourseDuration, String StudentName, Integer StudentAge){
        this.course = courseName;
        this.duration = CourseDuration;
        
        Student stde = new Student();
        stde.Name = StudentName;
        stde.Age = StudentAge; 
        
        System.debug('@@@ Course: ' + course);
        System.debug('@@@ Duration ' + duration);
        System.debug('@@@ Name ' + stde.Name);
        System.debug('@@@ Age ' + stde.Age);
    }
    public void AssignValue(String crName, Integer crDuration, String stName, Integer stAge){
        this.course = crName;
        this.duration = crDuration;
        
        Student st = new Student();
        st.Name = stName;
        st.Age = stAge;
        
        System.debug('@@@ Course: ' + course);
        System.debug('@@@ Duration ' + duration);
        System.debug('@@@ Name ' + st.Name);
        System.debug('@@@ Age ' + st.Age);
        
    }
    public void StoreMultipleValues(String crName, Integer crDuration, String stName, Integer stAge){
        List<Student> lstStud = new List<Student>();
        this.course = crName;
        this.duration = crDuration;
        
        Student st = new Student();
        st.Name = stName;
        st.age = stAge;
        
        Student stu = new Student();
        stu.Name = stName;
        stu.age = stAge;
        
        lstStud.add(st);
        lstStud.add(stu);
        system.debug('Calling 2nd method');
        system.debug('$$ Course: '+course);
        system.debug('$$ duration: '+duration);
        system.debug('$$ Name: '+st.Name);
        system.debug('$$ Age: '+st.Age);
        system.debug('$$ lstStud: '+lstStud);
    }
    public class Student{
        public String Name;
        public Integer Age;
    }
}