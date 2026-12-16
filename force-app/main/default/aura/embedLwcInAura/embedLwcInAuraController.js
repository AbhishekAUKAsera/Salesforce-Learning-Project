({
  handleAccountSelect: function (component, event) {
    var service = component.find("getAccount");
    console.log('event.getParam("accountId") IN AURA ' + event.getParam("accountId"));
    component.set("v.accountId", event.getParam("accountId"));
    service.reloadRecord();
  }
});