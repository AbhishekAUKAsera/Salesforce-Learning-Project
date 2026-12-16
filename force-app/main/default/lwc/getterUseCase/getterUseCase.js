import { LightningElement } from 'lwc';

export default class GetterUseCase extends LightningElement 
{
    studentName = 'Farukh';

    studentBranch='CS';

    get studentDetails(){

        const studDetail = `Name is: ${this.studentName} and Branch is: ${this.studentBranch}`;

       return studDetail;

    }
}