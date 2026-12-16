import { LightningElement } from 'lwc';
import { NavigationMixin } from 'lightning/navigation';

export default class SourceLwcNew extends NavigationMixin(LightningElement) {

    navigateToLWCWithoutAura(event){
        event.preventDefault();
        let componentDef = {
            componentDef : 'c:targetLwcNew',
            attributes : {
                label : 'Navigated From Another LWC  Without Using Aura'
            }
        };

         // Encode the componentDefinition JS object to Base64 format to make it url addressable
         let encodedComponentDef = btoa(JSON.stringify(componentDef));
         this[NavigationMixin.Navigate]({
            type: 'standard__webPage',
            attributes : {
                url : '/one/one.app#' + encodedComponentDef
            }
         });
    }
     // navigate to another LWC using Aura
     navitageToLWCUsingAura(event) {
        event.preventDefault();
        this[NavigationMixin.Navigate]({
            type: 'standard__component',
            attributes: {
                componentName: 'c__targetLWCAura'//aura component name
            }
        });
    }
}