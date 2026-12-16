import { LightningElement, api } from 'lwc';

export default class Paginator extends LightningElement {
    /** The current page number. */
    @api pageNumber;

    /** The number of items on a page. */
    @api pageSize;

    /** The total number of items in the list. */
    @api totalItemCount;

    handlePrevious() {
        const testMessage = 'this is test Value MEssage From LWC Test handle Previous';
       const prevEvent = new CustomEvent('previous', {detail : testMessage});
       this.dispatchEvent(prevEvent);
    }

    handleNext() {
       const testMessage = 'this is test Value MEssage From LWC Test handle Next';
       const nextEvent = new CustomEvent('next', {detail : testMessage});
       this.dispatchEvent(nextEvent);
    }

    get currentPageNumber() {
        return this.totalItemCount === 0 ? 0 : this.pageNumber;
    }

    get isFirstPage() {
        return this.pageNumber === 1;
    }

    get isLastPage() {
        return this.pageNumber >= this.totalPages;
    }

    get totalPages() {
        return Math.ceil(this.totalItemCount / this.pageSize);
    }
}