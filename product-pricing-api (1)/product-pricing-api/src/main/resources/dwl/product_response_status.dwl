%dw 2.0
output application/json
var records = payload.items map (item) -> {
    status: item.payload.success,
    id: item.payload.id default item.id,
    message: if (item.payload.success)  "Processed successfully" else item.payload.errors[0].message
}
---
{
  successRecords: records filter (item) -> item.status == true,
  failedRecords: records filter (item) -> item.status == false
}
