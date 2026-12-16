import { LightningElement, track} from 'lwc';
import getAccountList from '@salesforce/apex/AccountController.getAccountList';

export default class DragAndDropTable extends LightningElement {

    @track dragStart;
    @track ElementList=[];

    connectedCallback(){
        getAccountList()
        .then((result) => {
            console.log('RESULT FROM APEX: ' + JSON.stringify(result));
            for(let i = 0; i < result.length; i++){
                this.ElementList.push(result[i]);
            }
            console.log('this.ElementList ' + JSON.stringify(this.ElementList));
        })
        .catch((error) => {
            console.log("###Error : " + error.body.message);
        });
    }
    DragStart(event) {
        this.dragStart = event.target.title;
        console.log('DragStart in DragStart method ' + this.dragStart);
        event.target.classList.add("drag");
    }
    DragOver(event) {
        event.preventDefault();
        return false;
    }
    Drop(event) {
        event.stopPropagation();
        const DragValName = this.dragStart;
        console.log('DragValName in Drop method ' + DragValName);
        const DropValName = event.target.title;
        console.log('DropValName in Drop method ' + DropValName);
        if (DragValName === DropValName) {
          return false;
        }
        const index = DropValName;
        console.log('index in Drop ' + index);
        const currentIndex = DragValName;
        console.log('currentIndex in Drop ' + currentIndex);
        const newIndex = DropValName;
        console.log('newIndex in Drop ' + newIndex);
        Array.prototype.move = function (from, to) {
          this.splice(to, 0, this.splice(from, 1)[0]);
        };
        this.ElementList.move(currentIndex, newIndex);
    }
}