import { LightningElement } from "lwc";
import CAROUSEL_IMAGES from "@salesforce/resourceUrl/Carousel";
export default class CustomCarouselWrapper extends LightningElement {
  /*CAROUSEL_IMAGES - > is our Zip folder that we uploaded in static resource 
    and in that Carousel is our nested folder and in that we have the image
    */
  slides = [
    {
      image: `${CAROUSEL_IMAGES}/Carousel/carla_manneh-tiger-10327175_1920.jpg`,
      heading: "Caption one",
      description: "Tiger, Water, Predator image."
    },
    {
      image: `${CAROUSEL_IMAGES}/Carousel/davidclode-iguana-10371066_1920.jpg`,
      heading: "Caption two",
      description: "Iguana, Fijian iguana, Reptile image"
    },  
    {
      image: `${CAROUSEL_IMAGES}/Carousel/franziska_stier-hawksbill-turtle-10388609_1920.jpg`,
      heading: "Caption three",
      description: "Hawksbill turtle, Sea turtle, Underwater image."
    },
    {
      image: `${CAROUSEL_IMAGES}/Carousel/jwvein-butterfly-10370024_1920.jpg`,
      heading: "Caption Four",
      description: "Butterfly, Flower, Nature image."
    },
    {
      image: `${CAROUSEL_IMAGES}/Carousel/sanoojck-road-7992161_1920.jpg`,
      heading: "Caption five",
      description: "You can add description of Fifth slide here"
    },
    {
      image: `${CAROUSEL_IMAGES}/Carousel/shimabdinzade-girl-9849745_1920.jpg`,
      heading: "Caption Six",
      description: "You can add description of Sixth slide here"
    },
    {
      image: `${CAROUSEL_IMAGES}/Carousel/storme22k-lizard-10350485_1920.jpg`,
      heading: "Caption Seven",
      description: "You can add description of Seventh slide here"
    },
    {
      image: `${CAROUSEL_IMAGES}/Carousel/wallner-seagull-10371327_1920.jpg`,
      heading: "Caption Eight",
      description: "You can add description of Eighth slide here"
    }
  ];
}