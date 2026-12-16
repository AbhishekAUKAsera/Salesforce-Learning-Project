public class MetadataInsertUpdate implements Metadata.DeployCallback
{
    Public void handleResult(Metadata.DeployResult result, Metadata.DeployCallbackContext context)
    {
        if(result.status == Metadata.DeployStatus.Succeeded)
        {
            System.debug(' SUCCESS..: ' + result);
        }
        else 
        {
            System.debug('FAIL..: ' + result);       
        }
    }
    Public static void handleInsertAndUpdate(String fullName, String label, Map<String, Object> fieldWithValuesMap)
    {
       Metadata.CustomMetadata customMetadata = new Metadata.CustomMetadata();
       customMetadata.fullName = fullName;
       customMetadata.label = label;
        for(String key : fieldWithValuesMap.keyset())
        {
            Metadata.CustomMetadataValue customfield = new Metadata.CustomMetadataValue();
            customField.field = key;
            customField.value = fieldWithValuesMap.get(key);
            customMetadata.values.add(customField);
        }
        Metadata.DeployContainer mdContainer = new Metadata.DeployContainer();
        mdContainer.addMetadata(customMetadata);
        metadataInsertUpdate callback = new metadataInsertUpdate();
        Id jobId = Metadata.Operations.enqueueDeployment(mdContainer, callback);
    }   
}