public with sharing class SchemaGlobalDescribeToGetObjectName {
  public static String findObjectNameFromRecordIdPrefix(
    String recordIdOrPrefix
  ) {
    String objectName = '';
    try {
      String IdPrefix = String.valueOf(recordIdOrPrefix).substring(0, 3);
      Map<String, Schema.SobjectType> gd = schema.getGlobalDescribe();
      System.debug('GLOBAL DESCRIBE ' + gd);
      System.debug('MAP VALUES ' + gd.Values());
      for (Schema.SobjectType sType : gd.Values()) {
        System.debug('Get Describe () result ' + stype.getDescribe());
        schema.DescribeSobjectResult r = stype.getDescribe();
        System.debug('KEY PREFIX ' + r.getKeyPrefix());
        String prefix = r.getKeyPrefix();
        if (prefix != null && prefix.equals(IdPrefix)) {
          objectName = r.getName();
          System.debug('Object Name! ' + objectName);
          break;
        }
      }
    } catch (Exception ex) {
      System.debug(ex);
    }
    return objectName;
  }
}