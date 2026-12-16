public with sharing class BreakExample {
    public static void breakExampleWhileLoop(){
        Integer maxNumber = 10;
        //Start at zero
        Integer counter = 0;

        while(counter < maxNumber){

            if(counter == 5){
                //When counter is 5 the break statement is called
                //This will cause the while loop to exist
                //The counter variable will not increment again
                break;
            }

            counter++;
        }

        //Counter will be 5 as the break statement was hit
        System.debug('counter: ' + counter);

    }
    public static void breakExampleForLoop(){
        Integer maxNumber = 10;
        //Start at zero
        Integer counter = 0;
        for(Integer loopCounter = 0; loopCounter < maxNumber; loopCounter++){

            if(counter == 5){
                //When counter is 5 the break statement is called
                //This will cause the loop to exist
                //The counter variable will not increment again
                break;
            }

            counter++;
        }

        //Counter will be 5 as the break statement was hit
        System.debug('counter: ' + counter);

    }
    public static void breakExampleInnerForLoop(){
        Integer maxNumber = 10;
        //Track inner loop increments
        Integer innerLoopNumber = 0;
        //Start at zero
        Integer counter = 0;
        for(Integer loopcounter=0; loopcounter < maxnumber; loopcounter++){
            for(Integer innerLoopCounter = 0; innerLoopCounter < 10; innerLoopCounter++){
                if(innerLoopCounter == 2){
                  // when the inner counter is 2 the break statement is called
                    //This will cause the inner loop to exist
                    break;
                }
                innerLoopNumber++;
            }
            System.debug('Counter before Increment ' + counter);
            counter++;
            System.debug('Counter After Increment ' + counter);
        }
        //Counter will be 10 as there is no break statement in the outer loop
        System.debug('Outer loop counter: ' + counter);

        //Inner loop counter will be 20 as the inner loop hits the break statement on the second iteration
        //because of this the inner loop runs twice for every 1 loop the outer loop does
        System.debug('Inner loop counter: ' + innerLoopNumber);
    }
}