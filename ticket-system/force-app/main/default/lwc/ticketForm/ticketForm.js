import { LightningElement } from 'lwc'; 
// Importa la clase base de Lightning Web Components

/*
 * Importa el método Apex que creamos antes.
 * Salesforce genera un endpoint automáticamente.
 */
import createTicket from '@salesforce/apex/TicketController.createTicket';
import { ShowToastEvent } from 'lightning/platformShowToastEvent';
import getTickets from '@salesforce/apex/TicketController.getTickets';

export default class TicketForm extends LightningElement {

    // Variables que almacenan los valores ingresados por el usuario del formulario
    title = '';
    //description = '';
    priority = '';
    customerEmail = '';

    tickets = [];

    // Opciones que aparecerán en el dropdown de prioridad
    priorityOptions = [
        { label: 'Low', value: 'Low' },
        { label: 'Medium', value: 'Medium' },
        { label: 'High', value: 'High' }
    ];

    columns = [
        { label: 'Title', fieldName: 'Title__c' },
        { label: 'Priority', fieldName: 'Priority__c' },
        { label: 'Status', fieldName: 'Status__c' }
    ];

    // Evento que se dispara cuando cambia el campo Title
    handleTitleChange(event) {
        this.title = event.target.value;
    }

    // Evento que captura cambios en la descripción
    /*handleDescriptionChange(event) {
        this.description = event.target.value;
    }*/

    // Evento que captura cambios en prioridad
    handlePriorityChange(event) {
        this.priority = event.target.value;
    }

    // Evento que captura el email del cliente
    handleEmailChange(event) {
        this.customerEmail = event.target.value;
    }

    // Método que se ejecuta al presionar el botón
    createTicket() {

        // Por ahora solo mostramos datos en consola
        // En el siguiente paso lo conectaremos con Apex
        console.log("Ticket data:", {
            title: this.title,
            //description: this.description,
            priority: this.priority,
            email: this.customerEmail
        });

        /*
        * Aquí llamamos al método Apex
        */
        createTicket({
            title: this.title,
            //description: this.description,
            priority: this.priority,
            email: this.customerEmail
        })

        /*
         * .then() se ejecuta si el ticket se crea correctamente
         */
        .then(() => {

            //alert("Ticket creado correctamente");
            this.dispatchEvent(
                new ShowToastEvent({
                    title: 'Success',
                    message: 'Ticket created successfully',
                    variant: 'success'
                })
            );

            // Limpiar formulario
            this.title = '';
            //this.description = '';
            this.priority = '';
            this.customerEmail = '';

            this.loadTickets();

        })

        /*
         * .catch() captura errores
         */
        .catch(error => {

            console.error("Error creating ticket:", error);

            alert("Error al crear el ticket");

        });

    }

    /*
     * Cargar tickets desde Apex
     */
    loadTickets(){

        getTickets()
        .then(result => {

            this.tickets = result;

        });

    }

    /*
     * Ejecutar cuando se carga el componente
     */
    connectedCallback(){

        this.loadTickets();

    }
}