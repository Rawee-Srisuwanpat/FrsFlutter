

class Addcontactnotereqmodel {
    String? contract_no;
    String? request_no;
    String? telephone_no; // contact number
    String? note;//  remask 
    String? action_code             ; 
    String? related_dept_code       ; 
    String? result_code             ; 
    String? contact_date            ; 
    String? remind_date             ;//  PTP date
    String? PTP_Amount              ;
    String? next_action_code        ; 
    String? next_result_code        ; 
    String? collector_code          ;// คนที่ login
    String? collector_team_code     ; 
    String? request_doc_flag        ; 
    String? request_doc_other       ; 
    String? note_dept_code          ; 
    String? create_by               ;// คนที่ login
    String? create_date             ; 
    String? update_by               ; 
    String? update_date             ; 
    String? payment_no              ; 
    String? tel_sms                 ; 
    BigInt? REF_ID                  ;  
    String? action_group_code       ; 
    String? result_group_code;
    String? contact_type_name       ;
    String? emp_Code                ;
    String?  cus_full_name          ;
    String?  action_code_desc       ;
    String?  result_code_desc       ;
    String?  collector_name         ;
    String?  related_dept_name      ;
    String?  legal_act              ;
    String?  actual_cc              ;
    String?  membership_status      ;
    String?  member_code            ;
    String?  membership_date_from   ;
    String?  membership_date_to     ;
    String?  membership_date_cancel;


    Addcontactnotereqmodel({
      this.contract_no            
,this.request_no             
,this.telephone_no           
,this.note                   
,this.action_code            
,this.related_dept_code      
,this.result_code            
,this.contact_date           
,this.remind_date            
,this.PTP_Amount             
,this.next_action_code       
,this.next_result_code       
,this.collector_code         
,this.collector_team_code    
,this.request_doc_flag       
,this.request_doc_other      
,this.note_dept_code         
,this.create_by              
,this.create_date            
,this.update_by              
,this.update_date            
,this.payment_no             
,this.tel_sms                
,this.REF_ID                 
,this.action_group_code      
,this.result_group_code      
,this.contact_type_name      
,this.emp_Code               
,this.cus_full_name         
,this.action_code_desc      
,this.result_code_desc      
,this.collector_name        
,this.related_dept_name     
,this.legal_act             
,this.actual_cc             
,this.membership_status     
,this.member_code           
,this.membership_date_from  
,this.membership_date_to    
,this.membership_date_cancel

});


}