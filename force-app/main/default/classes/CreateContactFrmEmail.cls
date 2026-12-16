global class CreateContactFrmEmail implements Messaging.InboundEmailHandler {
  global Messaging.InboundEmailResult handleInboundEmail(
    Messaging.InboundEmail email,
    Messaging.InboundEnvelope envelope
  ) {
    Messaging.InboundEmailResult result = new Messaging.InboundEmailResult();
    String subToCompare = 'Create Contact';
    if (email.subject.equalsIgnoreCase(subToCompare)) {
      Contact c = new Contact();
      c.LastName = email.plainTextBody;
      insert c;

      //Save Attachements, if Any
      for (
        Messaging.InboundEmail.TextAttachment tAttachment : email.textAttachments
      ) {
        Attachment attachment = new Attachment();
        attachment.Name = tAttachment.fileName;
        attachment.Body = Blob.valueOf(tAttachment.Body);
        attachment.ParentId = c.Id;
        insert attachment;
      }
      for (
        Messaging.InboundEmail.BinaryAttachment bAttachment : email.binaryAttachments
      ) {
        Attachment attach = new Attachment();
        attach.Name = bAttachment.fileName;
        attach.Body = bAttachment.Body;
        attach.parentId = c.Id;
        insert attach;
      }
    }
    result.success = true;
    return result;
  }
}