import { LightningElement } from 'lwc';

export default class CurrentLocation extends LightningElement 
{
    lstMarkers = [];
    zoomlevel = "1";
    handleClick(){
        if (navigator.geolocation) {
            console.log('navigator.geolocation ' + JSON.stringify(navigator.geolocation));
            navigator.geolocation.getCurrentPosition(position => {
/*
This asks the browser to find the user's location. Crucially, this will prompt the user with a browser popup asking "Allow this site to know your location?" 
If they click "Allow", it returns a position object containing their coordinates.
*/
                //console.log('navigator.geolocation.getCurrentPosition' + JSON.stringify(navigator.geolocation.getCurrentPosition));
                console.log('position ' + JSON.stringify(position));
                // Get the Latitude and Longitude from Geolocation API
                var latitude = position.coords.latitude;
                console.log('latitude ' + latitude);
                var longitude = position.coords.longitude;
                console.log('longitude ' + longitude);
                
                // Add Latitude and Longitude to the markers list.
                this.lstMarkers = [{
                    location : {
                        Latitude: latitude,
                        Longitude : longitude
                    },
                    title : 'You are here'
                }];
                this.zoomlevel = "4";
            });
        }
    }
}