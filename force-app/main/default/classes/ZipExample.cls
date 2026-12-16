public with sharing class ZipExample {
  public static void runExample() {
    // 1. Create ZIP archive with one text file
    Compression.ZipWriter writer = new Compression.ZipWriter();
    String message = 'Hello! This Text was Zipped and UnZipped in Apex.';
    writer.addEntry('HELLO.txt', Blob.valueOf(message));//Adds an entry to the zip file with the specified name and content.
    Blob zipBlob = writer.getArchive();//Compresses the zip entries and generates a ZIP archive.

    // 2. Save ZIP as a File
    ContentVersion cv = new ContentVersion(
      Title = 'SimpleDemo',
      PathOnClient = 'SimpleDemo.Zip',
      versionData = zipBlob
    );
    insert cv;
    Id versionId = cv.Id;

    // 3. Retrieve the ZIP back from ContentVersion
    cv = [SELECT VersionData FROM ContentVersion WHERE Id = :versionId];
    Blob storedZip = cv.VersionData;

    // 4. Extract the file and log contents
    Compression.zipReader reader = new Compression.ZipReader(storedZip);
    for (Compression.ZipEntry entry : reader.getEntries()) {
        String entryName = entry.getName();
        // Skip folders (names ending with '/')
        if (!entryName.endsWith('/')) {
        Blob fileBlob = reader.extract(entry);
        String fileText = fileBlob.toString();
        System.debug('Extracted file: ' + entryName);
        System.debug('Contents: ' + fileText);
        }
    }
  }
}