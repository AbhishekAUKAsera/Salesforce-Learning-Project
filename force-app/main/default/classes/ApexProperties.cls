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