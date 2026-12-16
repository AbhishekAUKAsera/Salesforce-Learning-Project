import { LightningElement } from 'lwc';

export default class LwcInlineStyleCss extends LightningElement 
{
    customCss = 'regularContentBox';

    fadeTopAction(){           
        
        this.template.querySelector('.regularContentBox').classList.remove('fadeBottom');
        this.template.querySelector('.regularContentBox').classList.remove('fadeleft');
        this.template.querySelector('.regularContentBox').classList.remove('fadeIn');    
        this.template.querySelector('.regularContentBox').classList.remove('fadeRight');  
        this.template.querySelector('.regularContentBox').classList.remove('fadeLeftSlide');  
        this.template.querySelector('.regularContentBox').classList.remove('zoomFadeIn'); 
        this.template.querySelector('.regularContentBox').classList.add('fadeTop');
    }
    fadeBottomAction(){ 
        
        this.template.querySelector('.regularContentBox').classList.remove('fadeTop');        
        this.template.querySelector('.regularContentBox').classList.remove('fadeleft');
        this.template.querySelector('.regularContentBox').classList.remove('fadeIn');    
        this.template.querySelector('.regularContentBox').classList.remove('fadeRight');  
        this.template.querySelector('.regularContentBox').classList.remove('fadeLeftSlide');  
        this.template.querySelector('.regularContentBox').classList.remove('zoomFadeIn'); 
        this.template.querySelector('.regularContentBox').classList.add('fadeBottom');
    }
    fadeLeftAction(){ 
        this.template.querySelector('.regularContentBox').classList.remove('fadeTop');
        this.template.querySelector('.regularContentBox').classList.remove('fadeBottom');        
        this.template.querySelector('.regularContentBox').classList.remove('fadeIn');    
        this.template.querySelector('.regularContentBox').classList.remove('fadeRight');  
        this.template.querySelector('.regularContentBox').classList.remove('fadeLeftSlide');  
        this.template.querySelector('.regularContentBox').classList.remove('zoomFadeIn'); 
        this.template.querySelector('.regularContentBox').classList.add('fadeleft');
    }   
    fadeInAction(){             
        this.template.querySelector('.regularContentBox').classList.remove('fadeTop');
        this.template.querySelector('.regularContentBox').classList.remove('fadeBottom');
        this.template.querySelector('.regularContentBox').classList.remove('fadeleft');           
        this.template.querySelector('.regularContentBox').classList.remove('fadeRight');  
        this.template.querySelector('.regularContentBox').classList.remove('fadeLeftSlide');  
        this.template.querySelector('.regularContentBox').classList.remove('zoomFadeIn'); 
        this.template.querySelector('.regularContentBox').classList.add('fadeIn');
    }
    fadeRightAction(){      
        this.template.querySelector('.regularContentBox').classList.remove('fadeTop');
        this.template.querySelector('.regularContentBox').classList.remove('fadeBottom');
        this.template.querySelector('.regularContentBox').classList.remove('fadeleft');
        this.template.querySelector('.regularContentBox').classList.remove('fadeIn'); 
        this.template.querySelector('.regularContentBox').classList.remove('fadeLeftSlide');  
        this.template.querySelector('.regularContentBox').classList.remove('zoomFadeIn'); 
        this.template.querySelector('.regularContentBox').classList.add('fadeRight');
    }
    fadeLeftSlideAction(){      
        this.template.querySelector('.regularContentBox').classList.remove('fadeTop');
        this.template.querySelector('.regularContentBox').classList.remove('fadeBottom');
        this.template.querySelector('.regularContentBox').classList.remove('fadeleft');
        this.template.querySelector('.regularContentBox').classList.remove('fadeIn');    
        this.template.querySelector('.regularContentBox').classList.remove('fadeRight');           
        this.template.querySelector('.regularContentBox').classList.remove('zoomFadeIn'); 
        this.template.querySelector('.regularContentBox').classList.add('fadeLeftSlide');
    }
    fadeZoomAction(){            
        this.template.querySelector('.regularContentBox').classList.remove('fadeTop');
        this.template.querySelector('.regularContentBox').classList.remove('fadeBottom');
        this.template.querySelector('.regularContentBox').classList.remove('fadeleft');
        this.template.querySelector('.regularContentBox').classList.remove('fadeIn');    
        this.template.querySelector('.regularContentBox').classList.remove('fadeRight');  
        this.template.querySelector('.regularContentBox').classList.remove('fadeLeftSlide');                  
        this.template.querySelector('.regularContentBox').classList.toggle('zoomFadeIn');
    }
 
}