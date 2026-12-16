import { LightningElement, track} from 'lwc';
const BASE_IMAGE_URL = 'https://sfdc-demo.s3-us-west-1.amazonaws.com/ecars';
const BASE_IMAGE_URL1 = 'https://s3-us-west-2.amazonaws.com/s.cdpn.io/13764/color-change-car-base.png';
const COLORS = ['red', 'green', 'black', 'blue', 'white'];
export default class CarColorPicker extends LightningElement {
    @track colors=COLORS;
    @track selectedColor = this.colors[0]; //default red color.
    get SelectedImage(){
        //return `${BASE_IMAGE_URL}/car_${this.selectedColor}.jpg`;
        //"https://s3-us-west-2.amazonaws.com/s.cdpn.io/13764/color-change-car-base.png"
        if(this.selectedColor === 'red')
        {
           return 'https://media.zigcdn.com/media/model/2020/Jul/wraith-1_360x240.jpg';
        }
        else if(this.selectedColor === 'green')
        {
            return 'https://s3-us-west-2.amazonaws.com/s.cdpn.io/13764/color-change-car-base.png';
        }
        else if(this.selectedColor === 'black'){
            return 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTs6oSI3bRgoHfv1RJvf4j4JWwD6quxQILxFMFkaOHeX8hQtuasVXejU4JxU06DK6oKnMk&usqp=CAU';
        }
        else if(this.selectedColor === 'blue'){
            return 'https://cdni.autocarindia.com/utils/imageresizer.ashx?n=https://cms.haymarketindia.net/model/uploads/modelimages/WraithModelImage.jpg&w=350&h=251&q=90&c=1';
        }
        else{
            return 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTWmdn1Ohao0AGmWnJhDlQAJD0N0rd7XLbmSA&usqp=CAU';
        }
        
    }
    selectedHandler(event){
        this.selectedColor = event.target.dataset.color;
        console.log('SELECTED COLOR ' + this.selectedColor);
    }

    get selectedClass(){
       return this.selectedColor;
    }
}