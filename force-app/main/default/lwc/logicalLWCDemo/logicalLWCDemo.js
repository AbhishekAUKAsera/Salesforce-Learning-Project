import { LightningElement, track, wire } from 'lwc';
import MapDemo from '@salesforce/apex/UtilityClass.MapDemo';
import testName from '@salesforce/apex/UtilityClass.testName';

export default class LogicalLWCDemo extends LightningElement 
{
    @track greeting = 'Hi there';
    @track message = 'LWC Methodology';
    @track records;
    @track error;
    @track maps;

    @track contacts = [
               {
                   Id : '00367483829',
                   Name : 'Funtoosh'
               },
               {
                    Id: '003737282929',
                    Name: 'Ram Lakhan'
               },
               {
                    Id : '00352638489',
                    Name : 'Shahrukh ka Beta Abraham'
               }
    ];
    @wire(testName) 
     listContacts({error, data})
     {
         if(data)
         {
            this.records = data;
            this.error = undefined;
            /* eslint-disable no-console */
            console.log(this.records);
         }
         if(error)
         {
            this.error = error;
            this.records = undefined;
            /* eslint-disable no-console */
           // console.log(error.details.data.message);
         }
     }
     handleClick()
     {
        MapDemo().then(result => {
            console.log('Result in handleclick method..: ' + JSON.stringify(result));
            const options = [];
            for(let key in result)
            {
                if(key)
                {
                    options.push({
                        key : key,
                        value : result[key]
                    })
                }
            }
            console.log('OPTIONS..: ' +JSON.stringify(options));
            this.maps = options;
        })
        .catch(error => {

        });
     }
}