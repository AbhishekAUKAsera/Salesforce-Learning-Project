public class QRCodeController 
{
   Public String imageUrl{get;set;}
  
   Public QRCodeController()
   {
     String data = uniquecode();
     imageurl = 'https://barcode.tec-it.com/barcode.ashx?data='+data+'&code=Code128&dpi=96&dataseparator=';
   }
   
   Public static string uniquecode()
   {
     final String chars = 'ABCDEFGHIZKLMNOPQRSTUVWXYZ0123456789abcdefghijklmnopqrstuvwxyz';
     String guid = '';
     while(guid.length() < 5)
     {
       integer idx = Math.mod(Math.abs(Crypto.getRandomInteger()), chars.length());
       guid += chars.substring(idx, idx+1);
     }
     return guid;
   }
   
   
}