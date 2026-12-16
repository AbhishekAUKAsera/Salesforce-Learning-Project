import { ShowToastEvent } from "lightning/platformShowToastEvent";

/* Step1 => Create an ES6 Module */
const showToast = (variant = "info", mode = "dismissable", title, message) => {
  const event = new ShowToastEvent({
    title: title,
    message: message,
    mode: mode,
    variant: variant
  });
  return event;
};

const showAlert = () => {
    /* eslint-disable */
  window.alert("I am inside an other module");
};
export { showToast, showAlert};