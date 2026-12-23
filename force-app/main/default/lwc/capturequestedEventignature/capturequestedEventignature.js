import { LightningElement, api } from 'lwc';
import saveSignature from '@salesforce/apex/SignatureLwcHelper.saveSignature';
import { ShowToastEvent } from 'lightning/platformShowToastEvent';

let isDownFlag,
isDotFlag = false,
prevX = 0,
currX = 0,
prevY = 0,
currY = 0;

let x = "#0000A0"; //blue color
let y = 1.5; //weight of line width and dot.

let canvasElement, ctx; //storing canvas context
let dataURL,convertedDataURI; //holds image data

export default class CapturequestedEventignature extends LightningElement 
{
    
    @api recordId;
    @api ContentVersionData;
    @api contentVersionId;

    isSpinner = false;
    //event listeners added for drawing the signature within shadow boundary
    constructor() {
        super();
        this.template.addEventListener('mousemove', this.handleMouseMove.bind(this));
        this.template.addEventListener('mousedown', this.handleMouseDown.bind(this));
        this.template.addEventListener('mouseup', this.handleMouseUp.bind(this));
        this.template.addEventListener('mouseout', this.handleMouseOut.bind(this));
    }

    //retrieve canvase and context
    /*
    The code needs access to the real canvas and its 2D context to draw the signature. The canvas exists only after 
    the template is rendered, so renderedCallback() is the right place to grab it. Without this, the component would 
    not know where/how to draw lines on the canvas.
    Gets the 2D drawing context of the canvas and stores it in ctx. This ctx object provides drawing methods like 
    beginPath(), moveTo(), lineTo(), stroke(), clearRect(), fillRect(), etc.
    */
    renderedCallback(){
        canvasElement = this.template.querySelector('canvas');
        ctx = canvasElement.getContext("2d");
    }

    //handler for mouse move operation
    handleMouseMove(event){
        this.searchCoordinatesForEvent('move', event);
    }
    //handler for mouse down operation
    handleMouseDown(event){
        this.searchCoordinatesForEvent('down', event);
    }

    //handler for mouse up operation
    handleMouseUp(event){
        this.searchCoordinatesForEvent('up', event);
    }
    //handler for mouse out operation
    handleMouseOut(event){
        this.searchCoordinatesForEvent('out', event);
    }
    handleSaveClick(){
        //set to draw behind current content
        ctx.globalCompositeOperation = "destination-over";
        ctx.fillStyle = "#FFF"; //white
        ctx.fillRect(0,0,canvasElement.width, canvasElement.height);

        //convert to png image as dataURL
        dataURL = canvasElement.toDataURL("image/png");
        //convert that as base64 encoding
        convertedDataURI = dataURL.replace(/^data:image\/(png|jpg);base64,/, "");
        this.ContentVersionData = convertedDataURI;
        //call Apex method imperatively and use promise for handling sucess & failure
        this.isSpinner = true;
        saveSignature({
            ContentVersionData: convertedDataURI,
            recordId : this.recordId
        })
        .then(result => {
            this.contentVersionId = result;
            this.dispatchEvent(
                new ShowToastEvent({
                    title: 'Success',
                    message: 'Salesforce File created with Signature',
                    variant: 'success',
                }),
            );
        })
        .catch(error => {
            console.log('error : ',error);
            this.dispatchEvent(
                new ShowToastEvent({
                    title: 'Error creating Salesforce File record',
                    message: error.body.message,
                    variant: 'error',
                }),
            );
        })
        .finally(() => {
            this.isSpinner = false;
        });
    }
    //clear the signature from canvas
    handleClearClick(){
        ctx.clearRect(0, 0, canvasElement.width, canvasElement.height);
    }
    searchCoordinatesForEvent(requestedEvent, event){
        event.preventDefault();//Browser ka default behaviour rok deta hai (jaise unwanted selection/drag na ho).
        if (requestedEvent === 'down') {
            this.setupCoordinate(event);//current mouse position ko canvas coordinates me set karta hai.
            isDownFlag = true;// ab drawing mode ON. Matlab mouse pressed hai.
            isDotFlag = true;// then dot draw: agar user sirf click kare aur move na kare, tab bhi ek chhota dot dikhe.
            if (isDotFlag) {
                this.drawDot();
                isDotFlag = false;// Drawing start point ready ho jata hai.
            }
        }
        //When mouse button is released (up) or cursor leaves area (out), drawing mode is turned OFF.
        if (requestedEvent === 'up' || requestedEvent === "out") {
            isDownFlag = false;
        }
//Mouse move par sirf tab draw karega jab isDownFlag true ho (matlab button dabaya hua hai). Ye nayi coordinates leta hai aur pichle point se current point tak line draw karta hai.
        if (requestedEvent === 'move') {
            if (isDownFlag) {
                this.setupCoordinate(event);
                this.redraw();
            }
        }
    }
    setupCoordinate(eventParam){
        const clientRect = canvasElement.getBoundingClientRect();
        prevX = currX;
        prevY = currY;
        currX = eventParam.clientX -  clientRect.left;
        currY = eventParam.clientY - clientRect.top;
    }

    redraw() {
        ctx.beginPath();
        ctx.moveTo(prevX, prevY);
        ctx.lineTo(currX, currY);
        ctx.strokeStyle = x; //sets the color, gradient and pattern of stroke
        ctx.lineWidth = y;
        ctx.closePath(); //create a path from current point to starting point
        ctx.stroke(); //draws the path
    }
    //this draws the dot
    drawDot(){
        ctx.beginPath();
        ctx.fillStyle = x; //blue color
        ctx.fillRect(currX, currY, y, y); //fill rectrangle with coordinates
        ctx.closePath();
    }

}