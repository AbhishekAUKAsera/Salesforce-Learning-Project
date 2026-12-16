import { LightningElement, api, track} from "lwc";

export default class DisplayNavigationData extends LightningElement {
   @api title;
   @api subtitle;
   @track box = 'box-border';
   
    getData(event) {
      console.log("Event Data " + JSON.stringify(event.detail));
      let nameValue = event.detail.name;
      let labelValue = event.detail.label;
      let idValue = event.detail.id;
      let descriptionValue = event.detail.description;
      console.log("nameValue in displyNavigation: " + nameValue);
      console.log("labelValue in displayNavigation: " + labelValue);
      console.log("idValue in displayNavigation: " + idValue);
      console.log("descriptionValue in displayNavigation: " + descriptionValue);
    }
}