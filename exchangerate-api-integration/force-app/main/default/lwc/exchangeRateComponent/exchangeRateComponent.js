import { LightningElement } from 'lwc';
import getExchangeRate from '@salesforce/apex/ExchangeRateService.getExchangeRate';

export default class ExchangeRateComponent extends LightningElement {

    handleClick() {
        getExchangeRate()
            .then(() => {
                alert('Tipo de cambio guardado correctamente');
            })
            .catch(error => {
                console.error('Error:', error);
                alert('Ocurrió un error');
            });
    }
}