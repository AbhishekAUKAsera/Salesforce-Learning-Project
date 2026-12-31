/**
 * An apex page controller that takes the user to the right start page based on credentials or lack thereof
 */
public with sharing class CommunitiesLandingController {
    
    // Code we will invoke on page load.
    public PageReference forwardToStartPage() {
        return Network.communitiesLanding();
    }
    
    public CommunitiesLandingController() {}

    /*
    This is a Salesforce Communities (Experience Cloud) landing page controller. Its sole purpose is to redirect users to the appropriate start page based on their authentication status:

The forwardToStartPage() method calls Salesforce's built-in Network.communitiesLanding() system method.
That built-in method automatically determines where to send the user:
If the user is already logged in, they are taken to their community/home page.
If the user is not logged in, they are redirected to the community login page.
The controller has a no-argument constructor and a single public action method that returns a PageReference.
    */
}