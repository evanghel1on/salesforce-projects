public with sharing class ExchangeRateService {

    @AuraEnabled
    public static void getExchangeRate() {
        
        // 1. Crear cliente HTTP
        Http http = new Http();
        
        // 2. Crear request
        HttpRequest request = new HttpRequest();
        
        request.setEndpoint('https://api.exchangerate-api.com/v4/latest/USD');
        request.setMethod('GET');

        try {
            // 3. Enviar request
            HttpResponse response = http.send(request);

            // 4. Validar respuesta
            if (response.getStatusCode() == 200) {

                // 5. Convertir JSON a mapa
                Map<String, Object> data = 
                    (Map<String, Object>) JSON.deserializeUntyped(response.getBody());

                // 6. Obtener rates
                Map<String, Object> rates = 
                    (Map<String, Object>) data.get('rates');

                // 7. Obtener PEN
                Decimal penRate = (Decimal) rates.get('PEN');

                // 8. Crear registro
                Exchange_Rate__c record = new Exchange_Rate__c();
                record.Currency__c = 'PEN';
                record.Rate__c = penRate;
                record.Date__c = Date.today();

                // 9. Guardar en DB
                insert as user record;

            } else {
                System.debug('Error en API: ' + response.getStatus());
            }

        } catch (Exception e) {
            System.debug('Error: ' + e.getMessage());
        }
    }
}