public class SetFLSQueueable implements Queueable {
    
    String fieldApiName;
    
    public SetFLSQueueable(String fieldApiName) {
        this.fieldApiName = fieldApiName;
    }
    
    public void execute(QueueableContext qc) {
        FieldPermissions fp = new FieldPermissions();
        fp.Field = 'Account.' + fieldApiName;        
        fp.ParentId = '0PSdL00000bsO3JWAU';
        fp.PermissionsEdit = true;
        fp.PermissionsRead = true;
        fp.SobjectType = 'Account';  
        upsert fp;          
        
        System.enqueueJob(new PageLayoutEditQueueable('Account-Account Layout', fieldApiName));
    }

}