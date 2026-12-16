import { LightningElement, track} from 'lwc';
import postOfficeByPincode from '@salesforce/apex/PostalNewTesting.postOfficeByPincode';
export default class PostalDepartmentApiTesting extends LightningElement {

    @track pinCode;
    @track branchName;
    @track pinCodeBasisResults;
    @track branchBasisResults;

    fetchPinCode(event){
        this.pinCode = event.target.value;
    }
    fetchBranchName(event){
        this.branchName = event.target.value;
    }
    getPostalBranchDetails(event){
        if(this.pinCode != null){
            postOfficeByPincode({pincode : this.pinCode})
            .then((result) => {
                this.pinCodeBasisResults = result;
                console.log('pinCodeBasisResults ' + this.pinCodeBasisResults);
              })
              .catch((error) => {
                this.error = error;
              });
        }
    }
}