%dw 2.0
output text/csv
---
{
    patientId: payload.prescription.patientId,
    doctorId: payload.prescription.doctorId,
    appointmentId: payload.prescription.appointmentId,
    message: payload.errorDetails.message,
    timestamp: payload.timestamp
}