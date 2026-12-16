public class FruitController {
    Public static void getFruit(String className){
        /*
		FruitInterface objFruit;        
        if(className == 'MangoFruit'){
            objFruit = new MangoFruit();
        }
        else if(className == 'OrangeFruit'){
            objFruit = new OrangeFruit();
        }
        objFruit.printFruitName();*/
        
        //IMPROVED VERSION OF ABOVE CODE
        Type dynamicApexType = Type.forName(className);
        System.debug('dynamicApexType'+dynamicApexType);
		FruitInterface objFruit = (FruitInterface) dynamicApexType.newInstance();
        objFruit.printFruitName();
    }
}