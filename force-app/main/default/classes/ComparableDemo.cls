public class ComparableDemo {
    public static void runDemo(){
        List<Employee> empList = new List<Employee>{new Employee('Alice', 5000),
            new Employee('Bob', 3000),
            new Employee('Charlie', 7000)};
                empList.sort();
        
        for (Employee e : empList) {
            System.debug(e.name + ' => ' + e.salary);
        }
    }
}