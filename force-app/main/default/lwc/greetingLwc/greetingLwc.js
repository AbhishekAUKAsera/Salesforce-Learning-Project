import { LightningElement } from 'lwc';
import {greetings} from 'c/greetingService';

export default class GreetingLwc extends LightningElement {
    message;
    setGreetingMessage(){
        this.message = greetings();//'Hey!! Welcome Yuvan Meri Jaan'
    }
}