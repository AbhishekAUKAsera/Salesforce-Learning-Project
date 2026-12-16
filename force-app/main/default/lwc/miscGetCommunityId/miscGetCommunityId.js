import { LightningElement, wire} from 'lwc';
import networkId from '@salesforce/community/Id';
import getFeedElementPageForCommunity from '@salesforce/apex/CommunityFeedController.getFeedElementPageForCommunity';

export default class MiscGetCommunityId extends LightningElement {
    @wire(getFeedElementPageForCommunity, { networkId: networkId })
    feedElementPage;
}