public with sharing class WrapperListSortCntrl {
    public List<WrapperCls> ProductList{get;set;}  
    public WrapperListSortCntrl(){  
      ProductList = new List<WrapperCls>();  
      system.debug('Insider');  
      fetchProducts();  
    }  

    public void fetchProducts(){
        for(Product2 p : [select id,Name,Family,Description,IsActive from Product2]){
            Boolean check= false;
            if(p.isActive){
                check = true;
            }
            ProductList.add( new WrapperCls(check, p));
        }
        system.debug('ProductList: '+ProductList);  
        ProductList.sort(); // this Wrapper list will be sort according to checkbox selected (isActive =true)
    }
    //Wrapper cls implements Comparable Interface
    public class WrapperCls implements Comparable{
        //Adds sorting support for Lists that contain non-primitive types, that is, Lists of user-defined
        // types.
        public Boolean selectCheck {get;set;}
        public Product2 prd {get;set;}

        public WrapperCls(Boolean Selectcheck, product2 prd){
            this.selectCheck = Selectcheck;
            this.prd = prd;
        }

        public Integer compareTo(Object ObjectToCompare){
            //Returns an Integer value that is the result of the comparison. 
            WrapperCls compareToWrapperCls = (WrapperCls)ObjectToCompare;
            if(compareToWrapperCls.selectCheck)
                return 1;
            else
                return 0;
        }

    }
}