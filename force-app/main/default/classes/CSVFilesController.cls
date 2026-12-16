public class CSVFilesController {
/**
    @description create a file - generic
    */
    public static void createFile(String versionData, String title) {
        ContentVersion cv = new ContentVersion();
        cv.ContentLocation = 'S'; //denotes it resides on Salesforce
        cv.Title = title; //title of the file
        cv.PathOnClient = title; // full path within Salesforce this can just be the name of file to be in the library
        cv.VersionData = Blob.valueOf(versionData); //file data
        insert cv;
    }
    /**
    @description create a CSV file from a list of Strings each string should be a row
    */
    public static void createCSV(List<String> csvHeaders, List<String> csvRowList, String title){
        String headerRow = String.join(csvHeaders,',') + '\n';
        System.debug(headerRow);
        String concantenatedStr = headerRow;
        System.debug(concantenatedStr);
        Integer i = 0;
        Integer rowListSize = csvRowList.size();
        System.debug(rowListSize);
        //assuming the rowList is in the correct format and each object in the list is a new record
        for(String row :csvRowList){
            System.debug('ROW ' + row);
            i++;
            concantenatedStr += (String)row + ((i != rowListSize) ? '\n' : '');//add new line
        }
        title += '.csv';
        createFile(concantenatedStr, title);
    }
}