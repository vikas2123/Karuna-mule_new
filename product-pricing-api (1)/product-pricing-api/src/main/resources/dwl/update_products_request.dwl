%dw 2.0
output application/java
---
payload map (productReq) -> {
    "Id": (vars.queryResponse filter (id) -> id.productId__c == productReq.productId)[0].Id,
    "Name": productReq.productName,
    "Description": productReq.description,
    //"ProductCode": productReq.productCode,
    //"CurrencyCode__c": productReq.currencyCode,
    "ProductPrice__c": productReq.productPrice
}