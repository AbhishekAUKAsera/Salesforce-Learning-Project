import { LightningElement } from "lwc";
import SalesforceNoob from "@salesforce/resourceUrl/SalesforceNoob";

//THIS REFERENCE NAME OF STATIC RESOURCE REFERS TO THE ZIP FOLDER NAME THAT IS UPLOADED ON THE STATIC RESOURCE
export default class CarouselDemoBySalesforceNoob extends LightningElement {
  //Dummy Data Create Array of Object
  /*
    carouselArray = [
        {
        id: "1",
        header: "AB de Villiers Turns 36, Virat Kohli Leads The Wishes",
        src: "https://c.ndtvimg.com/2019-07/str5ff0o_virat-kohli-ab-de-villiers-ipl_625x300_13_July_19.jpg",
        href: "https://sports.ndtv.com/cricket/ab-de-villiers-turns-36-virat-kohli-leads-the-wishes-2181477",
        description: "AB de Villiers Turns 36, Virat Kohli Leads The Wishes",
        alternativeText: "AB de Villiers Turns 36, Virat Kohli Leads The Wishes |"
        },
        {
        id: "2",
        header: "Kiara advani and Siddharth Malhotra",
        src: "https://i.pinimg.com/736x/e6/8c/f4/e68cf43115d5c2431f0cd44465c0ba7a.jpg",
        href: "https://in.pinterest.com/sharmadivya08/kiara-advani-and-siddharth-malhotra/",
        description: "Kiara advani and Siddharth Malhotra Image",
        alternativeText: "Kiara advani and Siddharth Malhotra"
        },
        {
        id: "3",
        header:
            "Exclusive | Shah Rukh Khan says his kids are ‘my biggest critics’: ‘My family is my North Star who keep me grounded’",
        src: "https://images.indianexpress.com/2026/02/srk-fam-1.jpg?w=1200",
        href: "https://indianexpress.com/article/entertainment/bollywood/shah-rukh-khan-says-his-kids-are-my-biggest-critics-my-family-is-my-north-star-10533269/",
        description:
            "Exclusive | Shah Rukh Khan says his kids are ‘my biggest critics’: ‘My family is my North Star who keep me grounded’",
        alternativeText:
            "Exclusive | Shah Rukh Khan says his kids are ‘my biggest critics’: ‘My family is my North Star who keep me grounded’"
        }
    ];
    */

  carouselArrayUsingStaticResource = [
    {
      id: "1",
      header: "3 HEROES",
      src: SalesforceNoob + "/StaticResourceImagesFolder/3Heroes.jpg",
      href: "https://sports.ndtv.com/cricket/ab-de-villiers-turns-36-virat-kohli-leads-the-wishes-2181477",
      description: "AB de Villiers Turns 36, Virat Kohli Leads The Wishes",
      alternativeText: "AB de Villiers Turns 36, Virat Kohli Leads The Wishes |"
    },
    {
      id: "2",
      header: "ARSHADEEP SINGH",
      src: SalesforceNoob + "/StaticResourceImagesFolder/ArshadeepSingh.jpg",
      href: "https://in.pinterest.com/sharmadivya08/kiara-advani-and-siddharth-malhotra/",
      description: "Kiara advani and Siddharth Malhotra Image",
      alternativeText: "Kiara advani and Siddharth Malhotra"
    },
    {
      id: "3",
      header:"GREATEST INDIAN CRICKETERS",
      src:
        SalesforceNoob +
        "/StaticResourceImagesFolder/GreatestIndianCricketers.jpg",
      href: "https://indianexpress.com/article/entertainment/bollywood/shah-rukh-khan-says-his-kids-are-my-biggest-critics-my-family-is-my-north-star-10533269/",
      description:
        "Exclusive | Shah Rukh Khan says his kids are ‘my biggest critics’: ‘My family is my North Star who keep me grounded’",
      alternativeText:
        "Exclusive | Shah Rukh Khan says his kids are ‘my biggest critics’: ‘My family is my North Star who keep me grounded’"
    },
    {
      id: "4",
      header:"JIMMY ANDERSON",
      src: SalesforceNoob + "/StaticResourceImagesFolder/JamesAnderson.jpg",
      href: "https://indianexpress.com/article/entertainment/bollywood/shah-rukh-khan-says-his-kids-are-my-biggest-critics-my-family-is-my-north-star-10533269/",
      description:
        "Exclusive | Shah Rukh Khan says his kids are ‘my biggest critics’: ‘My family is my North Star who keep me grounded’",
      alternativeText:
        "Exclusive | Shah Rukh Khan says his kids are ‘my biggest critics’: ‘My family is my North Star who keep me grounded’"
    },
    {
      id: "5",
      header:"MAHENDRA SINGH DHONI",
      src: SalesforceNoob + "/StaticResourceImagesFolder/MSDhoni.jpg",
      href: "https://indianexpress.com/article/entertainment/bollywood/shah-rukh-khan-says-his-kids-are-my-biggest-critics-my-family-is-my-north-star-10533269/",
      description:
        "Exclusive | Shah Rukh Khan says his kids are ‘my biggest critics’: ‘My family is my North Star who keep me grounded’",
      alternativeText:
        "Exclusive | Shah Rukh Khan says his kids are ‘my biggest critics’: ‘My family is my North Star who keep me grounded’"
    },
    {
      id: "6",
      header:"PRIYA PUNIYA",
      src: SalesforceNoob + "/StaticResourceImagesFolder/PriyaPuniya.jpg",
      href: "https://indianexpress.com/article/entertainment/bollywood/shah-rukh-khan-says-his-kids-are-my-biggest-critics-my-family-is-my-north-star-10533269/",
      description:
        "Exclusive | Shah Rukh Khan says his kids are ‘my biggest critics’: ‘My family is my North Star who keep me grounded’",
      alternativeText:
        "Exclusive | Shah Rukh Khan says his kids are ‘my biggest critics’: ‘My family is my North Star who keep me grounded’"
    },
    {
        id: "7",
        header:"SMRITI MANDHANA",
        src: SalesforceNoob + "/StaticResourceImagesFolder/SmritiMandhana.jpg",
        href: "https://indianexpress.com/article/entertainment/bollywood/shah-rukh-khan-says-his-kids-are-my-biggest-critics-my-family-is-my-north-star-10533269/",
        description:
          "Exclusive | Shah Rukh Khan says his kids are ‘my biggest critics’: ‘My family is my North Star who keep me grounded’",
        alternativeText:
          "Exclusive | Shah Rukh Khan says his kids are ‘my biggest critics’: ‘My family is my North Star who keep me grounded’"
    }

  ];
}