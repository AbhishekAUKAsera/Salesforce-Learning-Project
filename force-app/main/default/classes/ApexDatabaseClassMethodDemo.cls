public class ApexDatabaseClassMethodDemo {
	
    public static void insertDatabaseClassMethods(){
        
        List<Account> accList = new List<Account>();
        
        Account accObject1 = new Account();
        accObject1.name = 'Sale-FORce';
        
        Account accObject2 = new Account();
        accObject2.Name = 'Jurassic World';
        
        accList.add(accObject1);
        accList.add(accObject2);
        
        System.debug('accList: ' + accList);
        
        Database.SaveResult[] insertList = Database.insert(accList, false);
        System.debug('Result after insertion: ' + insertList);
        
        for(Database.SaveResult sr : insertList){
            if(sr.isSuccess()){
                System.debug('Successfully inserted Record with id: ' + sr.getId());
            }
            else{
                for(Database.error err : sr.getErrors()){
                    System.debug(err.getStatusCode() + ':' + err.getMessage());
                    System.debug('Account field that affected this error: ' + err.getFields());
                }
            }
        }
    }
    
    public static void updateDatabaseClassMethods(){
        List<Account> accList = new List<Account>();
        
        Account acc = [SELECT id, name from Account where id='0015g00000jBOVQAA4'];
        
        acc.Name = 'Ayodhya Ram Mandir';
        acc.Phone = '7800138904';
        acc.Rating = 'Hot';
        Acc.Active__c = 'Yes';
        acc.Description = 'Ayodhya Ram Mandir: भगवन श्री Ram की Kundali में क्या था दोष जिस कारण जाना पड़ा वनवास | #local18 The Ram Mandir is a Hindu temple that is under construction in Ayodhya, Uttar Pradesh, India. It is located at the site of Ram Janmabhoomi, the hypothesized birthplace of Rama, a principal deity of Hinduism.[6][7] The site is the former location of the Babri Masjid which was built in 16th century CE after the demolition of an existing non-Islamic structure. The idols of Rama and Sita were placed in the mosque in 1949, before it was attacked and demolished in 1992.[8][9][10] In 2019, the Supreme Court of India delivered the verdict to give the disputed land to Hindus for construction of a temple, while Muslims would be given land elsewhere to construct a mosque.[11] The court referenced a report from the Archaeological Survey of India (ASI) as evidence suggesting the presence of a structure beneath the demolished Babri Masjid, that was found to be non-Islamic.[12] However, the ASI report has been heavily disputed by critics.[13][14][15][16] The bhumi pujan (transl. ground breaking ceremony) for the commencement of the construction of Ram Mandir was performed on 5 August 2020, by Prime Minister Narendra Modi.[17] The temple, currently under construction, is being supervised by the Shri Ram Janmabhoomi Teerth Kshetra Trust. The inauguration of the temple is scheduled for 22 January 2024.[18] The temple has attracted a number of controversies due to alleged misuse of donation, sidelining of its major activists and politicisation of the temple by the BJP.[';
        acc.BillingCity = 'Ayodhya';
        acc.BillingCountry = 'India';
        acc.BillingStreet = 'Mandir Nirman Karyashala, Ramghat Chauraha, Near Manas Bhawan';
        acc.BillingState = 'Uttar Pradesh';
        acc.Industry = 'Construction';
        acc.Website = 'https://srjbtkshetra.org/main-temple/';
        
        accList.add(acc);
        
        Database.SaveResult[] updatingList = Database.update(accList, False);
        
        for(Database.SaveResult sr : updatingList){
            if(sr.isSuccess()){
                System.debug('Updated Successfully with Record Id...: ' + sr.getId());
            }else{
                for(Database.Error err : sr.getErrors()){
                    System.debug('error occured: ' + err.getMessage());
                }
            }
        }
    }
}