global class QueueableApex_demo implements System.Queueable {
    
    Global Account acc;
    
    Global QueueableApex_demo(Account acc){
        this.acc = acc;
    }
    global void execute(QueueableContext qc){
        debugMethod();
        this.acc.Name = this.acc.Name + 'Queueable Account';
        update this.acc;
        
        Contact con = [select id, Name from Contact Limit 1];
        VerifyPhoneNumbers.sobjectAsParam(JSON.serialize(con));
    }
    global void debugMEthod(){
        this.acc.Name = 'Update From';
        this.acc.Industry = 'Education';
        this.acc.Phone = '9748393903';
        this.acc.Rating = 'hot';
        
        update this.acc;
    }

}