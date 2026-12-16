@JsonAccess(serializable='never' deserializable='never')
public class Product {
    public String productName;
    public integer unitPrice;
    public boolean isStockAvailable;
    public integer discount;
    public String vendorName;	
    public id productId;
    Product()
    {
        isStockAvailable=true;
    }
    
    public static Product parse(String json)
    {
        return (Product) System.JSON.deserialize(json, Product.class);
    }
}