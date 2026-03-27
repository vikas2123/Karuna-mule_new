%dw 2.0
output application/json
---
payload map (item) -> {
    productId__c: item.productId,
    Name: item.productName,
    ProductCode: item.productCode,
    Description: item.description,
    CurrencyCode__c: item.currencyCode,
    ProductPrice__c: item.productPrice
}