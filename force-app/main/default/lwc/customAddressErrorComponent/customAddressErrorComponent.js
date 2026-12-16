import { LightningElement } from 'lwc';

export default class CustomAddressErrorComponent extends LightningElement {
    city = "San Francisco";

    handleChange(event) {
        this.city = event.target.city;
        console.log('City Changed To ' + JSON.stringify(this.city));
    }
    register() {
        console.log('in');
        const address = this.template.querySelector('lightning-input-address');
        console.log('address' + address);
        let value = address.value;
        console.log('value ' + value);      
        console.log('Street ' + address.street);  
        console.log('City ' + address.city);  
        console.log('country ' + address.country);  
        console.log('City ' + address.city);  
        console.log('province ' + address.province);
        console.log('postalCode ' + address.postalCode);  
        console.log('fieldLevelHelp ' + address.fieldLevelHelp);  

        if(address.province==='CA'){         
            address.setCustomValidityForField('Province cant be CA','province');
            address.reportValidity();
        }
        if(address.city==='San Francisco'){         
            address.setCustomValidityForField('City cant be SanFrancisco It must be INDIA','city');
            address.reportValidity();
        }

        /* const address = this.template.querySelector('lightning-input-address');
         const isValid = address.checkValidity();
         if (isValid) {

         } else {
              address.reportValidity();
         }*/
   }
}