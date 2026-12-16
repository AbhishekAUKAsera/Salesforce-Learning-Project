import { LightningElement, track, api } from "lwc";
import rexourceContainer from "@salesforce/resourceUrl/Resources";
import { loadScript, loadStyle } from "lightning/platformResourceLoader";

export default class ResourceDemo extends LightningElement {
  @track error;
  chart;
  steppedChart;
  @api greeting;
  @api heading;
  @api message;
  chartjsInitialized = false;

  /* generate the URL for the JavaScript, CSS and image file */
  charJS = rexourceContainer + "/JS/Chart.js";
  utilJs = rexourceContainer + "/JS/utils.js";
  styleCss = rexourceContainer + "/CSS/style.css";
  einsteinURL = rexourceContainer + "/Images/clipart1926.png";
  astroURL = rexourceContainer + "/Images/clipart1327853.png";
  codeyURL = rexourceContainer + "/Images/Salesforce Trailhead Image.jpg";
  trailheadImage1 = rexourceContainer + "/Images/tarilimage1.png";
  trailheadImage2 = rexourceContainer + "/Images/trailheadimage2.jpg";
  trailheadImage3 = rexourceContainer + "/Images/trailheadimage3.jpg";

    renderedCallback() {
        /*eslint-disable */
        if (this.chartjsInitialized) {
        return;
        }
        this.chartjsInitialized = true;
        Promise.all([
        loadScript(this, this.utilJs),
        loadScript(this, this.chartjs),
        loadStyle(this, this.styleCss)
        ])
        .then(() => {
            this.generateSteppedChart();
        })
        .catch((error) => {
            this.error = error;
            console.log(" Error Occured ", error);
        });
    }
    errorCallback(error, stack) {
        this.error = error;
        console.log(" this.error ", this.error);
    }
}