# Hospital / Clinic Management System (HMS)

## Overview

Secure, production-ready Hospital Management System built with Next.js, TypeScript, Express.js (Vercel-compatible), Supabase, Shadcn UI, and AI features for triage and clinical note summarization.

## Stack

* Next.js (App Router) + TypeScript
* Shadcn UI + Tailwind CSS
* Express.js (Vercel serverless-friendly)
* Supabase (Postgres, Auth, Storage, RLS)
* Supabase OAuth (Google, GitHub)
* Python FastAPI microservice for AI triage, summarization, and NLP

## Theme & UI

* Professional medical theme with muted blues/greens
* Accessible typography and clear form controls
* Printable visit summaries and prescriptions

## Core Features

* Patient registration & secure medical history
* Appointment scheduling & calendar integration
* Doctor dashboard & patient queue
* Prescriptions generation & print-ready slips
* Billing & invoices
* Laboratory test requests and results
* Telemedicine (text chat initially)
* AI: symptom triage, visit note summarization, suggested ICD codes

## Pages / Routes

* `/` — Dashboard
* `/patients` — Patient list & profile
* `/appointments` — Booking and calendar
* `/doctor/[id]` — Doctor dashboard
* `/billing` — Billing & invoices
* `/labs` — Lab requests & results
* `/telemed` — Chat and video (future)

## Database Schema (Supabase)

* `patients`
* `visits`
* `appointments`
* `doctors`
* `prescriptions`
* `lab_results`
* `invoices`
* `notes`
* `roles`

## Backend Structure (Vercel Compatible)

```
/api
  index.ts
  patients.ts
  appointments.ts
  doctors.ts
  billing.ts
  ai.ts
```

### Express Example

```
import express from 'express'
import serverless from 'serverless-http'

const app = express()
app.use(express.json())

app.post('/patients', async (req, res) => {})

export const handler = serverless(app)
```

## AI Integration

### Python FastAPI

* `/triage` → symptom triage and suggested urgency
* `/summarize-note` → convert long visit notes into concise summary
* `/suggest-icd` → suggested ICD codes from notes

### AI Features

* Triage assistant (initial symptom intake)
* Summarize visit notes into SOAP format
* Auto-fill prescription templates

## Deployment

* Next.js + serverless routes → Vercel
* Python AI service → Render/Railway
* Supabase → managed DB

## Environment Variables

* SUPABASE_URL
* SUPABASE_SERVICE_ROLE
* SUPABASE_ANON_KEY
* AI_API_URL
* AI_API_KEY

## Claude Tasks

* Generate patient record components
* Build appointment calendar & availability logic
* Create sample anonymized medical records for seeding
* Generate AI prompt templates for triage and summarization

## Production Checklist

* Strong RLS and encryption for PHI
* Audit logging for access to medical records
* Consent and privacy policy
* Backup & DR plan

---

HMS file ready. Agla LMS (Learning Management System) banaun?
