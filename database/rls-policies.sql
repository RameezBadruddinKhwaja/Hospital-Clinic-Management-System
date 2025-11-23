-- Row Level Security Policies
-- These policies ensure data privacy and access control

-- =====================================================
-- PROFILES RLS POLICIES
-- =====================================================

-- Users can view their own profile
CREATE POLICY "Users can view own profile"
  ON profiles FOR SELECT
  USING (auth.uid() = id);

-- Users can update their own profile
CREATE POLICY "Users can update own profile"
  ON profiles FOR UPDATE
  USING (auth.uid() = id);

-- Admins can view all profiles
CREATE POLICY "Admins can view all profiles"
  ON profiles FOR SELECT
  USING (
    EXISTS (
      SELECT 1 FROM profiles
      WHERE id = auth.uid() AND role = 'admin'
    )
  );

-- =====================================================
-- PATIENTS RLS POLICIES
-- =====================================================

-- Patients can view their own record
CREATE POLICY "Patients can view own record"
  ON patients FOR SELECT
  USING (user_id = auth.uid());

-- Medical staff can view patient records
CREATE POLICY "Medical staff can view patients"
  ON patients FOR SELECT
  USING (
    EXISTS (
      SELECT 1 FROM profiles
      WHERE id = auth.uid()
      AND role IN ('admin', 'doctor', 'nurse', 'receptionist')
    )
  );

-- Receptionists and admins can insert patients
CREATE POLICY "Receptionists can insert patients"
  ON patients FOR INSERT
  WITH CHECK (
    EXISTS (
      SELECT 1 FROM profiles
      WHERE id = auth.uid()
      AND role IN ('admin', 'receptionist')
    )
  );

-- Medical staff can update patients
CREATE POLICY "Medical staff can update patients"
  ON patients FOR UPDATE
  USING (
    EXISTS (
      SELECT 1 FROM profiles
      WHERE id = auth.uid()
      AND role IN ('admin', 'doctor', 'nurse', 'receptionist')
    )
  );

-- =====================================================
-- APPOINTMENTS RLS POLICIES
-- =====================================================

-- Patients can view their own appointments
CREATE POLICY "Patients view own appointments"
  ON appointments FOR SELECT
  USING (
    patient_id IN (
      SELECT id FROM patients WHERE user_id = auth.uid()
    )
  );

-- Doctors can view their appointments
CREATE POLICY "Doctors view own appointments"
  ON appointments FOR SELECT
  USING (
    doctor_id IN (
      SELECT id FROM doctors WHERE user_id = auth.uid()
    )
  );

-- Staff can view all appointments
CREATE POLICY "Staff view all appointments"
  ON appointments FOR SELECT
  USING (
    EXISTS (
      SELECT 1 FROM profiles
      WHERE id = auth.uid()
      AND role IN ('admin', 'receptionist', 'nurse')
    )
  );

-- Patients and staff can create appointments
CREATE POLICY "Patients and staff create appointments"
  ON appointments FOR INSERT
  WITH CHECK (
    auth.uid() IS NOT NULL
  );

-- Staff and assigned doctor can update appointments
CREATE POLICY "Staff update appointments"
  ON appointments FOR UPDATE
  USING (
    EXISTS (
      SELECT 1 FROM profiles
      WHERE id = auth.uid()
      AND role IN ('admin', 'receptionist', 'doctor')
    )
  );

-- =====================================================
-- VISITS RLS POLICIES
-- =====================================================

-- Patients can view their own visits
CREATE POLICY "Patients view own visits"
  ON visits FOR SELECT
  USING (
    patient_id IN (
      SELECT id FROM patients WHERE user_id = auth.uid()
    )
  );

-- Doctors can view their visits
CREATE POLICY "Doctors view assigned visits"
  ON visits FOR SELECT
  USING (
    doctor_id IN (
      SELECT id FROM doctors WHERE user_id = auth.uid()
    )
  );

-- Medical staff can view all visits
CREATE POLICY "Medical staff view visits"
  ON visits FOR SELECT
  USING (
    EXISTS (
      SELECT 1 FROM profiles
      WHERE id = auth.uid()
      AND role IN ('admin', 'nurse', 'receptionist')
    )
  );

-- Doctors can create and update visits
CREATE POLICY "Doctors manage visits"
  ON visits FOR ALL
  USING (
    EXISTS (
      SELECT 1 FROM profiles
      WHERE id = auth.uid()
      AND role IN ('admin', 'doctor')
    )
  );

-- =====================================================
-- PRESCRIPTIONS RLS POLICIES
-- =====================================================

-- Patients view own prescriptions
CREATE POLICY "Patients view own prescriptions"
  ON prescriptions FOR SELECT
  USING (
    patient_id IN (
      SELECT id FROM patients WHERE user_id = auth.uid()
    )
  );

-- Doctors view prescriptions they created
CREATE POLICY "Doctors view own prescriptions"
  ON prescriptions FOR SELECT
  USING (
    doctor_id IN (
      SELECT id FROM doctors WHERE user_id = auth.uid()
    )
  );

-- Pharmacists view all prescriptions
CREATE POLICY "Pharmacists view prescriptions"
  ON prescriptions FOR SELECT
  USING (
    EXISTS (
      SELECT 1 FROM profiles
      WHERE id = auth.uid()
      AND role IN ('admin', 'pharmacist')
    )
  );

-- Doctors create prescriptions
CREATE POLICY "Doctors create prescriptions"
  ON prescriptions FOR INSERT
  WITH CHECK (
    EXISTS (
      SELECT 1 FROM profiles
      WHERE id = auth.uid()
      AND role IN ('admin', 'doctor')
    )
  );

-- =====================================================
-- LAB ORDERS & RESULTS RLS POLICIES
-- =====================================================

-- Patients view own lab orders
CREATE POLICY "Patients view own lab orders"
  ON lab_orders FOR SELECT
  USING (
    patient_id IN (
      SELECT id FROM patients WHERE user_id = auth.uid()
    )
  );

-- Medical staff view all lab orders
CREATE POLICY "Medical staff view lab orders"
  ON lab_orders FOR SELECT
  USING (
    EXISTS (
      SELECT 1 FROM profiles
      WHERE id = auth.uid()
      AND role IN ('admin', 'doctor', 'nurse', 'lab_technician')
    )
  );

-- Doctors create lab orders
CREATE POLICY "Doctors create lab orders"
  ON lab_orders FOR INSERT
  WITH CHECK (
    EXISTS (
      SELECT 1 FROM profiles
      WHERE id = auth.uid()
      AND role IN ('admin', 'doctor')
    )
  );

-- Lab technicians manage lab results
CREATE POLICY "Lab techs manage results"
  ON lab_results FOR ALL
  USING (
    EXISTS (
      SELECT 1 FROM profiles
      WHERE id = auth.uid()
      AND role IN ('admin', 'lab_technician', 'doctor')
    )
  );

-- =====================================================
-- INVOICES & PAYMENTS RLS POLICIES
-- =====================================================

-- Patients view own invoices
CREATE POLICY "Patients view own invoices"
  ON invoices FOR SELECT
  USING (
    patient_id IN (
      SELECT id FROM patients WHERE user_id = auth.uid()
    )
  );

-- Billing staff view all invoices
CREATE POLICY "Billing staff view invoices"
  ON invoices FOR SELECT
  USING (
    EXISTS (
      SELECT 1 FROM profiles
      WHERE id = auth.uid()
      AND role IN ('admin', 'receptionist')
    )
  );

-- Billing staff manage invoices
CREATE POLICY "Billing staff manage invoices"
  ON invoices FOR ALL
  USING (
    EXISTS (
      SELECT 1 FROM profiles
      WHERE id = auth.uid()
      AND role IN ('admin', 'receptionist')
    )
  );

-- Billing staff manage payments
CREATE POLICY "Billing staff manage payments"
  ON payments FOR ALL
  USING (
    EXISTS (
      SELECT 1 FROM profiles
      WHERE id = auth.uid()
      AND role IN ('admin', 'receptionist')
    )
  );

-- =====================================================
-- TELEMEDICINE RLS POLICIES
-- =====================================================

-- Patients and doctors view their telemed sessions
CREATE POLICY "Users view own telemed sessions"
  ON telemed_sessions FOR SELECT
  USING (
    patient_id IN (SELECT id FROM patients WHERE user_id = auth.uid())
    OR doctor_id IN (SELECT id FROM doctors WHERE user_id = auth.uid())
    OR EXISTS (
      SELECT 1 FROM profiles WHERE id = auth.uid() AND role = 'admin'
    )
  );

-- Patients and doctors create sessions
CREATE POLICY "Users create telemed sessions"
  ON telemed_sessions FOR INSERT
  WITH CHECK (
    auth.uid() IS NOT NULL
  );

-- Users view messages in their sessions
CREATE POLICY "Users view telemed messages"
  ON telemed_messages FOR SELECT
  USING (
    session_id IN (
      SELECT id FROM telemed_sessions
      WHERE patient_id IN (SELECT id FROM patients WHERE user_id = auth.uid())
      OR doctor_id IN (SELECT id FROM doctors WHERE user_id = auth.uid())
    )
  );

-- Users send messages
CREATE POLICY "Users send messages"
  ON telemed_messages FOR INSERT
  WITH CHECK (
    sender_id = auth.uid()
  );

-- =====================================================
-- AUDIT LOGS RLS POLICIES
-- =====================================================

-- Only admins can view audit logs
CREATE POLICY "Admins view audit logs"
  ON audit_logs FOR SELECT
  USING (
    EXISTS (
      SELECT 1 FROM profiles
      WHERE id = auth.uid() AND role = 'admin'
    )
  );

-- System can insert audit logs
CREATE POLICY "System insert audit logs"
  ON audit_logs FOR INSERT
  WITH CHECK (true);
