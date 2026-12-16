// languageExample.js
import { LightningElement } from 'lwc';
import LANG from '@salesforce/i18n/lang';
import DIR from '@salesforce/i18n/dir';

export default class LanguageExample extends LightningElement {
    lang = LANG;
    dir = DIR;

}