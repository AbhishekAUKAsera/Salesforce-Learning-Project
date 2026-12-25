/**
 * @description Iterable wrapper around AggregateResultIterator, used as the start()
 *              scope of a batch job that works on Opportunity aggregates.
 * 
 * AggregateResultIterable (इटररेबलクラス)
Ye Iterable interface implement karta hai AggregateResult par.
Sirf kaam karta hai new AggregateResultIterator() return karna.
Use hota hai Batch job ke start() method mein jo batch ko data supply karta hai.
 */
Global class AggregateResultIterable implements Iterable<AggregateResult>{
    
    /**
     * @description Creates a new iterator over the Opportunity aggregate results.
     * @return A new AggregateResultIterator instance.
     */
    global Iterator<AggregateResult> iterator(){
        return new AggregateResultIterator();
    }
}