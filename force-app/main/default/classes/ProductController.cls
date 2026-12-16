public with sharing class ProductController {
    static Integer PAGE_SIZE = 8;

    public class Filters {
        @AuraEnabled
        public string searchKey { get; set; }

        public Filters() {
        }
    }
    @AuraEnabled(Cacheable=true)
    public static PagedResult getProducts(Filters filters, Integer PageNumber) {
        String Key = '';
        String WhereClause = '';
        String criteria;

        if (filters != null) {
        if (!String.isEmpty(filters.searchKey)) {
            key = '%' + filters.searchKey + '%';
            criteria = 'Name LIKE : key';
            WhereClause = 'WHERE ' + criteria;
        }
        }
        Integer pageSize = ProductController.PAGE_SIZE; //8
        Integer offset = (pageNumber - 1) * pageSize; //0, 8, 16, 24... (Number of Records to Skip..)
        PagedResult result = new PagedResult();
        result.pageSize = pageSize; //8
        result.pageNumber = pageNumber; //let 1, 2, 3, 4...
        result.totalItemCount = Database.countQuery(
        'Select Count() from Product2 ' + WhereClause
        );
        result.records = Database.query(
        'SELECT id, ProductCode, Family, Name, Description, DisplayUrl FROM Product2 ' +
        WhereClause +
        ' WITH SECURITY_ENFORCED ' +
        'ORDER BY Name LIMIT :pageSize OFFSET :offset'
        );

        System.debug('RESULT ' + result);

        return result;
    }

    @AuraEnabled(cacheable=true)
    public static List<Product2> getProductsWithoutParams() {
        return [SELECT Id, Name FROM Product2 LIMIT 10];
    }

    @AuraEnabled(cacheable=true)
    public static Product2 getProductById(String productId) {
        return [SELECT Id, Name FROM Product2 WHERE Id=:productId LIMIT 1];
    } 

 }