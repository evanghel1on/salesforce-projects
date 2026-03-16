public with sharing class TicketController {
    /*
    public TicketController() {

    }
    */

    /*
     * Crear ticket
     * Método expuesto a Lightning Web Components
     * @AuraEnabled permite que el método sea llamado desde LWC
     */
    @AuraEnabled
    public static Support_Ticket__c createTicket(
        String title,
        //String description,
        String priority,
        String email
    ) {

        return TicketService.createTicket(
            title,
            //description,
            priority,
            email
        );

    }

    /*
     * Obtener tickets
     */
    @AuraEnabled(cacheable=true)
    public static List<Support_Ticket__c> getTickets() {

        return TicketService.getTickets();

    }

}

/*
public with sharing class TicketController {

    @AuraEnabled
    public static void createTicket(
        String title,
        String description,
        String priority,
        String email
    ) {

        Support_Ticket__c ticket = new Support_Ticket__c();

        ticket.Title__c = title;
        ticket.Description__c = description;
        ticket.Priority__c = priority;
        ticket.Customer_Email__c = email;

        insert ticket;

    }

}
*/