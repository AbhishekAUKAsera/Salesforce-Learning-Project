import { LightningElement } from 'lwc';
import { emiCalculator, yearToMonths, monthsToYear } from "c/emiUtility";

export default class EmiCalculator extends LightningElement 
{
    principal = 100000;
    interest = 10;
    tenure = 120;
    emi = 0;
    tenureInMonths = true;

}