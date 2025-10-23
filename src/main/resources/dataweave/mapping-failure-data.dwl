%dw 2.0
output application/json
var ts = now() as String {format: "yyyyMMdd_HHmmss"}
---
{
    timestamp: ts,
    prescription: vars.originalPayload,
    errorDetails: {
        message: "Prescription creation failed. Please verify patient, doctor, and appointment IDs."
    }
}