import { LightningElement, wire, track } from 'lwc';
//importing the Chart library from Static resources
import ChartJS from '@salesforce/resourceUrl/ChartJS';
import { loadScript } from 'lightning/platformResourceLoader';
import { ShowToastEvent } from 'lightning/platformShowToastEvent';
//importing the apex method.
import getAllAccountsByRating from '@salesforce/apex/AccountController.getAllAccountsByRating';

export default class FourthLwc extends LightningElement {
    // Class properties
    chart;
    chartjsInitialized = false;
    config = {
        type: 'doughnut',
        data: {
            datasets: [
                {
                    data: [],
                    backgroundColor: [
                        'rgb(255, 99, 132)', 'rgb(255, 159, 64)', 
                        'rgb(255, 205, 86)', 'rgb(75,192,192)'
                    ],
                    label: 'Dataset 1'
                }
            ],
            labels: []
        },
        options: {
            responsive: true,
            legend: {
                position: 'right'
            },
            animation: {
                animateScale: true,
                animateRotate: true
            }
        }
    };

    // Wire the Apex method
    @wire(getAllAccountsByRating) accounts({error, data}) {
        if(data) {
            // Debug: Log data to verify structure
            console.log('Account data by rating:', data);
            
            for(var key in data) {
                // Safely access properties
                if(data[key] && data[key].count !== undefined && data[key].label !== undefined) {
                    this.updateChart(data[key].count, data[key].label);
                }
            }
            this.error = undefined;
        }
        else if(error) {
            console.error('Apex Error:', error);
            this.error = error;
            this.accounts = undefined;
        }
    }

    // Life-cycle method: runs after first render
    renderedCallback() {
        if(this.chartjsInitialized) {
            return;  // Already initialized, skip
        }
        this.chartjsInitialized = true;
        
        // Load ChartJS library
        Promise.all([
            loadScript(this, ChartJS)
        ]).then(() => {
            // Find canvas element in template
            const canvas = this.template.querySelector('canvas.donut');
            if(canvas) {
                const ctx = canvas.getContext('2d');
                // FIX: Pass 'config' object, not 'this.chart'
                this.chart = new window.Chart(ctx, this.config);
                console.log('Chart initialized successfully');
            } else {
                console.error('Canvas element not found in template');
                this.dispatchEvent(
                    new ShowToastEvent({
                        title: 'Chart Error',
                        message: 'Canvas element not found in template',
                        variant: 'error'
                    })
                );
            }
        })
        .catch(error => {
            console.error('ChartJS load error:', error);
            this.dispatchEvent(
                new ShowToastEvent({
                    title: 'Error loading ChartJS',
                    message: error.message,
                    variant: 'error'
                })
            );
        });
    }

    // Method to update chart data dynamically
    updateChart(count, label) {
        // Safety check: ensure chart is initialized
        if(!this.chart) {
            console.error('Chart not initialized yet');
            return;
        }
        
        try {
            // Add label (rating value) to chart labels
            this.chart.data.labels.push(label);
            
            // Add count to dataset data
            this.chart.data.datasets.forEach((dataset) => {
                dataset.data.push(count);
            });
            
            // Update chart visualization
            this.chart.update();
        } catch(e) {
            console.error('Error updating chart:', e);
        }
    }
}