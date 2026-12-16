import { LightningElement, track} from 'lwc';
import SearchPostalBranches from '@salesforce/apex/SearchIndianPostalBranchesController.SearchPostalBranches';

export default class ShowPostalBranchDetailComponent extends LightningElement {
    @track postalPinCode;
    @track error;

    changePinCode(event){
        this.postalPinCode = event.target.value;
        console.log('POSTAL PINCODE ENTER ' + JSON.stringify(this.postalPinCode));
        
    }
    ShowBranchDetails(){
        SearchPostalBranches({PostalPincode : this.postalPinCode})
            .then((result)=> {
                console.log('RESULT ' + result);
                console.log('RESULT 1 ' + JSON.stringify(result.get('PostalBranchDetails')));
                var obj = JSON.parse(this.postalPinCode);
                console.log('obj ' + obj);
            })
            .catch((error) => {
                this.error = error;
            })


    }

}