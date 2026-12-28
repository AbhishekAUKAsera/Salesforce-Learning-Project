<!--<aura:application  extends="force:slds" tokens="c:textColorTokens, c:backgroundColorTokens">-->
<!--We can extend Multiple Tokens in Aura Application but can't extend multiple tokens in tokens -->
<!--<aura:application access="GLOBAL" extends="ltng:outApp">-->
<!--ltng:outApp is for Lightning Out — embedding the app in an external page/Visualforce page via $Lightning.use(...). 
It is not meant to be opened directly at /c/LightningApplication.app in a browser/Developer Console preview, and 
it doesn’t pull in SLDS. AutoComplete depends heavily on SLDS classes (slds-combobox_*, slds-input, …) and 
<lightning:icon>, so this combination fails to finish loading.-->
    
<aura:application access="GLOBAL" extends="force:slds">
    <!--If you wanted to use LWC inside Vf page then extend ltng:outApp at the top of the aura:application tag. -->
   <!-- <aura:attribute name="whom" type="String" default='chal jhoota'/>
    <b>HELLO {!v.whom}</b>
    <br/>&nbsp;-->
    <!--<c:myFirstComponent/>--> <!-- c here means default namespace -->
    <!--<c:helloMessage/>-->
    <!--<c:facetHeader/>-->
    <!--<c:helloFacets/>-->
   <!-- <c:HelloAttributes/>-->
    <!--<c:PercentageCalculator/>-->
    <!--<c:AttributeExample/>-->
    <!--<c:CalculatorUtility/> -->
    <!--<c:Aura1/>-->
    <!--<c:DisplayAccountRecords/>-->
    <!--<c:BeerExplorer/>-->
    <!--<c:QuickContact/>-->
    <!--<c:LightningStyleComponentdemo/>-->
    <!--<c:Child/><br/>-->
    <!--<c:Parent/>-->
    <!--<c:QucikActionButton/>-->
    <!--<c:contactList1/>-->
    <!--<c:contacts/>-->
    <!--<c:myComponent/>-->
    <!--<c:helloHTML/>-->
    <!--<c:Event_ExampleTestingComponent/>-->
    <!--<c:eventBubblingParent />-->
    <!--<c:ceHandler/>-->
    <!--<c:contactListAura/>
    <c:paginator onnext="{!c.HandleNext}" onprevious="{!c.HandlePrevious}"/>-->
    <!-- <c:ContactList/>-->
   <!--  <div class="slds-m-around_large">
        <c:dynamicComponent></c:dynamicComponent>
    </div>-->
   <!-- <c:LoadingJSAura/>-->
   <!--<c:helloWorldComponent></c:helloWorldComponent>-->
   <!-- <c:publisherComponent/>-->
   <!-- <c:mySubscriberComponent/>-->
    <!--<c:parentExpr1/>
    <c:parentExpr/>
    <c:toggleCss/>-->
   <!-- <c:FetchCustomLabels/>-->
   <!-- <c:quickAdd/>
    <c:MyNotes/>-->
    <!--<c:AnimalCmp/>-->
    <!--<c:ListComponent/>-->
    <!--<c:mapValueComponent/>-->
    <!--<c:mapIteration></c:mapIteration>-->
    <!--<c:auraHandlerComponent/>-->
   <!-- <c:Lightningoverlay/>-->
    <!-- <c:DropdownSizeChangeComponent/>-->
    <!--<c:dataTableWithDynamicCol/>-->
    <!--<c:userInfo/>-->
    <!--<c:AutoComplete aura:id='account-records' label='Account' objectApiName='Account' idFieldApiName='Id' valueFieldApiName='Name' />-->
    <c:AutoComplete aura:id='opp-record' label='Opportunity' objectApiName='Opportunity' idFieldApiName='Id' valueFieldApiName='Name' extendedWhereClause='AND Amount &gt; 1000'/>
    <!--<c:AutoComplete aura:id='Beer-record' label='Beer' objectApiName='Beer__c' idFieldApiName='	Id__c' valueFieldApiName='Name' maxRecords='10'/>-->
    
    <!--<c:UrlAddressableComponent/>-->
    <!--<c:NavigatorComponent/>-->
    <!--<c:AccountSpy/>-->
    <!--<c:WhatsAppSender/>-->
    <!--<c:SampleCss/>-->
    <!--<c:tokensDemo/>-->
    <!--<c:LWCConsoleWrapper/>-->
    <!--<c:Component1/>
    <c:Component2/>-->
    <!--<c:EventExample/>
    <c:aeEventComp/>-->
    <!--<c:parentAuraComponent/>-->
    <!--<c:Overlay/>-->
    <!--<c:createComponent/>-->
    <!--In this before traversing we need to add the tag {!v.body} in root component and includeFacets="true" in aura:handler-->
   <!-- <c:rootComponent>-->           <!--PARENT COMPONENT -->
     <!--<c:handleComponent>  -->          <!--CONTAINER COMPONENT -->
      <!--  <c:SourceComponent/> -->        <!--SOURCE COMPONENT -->
   <!-- </c:handleComponent> -->
    <!--</c:rootComponent> -->
   <!--<c:rootComponent/>-->
   <!-- <c:ApplicationEventHandle/>
    <c:ApplicationEventSource/> -->
   <!-- <c:mapdemolwc></c:mapdemolwc>-->
   <!-- <c:getterUseCase></c:getterUseCase>-->
    <!--<c:UploadFileCmp/>-->
    <!-- <c:Component1/>
    <c:Component2/>
    <c:backgroundUtilityItemComponent/>-->
    <!--<c:greetings/>
    <c:openGreetings/>
    <c:customComponent/>
    <c:fetchAccountComponent/>
    <c:Lightningoverlay/>
    <c:lightningConsoleJavascriptAura/>
    <c:vlog_DragandDropJavascript/>
    <c:WhatsAppSender/>
    <c:parentAuraComp/>
    <c:ldsDemo/>
    <c:lifeCycleHook></c:lifeCycleHook>
    <aura:dependency resource="c:AuraCmp"/>
    <aura:dependency resource="c:lwcCmp"/>-->
    <!--<c:myAuraComponent/>-->
</aura:application>