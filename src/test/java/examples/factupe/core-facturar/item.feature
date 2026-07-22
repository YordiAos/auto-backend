@core-facturar @regresion
Feature: Registrar productos tipo UNIDAD y KILO (Por Paquete) en Facturador PRO via API

  Background:
    * url 'https://demo1.factupe.online/api'
    * header Authorization = 'Bearer SsblfaWUr6ttkqzDunH0SuwzOPQGdsgjan47U29OtIZUGVZvSJ'
    * header Content-Type = 'application/json'
    * header Accept = 'application/json'
    * def randomCode = function(){ return Math.floor(Math.random() * 899999 + 100000) }

  @unidad
  Scenario: Crear exitosamente un producto de tipo UNIDAD
    * def code = 'PROD-UNI-' + randomCode()
    Given path '/item'
    And request
    """
    {
      "id": null,
      "item_type_id": "01",
      "internal_id": "#(code)",
      "item_code": null,
      "item_code_gs1": null,
      "description": "Producto Ejemplo Unidad",
      "name": "Producto Ejemplo Unidad",
      "second_name": null,
      "unit_type_id": "NIU",
      "currency_type_id": "PEN",
      "sale_unit_price": "500",
      "purchase_unit_price": 0,
      "has_isc": false,
      "system_isc_type_id": null,
      "percentage_isc": 0,
      "suggested_price": 0,
      "sale_affectation_igv_type_id": "10",
      "purchase_affectation_igv_type_id": "10",
      "calculate_quantity": false,
      "stock": 100,
      "stock_min": 5,
      "has_igv": true,
      "has_perception": false,
      "item_unit_types": [],
      "percentage_of_profit": 0,
      "percentage_perception": 0,
      "image": null,
      "image_url": null,
      "temp_path": null,
      "is_set": false,
      "account_id": null,
      "category_id": null,
      "brand_id": null,
      "date_of_due": null,
      "lot_code": null,
      "lots_enabled": false,
      "lots": []
    }
    """
    When method POST
    Then status 200
    * print 'RESPONSE PRODUCTO UNIDAD:', response
    And match response.success == true
    And match response.msg == 'Producto registrado con éxito'

  Scenario: Crear exitosamente un producto de tipo KILO y presentación POR PAQUETE (POR MAYOR)
    * def code = 'PROD-KGM-' + randomCode()
    Given path '/item'
    And request
    """
    {
      "id": null,
      "item_type_id": "01",
      "internal_id": "#(code)",
      "item_code": null,
      "item_code_gs1": null,
      "description": "Producto Ejemplo Kilo con Paquete Por Mayor",
      "name": "Producto Ejemplo Kilo con Paquete Por Mayor",
      "second_name": null,
      "unit_type_id": "KGM",
      "currency_type_id": "PEN",
      "sale_unit_price": "15.00",
      "purchase_unit_price": 10,
      "has_isc": false,
      "system_isc_type_id": null,
      "percentage_isc": 0,
      "suggested_price": 0,
      "sale_affectation_igv_type_id": "10",
      "purchase_affectation_igv_type_id": "10",
      "calculate_quantity": false,
      "stock": 500,
      "stock_min": 10,
      "has_igv": true,
      "has_perception": false,
      "item_unit_types": [
        {
          "description": "Paquete x 25 Kilos (Por Mayor)",
          "unit_type_id": "PK",
          "quantity_unit": 25,
          "price1": "350.00",
          "price2": "340.00",
          "price3": "330.00",
          "price_default": 1
        }
      ],
      "percentage_of_profit": 0,
      "percentage_perception": 0,
      "image": null,
      "image_url": null,
      "temp_path": null,
      "is_set": false,
      "account_id": null,
      "category_id": null,
      "brand_id": null,
      "date_of_due": null,
      "lot_code": null,
      "lots_enabled": false,
      "lots": []
    }
    """
    When method POST
    Then status 200
    * print 'RESPONSE PRODUCTO KILO:', response
    And match response.success == true
    And match response.msg == 'Producto registrado con éxito'
