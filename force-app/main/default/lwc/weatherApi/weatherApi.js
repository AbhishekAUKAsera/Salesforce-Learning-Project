import { LightningElement } from 'lwc';
import getWeather from '@salesforce/apex/WeatherAPI.getWeather';
export default class WeatherApi extends LightningElement {
    city;
    condition;
    imageURL;

    handleonChange(event){
        this.city = event.target.value;
    }

    getWeatherDetails(event){
        getWeather({ City : this.city }).then((response) => {
            console.log("###Response : " + response);
            let parseData = JSON.parse(response);
            console.log("###parseData : " + JSON.stringify(parseData));
            this.imageURL = parseData.current.condition.icon;
            this.condition = parseData.current.condition.text;
        })
        .catch(error => {
            this.condition = 'No Matching Location found';
            console.log('ERROR ' + error);
        });
    }
}