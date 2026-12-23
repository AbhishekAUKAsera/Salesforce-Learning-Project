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
           return 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcREXuJGQLgzdNLNsIFInnmrpHcW4PIDqm-rGYcXMsEQCg&s=10';
        }
        else if(this.selectedColor === 'green')
        {
            return 'https://s3-us-west-2.amazonaws.com/s.cdpn.io/13764/color-change-car-base.png';
        }
        else if(this.selectedColor === 'black'){
            return 'https://static.vecteezy.com/system/resources/thumbnails/071/282/702/small/futuristic-luxury-car-front-view-close-up-illuminated-headlights-glowing-in-the-dark-glossy-black-paint-reflecting-minimal-light-sleek-aerodynamic-design-luxury-car-photo.jpeg';
        }
        else if(this.selectedColor === 'blue'){
            return 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQ0gsP1xIOnpwC3zx6yaY9NSIKE040G6w47_KzWNOV7IA&s';
        }
        else{
            return 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTHV4DKwxSuyoybZ4rO4lTTEd_W_xk9yeFX9pv6YhzFzg&s=10';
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