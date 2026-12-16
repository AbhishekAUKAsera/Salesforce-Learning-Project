import { LightningElement } from 'lwc';
import SalesforceNoob from '@salesforce/resourceUrl/SalesforceNoob';

export default class LightningCarouselDemo extends LightningElement {
    players = [
            {
                id : '1',
                header : 'First card',
                src : 'https://c.ndtvimg.com/2024-05/35ghp28o_ab-de-villiers-bcci_625x300_24_May_24.jpg?im=FitAndFill,algorithm=dnn,width=806,height=605',
                href : 'https://c.ndtvimg.com/2024-05/35ghp28o_ab-de-villiers-bcci_625x300_24_May_24.jpg?im=FitAndFill,algorithm=dnn,width=806,height=605',
                description : 'First card description'
            },
            {
                id: '2',
                header : 'Second card',
                src : 'https://images.unsplash.com/photo-1639241423587-a9802ac301bc?w=500&auto=format&fit=crop&q=60&ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxzZWFyY2h8MTV8fGpwZ3xlbnwwfHwwfHx8MA%3D%3D',
                href : 'javascript:void(0);',
                description : 'Second card description'
            },
            {
                id : '3',
                header : 'Third card',
                src : 'https://img.freepik.com/free-photo/cute-ai-generated-cartoon-bunny_23-2150288883.jpg',
                href : 'https://www.google.com/url?sa=i&url=https%3A%2F%2Fwww.freepik.com%2Ffree-photos-vectors%2Fkawaii-cartoon&psig=AOvVaw1TkX-FmrbAzqWsbmRjBesn&ust=1746276583002000&source=images&cd=vfe&opi=89978449&ved=0CBQQjRxqFwoTCIjY4a3phI0DFQAAAAAdAAAAABAE',
                description : 'Third card description'
            },
            {
                id : '4',
                header : 'Fourth card',
                src : SalesforceNoob + '\Static Resource Image Folder\clark-tibbs-oqStl2L5oxI-unsplash.jpg',
                href : 'https://www.google.com/url?sa=i&url=https%3A%2F%2Fwww.freepik.com%2Ffree-photos-vectors%2Fkawaii-cartoon&psig=AOvVaw1TkX-FmrbAzqWsbmRjBesn&ust=1746276583002000&source=images&cd=vfe&opi=89978449&ved=0CBQQjRxqFwoTCIjY4a3phI0DFQAAAAAdAAAAABAE',
                description : 'Fourth card description'
            },
            {
                id : '5',
                header : 'Fifth card',
                src : SalesforceNoob + '/Static Resource Image Folder/pexels-rifkyilhamrd-788200.jpg',
                href : 'https://www.google.com/url?sa=i&url=https%3A%2F%2Fwww.freepik.com%2Ffree-photos-vectors%2Fkawaii-cartoon&psig=AOvVaw1TkX-FmrbAzqWsbmRjBesn&ust=1746276583002000&source=images&cd=vfe&opi=89978449&ved=0CBQQjRxqFwoTCIjY4a3phI0DFQAAAAAdAAAAABAE',
                description : 'Fifth card description'
            },
        ]
}