# API Documentation

## Authentication

All API endpoints require authentication via Supabase Auth.

### Headers

```
Authorization: Bearer <access_token>
Content-Type: application/json
```

### Get Access Token

After successful login, Supabase returns an access token that should be included in all API requests.

---

## Patients API

### List Patients

```http
GET /api/patients
```

**Query Parameters:**
- `page` (number, optional) - Page number for pagination
- `limit` (number, optional) - Number of results per page
- `search` (string, optional) - Search by name, phone, or email

**Response:**
```json
{
  "data": [
    {
      "id": "uuid",
      "patient_number": "P20240101001",
      "first_name": "John",
      "last_name": "Doe",
      "date_of_birth": "1990-01-01",
      "gender": "male",
      "phone": "+1234567890",
      "email": "john@example.com"
    }
  ],
  "count": 100,
  "page": 1,
  "total_pages": 10
}
```

### Get Patient

```http
GET /api/patients/:id
```

**Response:**
```json
{
  "id": "uuid",
  "patient_number": "P20240101001",
  "first_name": "John",
  "last_name": "Doe",
  "date_of_birth": "1990-01-01",
  "gender": "male",
  "blood_group": "A+",
  "phone": "+1234567890",
  "email": "john@example.com",
  "address": "123 Main St",
  "allergies": ["Penicillin"],
  "chronic_conditions": ["Hypertension"]
}
```

### Create Patient

```http
POST /api/patients
```

**Request Body:**
```json
{
  "first_name": "John",
  "last_name": "Doe",
  "date_of_birth": "1990-01-01",
  "gender": "male",
  "phone": "+1234567890",
  "email": "john@example.com",
  "blood_group": "A+"
}
```

---

## Appointments API

### List Appointments

```http
GET /api/appointments
```

**Query Parameters:**
- `date` (string, optional) - Filter by date (YYYY-MM-DD)
- `doctor_id` (uuid, optional) - Filter by doctor
- `patient_id` (uuid, optional) - Filter by patient
- `status` (string, optional) - Filter by status

### Create Appointment

```http
POST /api/appointments
```

**Request Body:**
```json
{
  "patient_id": "uuid",
  "doctor_id": "uuid",
  "appointment_date": "2024-01-15",
  "appointment_time": "10:00",
  "duration_minutes": 30,
  "reason": "Regular checkup"
}
```

---

## Visits API

### Create Visit

```http
POST /api/visits
```

**Request Body:**
```json
{
  "patient_id": "uuid",
  "doctor_id": "uuid",
  "chief_complaint": "Fever and cough",
  "vital_signs": {
    "temperature": 101.5,
    "bp_systolic": 120,
    "bp_diastolic": 80,
    "pulse": 78
  }
}
```

### Update Visit

```http
PATCH /api/visits/:id
```

**Request Body:**
```json
{
  "diagnosis": "Upper respiratory infection",
  "treatment_plan": "Prescribed antibiotics and rest",
  "follow_up_date": "2024-01-22"
}
```

---

## Prescriptions API

### Create Prescription

```http
POST /api/prescriptions
```

**Request Body:**
```json
{
  "visit_id": "uuid",
  "patient_id": "uuid",
  "doctor_id": "uuid",
  "items": [
    {
      "medication_name": "Amoxicillin",
      "dosage": "500mg",
      "frequency": "Three times daily",
      "duration": "7 days",
      "instructions": "Take with food"
    }
  ]
}
```

---

## Billing API

### Create Invoice

```http
POST /api/invoices
```

**Request Body:**
```json
{
  "patient_id": "uuid",
  "visit_id": "uuid",
  "items": [
    {
      "item_type": "consultation",
      "description": "Doctor consultation",
      "quantity": 1,
      "unit_price": 100.00
    }
  ],
  "tax_amount": 10.00
}
```

### Record Payment

```http
POST /api/payments
```

**Request Body:**
```json
{
  "invoice_id": "uuid",
  "amount": 110.00,
  "payment_method": "card",
  "transaction_id": "txn_123456"
}
```

---

## Laboratory API

### Create Lab Order

```http
POST /api/lab-orders
```

**Request Body:**
```json
{
  "patient_id": "uuid",
  "doctor_id": "uuid",
  "visit_id": "uuid",
  "test_ids": ["uuid1", "uuid2"],
  "priority": "normal"
}
```

### Submit Lab Results

```http
POST /api/lab-results
```

**Request Body:**
```json
{
  "lab_order_id": "uuid",
  "test_id": "uuid",
  "result_value": "Normal",
  "is_abnormal": false
}
```

---

## AI Service API

### Triage Symptoms

```http
POST http://ai-service-url/triage
```

**Headers:**
```
X-API-Key: your-api-key
Content-Type: application/json
```

**Request Body:**
```json
{
  "symptoms": ["fever", "cough", "headache"],
  "patient_age": 35,
  "gender": "male",
  "existing_conditions": ["hypertension"]
}
```

**Response:**
```json
{
  "urgency_level": "medium",
  "recommended_action": "Schedule appointment within 24-48 hours",
  "possible_conditions": ["Viral infection", "Flu"],
  "questions_to_ask": [
    "How long have you been experiencing these symptoms?",
    "Have symptoms gotten worse over time?"
  ]
}
```

### Summarize Visit Note

```http
POST http://ai-service-url/summarize-note
```

**Request Body:**
```json
{
  "chief_complaint": "Fever and cough for 3 days",
  "present_illness": "Patient reports high fever up to 102F...",
  "examination_findings": "Temp 101.5F, BP 120/80, clear lungs",
  "diagnosis": "Upper respiratory infection",
  "treatment_plan": "Prescribed antibiotics, rest, fluids"
}
```

### Suggest ICD Codes

```http
POST http://ai-service-url/suggest-icd
```

**Request Body:**
```json
{
  "diagnosis": "Upper respiratory infection",
  "symptoms": ["fever", "cough"],
  "examination_findings": "Clear lungs, mild throat redness"
}
```

**Response:**
```json
{
  "suggested_codes": [
    {
      "code": "J06.9",
      "description": "Acute upper respiratory infection, unspecified"
    },
    {
      "code": "R50.9",
      "description": "Fever, unspecified"
    }
  ],
  "confidence": "high"
}
```

---

## Error Responses

All endpoints may return these error responses:

### 400 Bad Request
```json
{
  "error": "Invalid request",
  "message": "Required field 'first_name' is missing"
}
```

### 401 Unauthorized
```json
{
  "error": "Unauthorized",
  "message": "Invalid or expired access token"
}
```

### 403 Forbidden
```json
{
  "error": "Forbidden",
  "message": "Insufficient permissions to access this resource"
}
```

### 404 Not Found
```json
{
  "error": "Not found",
  "message": "Resource not found"
}
```

### 500 Internal Server Error
```json
{
  "error": "Internal server error",
  "message": "An unexpected error occurred"
}
```

---

## Rate Limiting

API requests are rate limited to:
- 100 requests per minute for authenticated users
- 20 requests per minute for unauthenticated endpoints

Exceeding these limits will result in a `429 Too Many Requests` response.

## Webhooks

The system can send webhooks for important events:

- `appointment.created`
- `appointment.cancelled`
- `visit.completed`
- `invoice.paid`
- `lab_result.completed`

Configure webhooks in your admin dashboard.
