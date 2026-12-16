import { LightningElement, track } from 'lwc';

export default class SimpleInterestCalculator extends LightningElement 
{
    @track currentOutput;
    principal;
    rateOfInterest;
    NumberOfYears;

    principleChangeHandler(event)
    {
        this.principal = parseInt(event.target.value);
    }
    TimeChangeHandler(event)
    {
        this.NumberOfYears = parseInt(event.target.value);
    }
    RateChangeHandler(event)
    {
        this.rateOfInterest = parseInt(event.target.value);
    }
    calculateSIHandler()
    {
        this.currentOutput = 'Simple Interest is..: ' + (this.principal*this.NumberOfYears*this.rateOfInterest)/100;
    }

}