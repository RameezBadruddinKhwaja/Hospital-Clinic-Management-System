export type UserRole = 'admin' | 'doctor' | 'nurse' | 'receptionist' | 'lab_technician' | 'pharmacist' | 'patient'
export type AppointmentStatus = 'scheduled' | 'confirmed' | 'in_progress' | 'completed' | 'cancelled' | 'no_show'
export type VisitStatus = 'waiting' | 'in_progress' | 'completed' | 'cancelled'
export type PaymentStatus = 'pending' | 'paid' | 'partially_paid' | 'cancelled' | 'refunded'
export type PaymentMethod = 'cash' | 'card' | 'insurance' | 'online' | 'bank_transfer'
export type LabStatus = 'pending' | 'in_progress' | 'completed' | 'cancelled'
export type PrescriptionStatus = 'active' | 'completed' | 'cancelled'
export type Gender = 'male' | 'female' | 'other'
export type BloodGroup = 'A+' | 'A-' | 'B+' | 'B-' | 'AB+' | 'AB-' | 'O+' | 'O-'

export interface Profile {
  id: string
  email: string
  role: UserRole
  first_name: string
  last_name: string
  phone?: string
  avatar_url?: string
  is_active: boolean
  created_at: string
  updated_at: string
}

export interface Patient {
  id: string
  user_id?: string
  patient_number: string
  first_name: string
  last_name: string
  date_of_birth: string
  gender: Gender
  blood_group?: BloodGroup
  phone: string
  email?: string
  address?: string
  city?: string
  state?: string
  postal_code?: string
  country: string
  emergency_contact_name?: string
  emergency_contact_phone?: string
  emergency_contact_relation?: string
  insurance_provider?: string
  insurance_number?: string
  allergies?: string[]
  chronic_conditions?: string[]
  current_medications?: string[]
  notes?: string
  is_active: boolean
  created_at: string
  updated_at: string
}

export interface Doctor {
  id: string
  user_id?: string
  doctor_number: string
  first_name: string
  last_name: string
  specialization: string
  qualifications?: string[]
  license_number: string
  phone: string
  email: string
  consultation_fee?: number
  experience_years?: number
  available_days?: string[]
  available_hours?: Record<string, { start: string; end: string }>
  is_active: boolean
  created_at: string
  updated_at: string
}

export interface Appointment {
  id: string
  appointment_number: string
  patient_id: string
  doctor_id: string
  appointment_date: string
  appointment_time: string
  duration_minutes: number
  status: AppointmentStatus
  reason: string
  notes?: string
  symptoms?: string[]
  created_by?: string
  cancelled_at?: string
  cancelled_by?: string
  cancellation_reason?: string
  created_at: string
  updated_at: string
}

export interface VitalSigns {
  temperature?: number
  bp_systolic?: number
  bp_diastolic?: number
  pulse?: number
  respiratory_rate?: number
  weight?: number
  height?: number
  oxygen_saturation?: number
}

export interface Visit {
  id: string
  visit_number: string
  patient_id: string
  doctor_id: string
  appointment_id?: string
  visit_date: string
  status: VisitStatus
  chief_complaint: string
  present_illness?: string
  vital_signs?: VitalSigns
  examination_findings?: string
  diagnosis?: string
  icd_codes?: string[]
  treatment_plan?: string
  follow_up_date?: string
  follow_up_notes?: string
  ai_summary?: string
  ai_suggested_icd?: string[]
  completed_at?: string
  created_at: string
  updated_at: string
}

export interface Prescription {
  id: string
  prescription_number: string
  visit_id: string
  patient_id: string
  doctor_id: string
  status: PrescriptionStatus
  issue_date: string
  expiry_date?: string
  notes?: string
  created_at: string
  updated_at: string
}

export interface PrescriptionItem {
  id: string
  prescription_id: string
  medication_name: string
  dosage: string
  frequency: string
  duration?: string
  quantity?: number
  instructions?: string
  created_at: string
}

export interface LabTest {
  id: string
  test_code: string
  test_name: string
  category?: string
  description?: string
  normal_range?: string
  price?: number
  is_active: boolean
  created_at: string
  updated_at: string
}

export interface LabOrder {
  id: string
  order_number: string
  visit_id?: string
  patient_id: string
  doctor_id: string
  order_date: string
  status: LabStatus
  priority: 'normal' | 'urgent' | 'stat'
  notes?: string
  completed_at?: string
  created_at: string
  updated_at: string
}

export interface LabOrderItem {
  id: string
  lab_order_id: string
  test_id: string
  created_at: string
}

export interface LabResult {
  id: string
  lab_order_id: string
  test_id: string
  result_value: string
  unit?: string
  reference_range?: string
  is_abnormal: boolean
  notes?: string
  performed_by?: string
  performed_at: string
  verified_by?: string
  verified_at?: string
  created_at: string
  updated_at: string
}

export interface Invoice {
  id: string
  invoice_number: string
  patient_id: string
  visit_id?: string
  invoice_date: string
  due_date?: string
  subtotal: number
  tax_amount: number
  discount_amount: number
  total_amount: number
  paid_amount: number
  balance: number
  payment_status: PaymentStatus
  notes?: string
  created_by?: string
  created_at: string
  updated_at: string
}

export interface InvoiceItem {
  id: string
  invoice_id: string
  item_type: 'consultation' | 'test' | 'procedure' | 'medication' | 'other'
  description: string
  quantity: number
  unit_price: number
  total_price: number
  created_at: string
}

export interface Payment {
  id: string
  payment_number: string
  invoice_id: string
  payment_date: string
  amount: number
  payment_method: PaymentMethod
  transaction_id?: string
  notes?: string
  received_by?: string
  created_at: string
}

export interface TelemedSession {
  id: string
  session_number: string
  patient_id: string
  doctor_id: string
  appointment_id?: string
  start_time: string
  end_time?: string
  duration_minutes?: number
  session_type: 'chat' | 'video' | 'phone'
  status: 'active' | 'completed' | 'cancelled'
  created_at: string
  updated_at: string
}

export interface TelemedMessage {
  id: string
  session_id: string
  sender_id: string
  message: string
  attachment_url?: string
  is_read: boolean
  sent_at: string
}

export interface AuditLog {
  id: string
  user_id?: string
  action: string
  resource_type: string
  resource_id?: string
  ip_address?: string
  user_agent?: string
  metadata?: Record<string, any>
  created_at: string
}

// Joined types for common queries
export interface AppointmentWithDetails extends Appointment {
  patient?: Patient
  doctor?: Doctor
}

export interface VisitWithDetails extends Visit {
  patient?: Patient
  doctor?: Doctor
  appointment?: Appointment
}

export interface PrescriptionWithDetails extends Prescription {
  patient?: Patient
  doctor?: Doctor
  visit?: Visit
  items?: PrescriptionItem[]
}

export interface LabOrderWithDetails extends LabOrder {
  patient?: Patient
  doctor?: Doctor
  items?: (LabOrderItem & { test?: LabTest })[]
  results?: LabResult[]
}

export interface InvoiceWithDetails extends Invoice {
  patient?: Patient
  visit?: Visit
  items?: InvoiceItem[]
  payments?: Payment[]
}
