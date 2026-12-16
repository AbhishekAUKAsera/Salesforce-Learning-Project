import { LightningElement, api } from "lwc";
import testLabel from "@salesforce/label/c.testLabel";
import testResource from "@salesforce/resourceUrl/testResource";
import SalesforceBearImage from "@salesforce/resourceUrl/SalesforceBearImage";
import userId from "@salesforce/user/Id";
import ACCOUNT_OBJECT from "@salesforce/schema/Account";
import NAME_FIELD from "@salesforce/schema/Account.Name";
import lang from "@salesforce/i18n/lang";
import locale from "@salesforce/i18n/locale";
import currency from "@salesforce/i18n/currency";
import timezone from "@salesforce/i18n/timeZone";

export default class DesignLwcDemo extends LightningElement {
    @api greeting;
    @api heading;
    @api message;
    @api label = {
        testLabel,
        testResource,
        SalesforceBearImage,
        userId,
        ACCOUNT_OBJECT,
        NAME_FIELD,
        lang,
        locale,
        currency,
        timezone
    };
}