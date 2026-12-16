import { LightningElement } from 'lwc';

export default class FetchApiCurrency extends LightningElement {
    fromCurrency;
    toCurrency;
    amount;
    URL = 'https://api.apilayer.com/fixer/convert?from=';
    convertedAmount;

    get options() {
        return [
            { label: 'US Dollar', value: 'USD' },
            { label: 'Great Britain Pound', value: 'GBP' },
            { label: 'Indian Rupee', value: 'INR' },
            { label: 'Australian dollar', value: 'AUD'},
            { label: 'Canadian dollar', value: 'CAD'},
            { label: 'China yuan renminbi', value: 'CNY'},
            { label: 'New Zealand Dollar', value: 'NZD'},
            { label: 'Brazilian real', value: 'BZR'},
            { label: 'South African rand', value: 'ZAR'},
            { label: 'Swedish krona', value: 'SEK'},
            { label: 'Hong Kong dollar', value: 'HKD'}
        ];
    }
    handleChange(event){
        if(event.target.name == 'fromCurrency'){
            this.fromCurrency = event.target.value;
        }else if(event.target.name == 'toCurrency'){
            this.toCurrency = event.target.value;
        }else if(event.target.name == 'Amount'){
            this.amount = event.target.value;
        }
        console.log('***this.fromCurrency***** ' + this.fromCurrency);
        console.log('***this.toCurrency***** ' + this.toCurrency);
        console.log('***this.amount***** ' + this.amount);
    }
    handleConvert(){
        const date = new Date();
        let month;
        let day;
        if(date.getMonth()<10){
            month = '0'+date.getMonth(); //we starting month from 0 thats why adding here 1
        }
        if(date.getDate()<10){
            day = '0'+date.getDate(); //we starting month from 0 thats why adding here 1
        }
        else{
            day = date.getDate(); 
        }
        let final = date.getFullYear()+'-'+month+'-'+day;
        console.log('--date--', final);
        const finalEndPoint = this.URL + this.fromCurrency + '&to=' + this.toCurrency + '&amount=' + this.amount + '&date=' + final;     
        console.log('finalEndPoint ' + JSON.stringify(finalEndPoint));
        const requestOptions = {
            method : 'GET',
            headers : {
                'Content-Type' : 'application/json',
                'apikey' : 'zi1NvefUVHhhUBxR4MER0MCa840oaPK4'
            },
            //body : JSON.stringify(JSONdata);
        };

        //make callout request, GET method
        fetch(finalEndPoint, requestOptions)
        .then(response => {
            if(!response.ok){
                throw new Error('Network Response was not ok');
            }
            return response.json();
        })
        .then(data=> {
            console.log('---data--- ', data);
            this.convertedAmount = data.result; 
        })
        .catch(error=>{
            console.error('---error occur when call fetch api--');
        })

    }
}