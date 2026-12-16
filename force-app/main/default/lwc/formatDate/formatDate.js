import { LightningElement } from 'lwc';
import LOCALE from '@salesforce/i18n/locale';
import DirectionOfText from '@salesforce/i18n/dir';
import calendarData from '@salesforce/i18n/calendarData';
import currency from '@salesforce/i18n/currency';

export default class FormatDate extends LightningElement 
{
    Locale = LOCALE;
    date = new Date(2022, 11, 8);
    formattedDate = new Intl.DateTimeFormat(LOCALE).format(this.date);
    directionOfText = DirectionOfText;
    calendarData = JSON.stringify(calendarData);
    currencyCode = currency;
}