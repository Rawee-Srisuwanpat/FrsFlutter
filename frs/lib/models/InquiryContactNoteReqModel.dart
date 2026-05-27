class InquiryContactNoteReqModel {

    String? contract_no;
    String? request_no;
    String? telephone_no; // contact number
    String? note;//  remask 
    String? action_code             ; 
    String? related_dept_code       ; 
    String? related_dept_name       ;
    String? result_code             ; 
    String? contact_date            ; 
    String? remind_date             ;//  PTP date
    String? remind_date_from        ;
    String? remind_date_to          ;
    String? contact_type_name       ;
    String? PTP_Amount              ;
    String? next_action_code        ; 
    String? next_result_code        ; 
    String? collector_code          ;// คนที่ login
    String? collector_team_code     ; 
    String? request_doc_flag        ; 
    String? request_doc_other       ; 
    String? note_dept_code          ; 
    
    String? create_by               ;// คนที่ login
    //String? create_date             ; 
    String? update_by               ; 
    String? update_date             ; 
    String? payment_no              ; 
    String? tel_sms                 ; 
    String? system_code             ;
   
    
    String? create_date_from       ; 
    String? create_date_to;
    String? contact_date_from                ;
    String?  contact_date_to          ;
    String?  action_group_code       ;
    String?  result_group_code       ;
    String?  user_name         ;
    String?  request_doc_flag_index      ;
 


    InquiryContactNoteReqModel({
      this.contract_no            
,this.request_no             
,this.telephone_no           
,this.note                   
,this.action_code            
,this.related_dept_code  
,this.related_dept_name
,this.result_code            
,this.contact_date           
,this.remind_date            
,this.remind_date_from
,this.remind_date_to
,this.contact_type_name
,this.PTP_Amount
,this.next_action_code       
,this.next_result_code       
,this.collector_code         
,this.collector_team_code    
,this.request_doc_flag       
,this.request_doc_other      
,this.note_dept_code  
    
,this.create_by              
,this.update_by              
,this.update_date            
,this.payment_no             
,this.tel_sms   
,this.system_code                
,this.create_date_from      
,this.create_date_to      
,this.contact_date_from      
,this.contact_date_to               
,this.action_group_code         
,this.result_group_code      
,this.user_name      
,this.request_doc_flag_index        
});

}