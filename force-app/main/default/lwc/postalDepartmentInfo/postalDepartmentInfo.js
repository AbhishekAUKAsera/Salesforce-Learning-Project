import { LightningElement, track, api} from 'lwc';
import postOfficeByPincode from '@salesforce/apex/PostalDepartmentAPI.postOfficeByPincode';
import postOfficeByBranchName from '@salesforce/apex/PostalDepartmentAPI.postOfficeByBranchName';

export default class PostalDepartmentInfo extends LightningElement {
    @track pinCode;
    @track branchName;
    @track pinCodeBasisResults;
    @track branchBasisResults;

    fetchPinCode(event){
        this.pinCode = event.target.value;
        console.log('PinCode ' + this.pinCode);
    }
    fetchBranchName(event){
        this.branchName = event.target.value;
        console.log('branchName ' + this.branchName);
    }
    getPostalBranchDetails(event){
        if(this.pinCode != null){
            postOfficeByPincode({pincode : this.pinCode})
            .then((result) => {
                this.pinCodeBasisResults = result;
                console.log('pinCodeBasisResults ' + JSON.stringify(this.pinCodeBasisResults));
              })
              .catch((error) => {
                this.error = error;
              });
        }
        else{
            postOfficeByBranchName({branchName : this.branchName})
            .then((result) => {
                this.branchBasisResults = result;
                console.log('branchBasisResults ' + JSON.stringify(this.branchBasisResults));
              })
              .catch((error) => {
                this.error = error;
              });
        }
    }
}