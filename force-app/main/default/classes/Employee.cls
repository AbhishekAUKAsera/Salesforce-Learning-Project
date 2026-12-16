public class Employee Implements comparable {
	public string Name;
    public integer Salary;
    
    public Employee(String Name, Integer Salary){
        this.Name = Name;
        this.Salary = Salary;
    }
    public Integer compareTo(Object obj){
        Employee other = (Employee)obj;
        if(this.Salary == other.Salary){
            return 0;
        }
        return this.Salary > other.Salary ? 1 : -1;
    }
}