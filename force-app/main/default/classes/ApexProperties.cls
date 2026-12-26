public with sharing class ApexProperties {
  public integer counter {
    get {
      return counter;
    }
    set {
      counter = value;
    }
  }

  public Integer readOnlyCounter {
    get {
      return readOnlyCounter;
    }
  }

  public Integer writeOnlyCounter {
    set {
      writeOnlyCounter = value;
    }
  }
}
/*
This class demonstrates Apex property access modifiers—a fundamental concept in Salesforce Apex programming:

counter - Normal property with both getter and setter. Can be used like: obj.counter = 10; Integer val = obj.counter;
readOnlyCounter - Has only a getter. The value is typically initialized in the constructor or set via a static method, but cannot be modified directly from outside the class. Useful for tracking counts, timestamps, or read-only metrics.
writeOnlyCounter - Has only a setter. Allows external code to set a value, but the value cannot be read back. Useful for accepting input that doesn't need to be exposed, like configuration values or temporary calculations.
*/