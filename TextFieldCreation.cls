public class TextFieldCreation {
    
    public static void generateMetadata(String fieldLabel) {
    
        String fieldApiName = fieldLabel.replaceAll('\\s+', '_') + '__c';
        System.debug('fieldApiName is'+ fieldApiName);
        
        String metadata = '{"Metadata" : {"type" : "Text","description" : "'+''+'", "inlineHelpText" : "","precision" : null,"label" : "'+fieldLabel+'","length" : 255,"required" : false}, "FullName" : "Account.' + fieldApiName + '"}';
                
        System.enqueueJob(new FieldCreationQueueable(metadata, fieldApiName));
    }
      
}