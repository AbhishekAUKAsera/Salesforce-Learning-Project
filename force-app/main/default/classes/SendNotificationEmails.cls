public class SendNotificationEmails implements Queueable {
  private List<Contact> contacts;

  public SendNotificationEmails(List<Contact> contacts) {
    this.contacts = contacts;
  }

  public void execute(QueueableContext context) {
    List<Messaging.SingleEmailMessage> emails = new List<Messaging.SingleEmailMessage>();

    for (Contact con : Contacts) {
      if(con.Email == 'abhishek6966@gmail.com'){
        Messaging.SingleEmailMessage email = new Messaging.SingleEmailMessage();
        email.setToaddresses(new List<string>{ con.Email });
        email.setSubject('High Priority Account');
        email.setPlainTextBody(
        'Congratulations..! Your Account is Promotes to High PRiority.'
      );
      emails.add(email);
      }
    }
    Messaging.sendEmail(emails);
  }
}