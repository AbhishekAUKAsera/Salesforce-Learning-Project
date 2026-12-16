public class WrapperclassExample {
    
    Public FavHeroineWrapper ObjFavhero {get;set;}
    List<FavHeroineWrapper> listofHeores{get;set;}
    Public WrapperclassExample(){
        ObjFavhero = new FavHeroineWrapper();
        
        ObjFavhero.Sname = 'Ab Devilliers';
        ObjFavhero.Age = 38;
        ObjFavhero.isMarried = True;
        ObjFavhero.decHeight = 6.2;
        
        listofHeores.add(ObjFavhero);
        
        FavHeroineWrapper ObjFavhero1 = new FavHeroineWrapper();
        	ObjFavhero1.Sname = 'Shane Watson';
        	ObjFavhero1.Age = 38;
        	ObjFavhero1.isMarried = True;
        	ObjFavhero1.decHeight = 6.9;
        
        listofHeores.add(ObjFavhero1);
    }
    
    Public Class FavHeroineWrapper{
        Public String Sname{get;set;}
        Public Integer Age{get;set;}
        Public boolean isMarried{get;set;}
        Public Decimal decHeight{get;set;}
    }

}