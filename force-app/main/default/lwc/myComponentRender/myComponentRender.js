import { LightningElement } from 'lwc';
import myComponentOne from './myComponentOne.html';
import myComponentTwo from './myComponentTwo.html';

export default class MyComponentRender extends LightningElement {
    mycomponentTemplate=true;

    render(){

        return this.mycomponentTemplate ? myComponentOne : myComponentTwo;
    
      }
    
      changeTemplate(){
    
          this.mycomponentTemplate=!this.mycomponentTemplate;
    
      }
}