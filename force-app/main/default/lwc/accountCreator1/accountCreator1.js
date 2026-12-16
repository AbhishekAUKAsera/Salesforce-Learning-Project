import { LightningElement, api} from "lwc";
import ACCOUNT_OBJECT from "@salesforce/schema/Account";
import NAME_FIELD from "@salesforce/schema/Account.Name";
import WEBSITE_FIELD from "@salesforce/schema/Account.Website";
import Type_Field from "@salesforce/schema/Account.Type";
import RatingData from "@salesforce/schema/Account.Rating";

export default class AccountCreator1 extends LightningElement {
  AccountObject = ACCOUNT_OBJECT;
  AccountName = NAME_FIELD;
  AccountWebsite = WEBSITE_FIELD;
  AccountType = Type_Field;
  AccountRating = RatingData;
  @api recordId;

  handleAccountCreated() {
    // Run code when account is created.
    alert("AccountCreator1 component HandleAccountCreated Method Runs");
  }
}