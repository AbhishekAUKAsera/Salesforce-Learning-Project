public class QueueableTaskCreator implements Queueable {
	
    private String recId;
    public QueueableTaskCreator(String recId){
        this.recId = recId;
    }
    public void execute(QueueableContext qc){
        Task tsk = new Task();
        tsk.WhatId = recId;
        tsk.Subject = 'Creating Task using Queueable Context';
        insert tsk;
    }
}