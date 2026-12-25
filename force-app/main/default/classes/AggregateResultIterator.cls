/**
 * @description Iterator over Opportunity aggregate results, grouped by AccountId.
 *              Holds the summed Amount per Account so that a batch job can consume
 *              the aggregates chunk by chunk.
 * 
 * 1. AggregateResultIterator (इटरेटरクラス)
Ye Iterator interface implement karta hai AggregateResult par.
Uske paas ek SOQL query hoti hai jo Opportunities ko AccountId ke hisaab se group karti hai aur har Account ka Amount sum karti hai।
Hamen iski zaroorat padti hai jab hamari data huge ho aur hum sirf kuch-ekggregate records process karna chahte hain, sari data memory mein load na ho (heap limit avoid karne ke liye)।
Key methods:

hasNext() → check karta hai ki aur records hain ya nahi.
next() → current position ka AggregateResult return karta hai aur index badhta hai.
 */
global class AggregateResultIterator implements Iterator<AggregateResult>{
   
    /** @description Opportunity aggregates grouped by AccountId, with the summed Amount as 'total'. */
    private List<AggregateResult> results = [SELECT AccountId, Sum(Amount) total FROM Opportunity WHERE AccountId != null GROUP By AccountId];

    /** @description Current position in the results list. */
    private integer index = 0;

    /**
     * @description Checks whether more aggregate results remain to be read.
     * @return True when the current index is still inside the results list.
     */
    global boolean hasNext(){
        return index < results.size();
    }

    /**
     * @description Returns the aggregate result at the current position and advances the index.
     * @return The next AggregateResult in the results list.
     */
    global AggregateResult next(){
        return results[index++];
    }
} 