public class TimeZoneConverter {
    public static DateTime convertTimeZone(DateTime dt, String fromTimeZoneId, String toTimeZoneId) {
        TimeZone fromTimeZone = TimeZone.getTimeZone(fromTimeZoneId);
        System.debug('fromTimeZone ' + fromTimeZone);
        TimeZone toTimeZone = TimeZone.getTimeZone(toTimeZoneId);
        System.debug('toTimeZone ' + toTimeZone);
        Integer offsetFrom = fromTimeZone.getOffset(dt) / 1000;
        System.debug('offsetFrom ' + offsetFrom);
        Integer offsetTo = toTimeZone.getOffset(dt) / 1000;
  		System.debug('offsetTo ' + offsetTo);
        DateTime adjustedDateTime = dt.addSeconds(offsetTo - offsetFrom);
        System.debug('adjustedDateTime ' + offsetTo);
        return adjustedDateTime;
    }
}