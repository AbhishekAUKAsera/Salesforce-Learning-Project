import { LightningElement , api } from "lwc";
export default class LwcBuilderDemo1 extends LightningElement {
	@api
	recordId;
	@api
	componentTitle;
	@api
	objectApiName;
}