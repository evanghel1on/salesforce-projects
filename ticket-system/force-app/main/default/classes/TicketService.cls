public with sharing class TicketService {
    /*
    public TicketService() {

    }
    */

    /*
     * Asignar estado por defecto
     */
    public static void setDefaultStatus(List<Support_Ticket__c> tickets) {

        for (Support_Ticket__c ticket : tickets) {

            if (ticket.Status__c == null) {
                ticket.Status__c = 'New';
            }

        }

    }

    /*
     * Crea un nuevo ticket
     */
    public static Support_Ticket__c createTicket(
        String title,
        //String description,
        String priority,
        String email
    ) {

        /*
         * Creamos una nueva instancia del objeto custom
         * Support_Ticket__c corresponde al objeto que creaste antes
         */
        Support_Ticket__c ticket = new Support_Ticket__c();

        // Asignamos valores recibidos desde el formulario
        ticket.Title__c = title;
        //ticket.Description__c = description;
        ticket.Priority__c = priority;
        ticket.Customer_Email__c = email;
        //ticket.Status__c = 'New';

        // Insertamos el registro en la base de datos Salesforce
        insert ticket;

        return ticket;
    }

    /*
     * Obtener lista de tickets
     */
    public static List<Support_Ticket__c> getTickets() {

        return [
            SELECT Id, Title__c, Priority__c, Status__c
            FROM Support_Ticket__c
            ORDER BY CreatedDate DESC
        ];

    }

}