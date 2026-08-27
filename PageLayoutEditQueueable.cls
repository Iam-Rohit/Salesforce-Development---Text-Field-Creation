public class PageLayoutEditQueueable implements Queueable {
    
    String layoutName;
    String fieldApiName;
    
    public PageLayoutEditQueueable(String layoutName, String fieldApiName) {
        this.layoutName = layoutName;
        this.fieldApiName = fieldApiName;
    } 
    
    public void execute(QueueableContext qc) {
        // Apex Metadata API
        Metadata.DeployContainer container = new Metadata.DeployContainer();
        
        Metadata.Layout layoutMetadata = new AddFieldToPageLayout().addLayoutItem(layoutName, fieldApiName);
        container.addMetadata(layoutMetadata);
        
        PageLayoutDeployment callback = new PageLayoutDeployment();
        Id asyncResultId = Metadata.Operations.enqueueDeployment(container, callback);
    }

}