trigger SupportTicketTrigger on Support_Ticket__c (before insert) {

    TicketService.setDefaultStatus(Trigger.new);

}