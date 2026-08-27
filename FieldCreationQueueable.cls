public class FieldCreationQueueable implements Queueable, Database.AllowsCallouts {
    
    String metadata;
    String fieldApiName;
    
    public FieldCreationQueueable(String metadata, String fieldApiName) {
        this.metadata = metadata;
        this.fieldApiName = fieldApiName;
    }
    
    public void execute(QueueableContext qc) {
        // Tooling API
        HttpRequest request = new HttpRequest();
        request.setHeader('Authorization', 'Bearer ' + UserInfo.getSessionID());
        request.setHeader('Content-Type', 'application/json');
        request.setEndpoint(Url.getOrgDomainUrl().toExternalForm()+'/services/data/v62.0/tooling/sobjects/CustomField');
        request.setMethod('POST');
        
        request.setBody(metadata);
        
        Http http = new Http();
        HTTPResponse res = http.send(request);
        System.debug('response is' + res.getBody());
        System.enqueueJob(new SetFLSQueueable(fieldApiName));
    }

}