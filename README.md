# Hospital / Clinic Management System (HMS)

A comprehensive, production-ready Hospital Management System built with modern technologies including Next.js 14, TypeScript, Supabase, and AI-powered features.

## Features

### Core Modules

- **Patient Management** - Complete patient registration, profiles, medical history
- **Appointment Scheduling** - Calendar-based appointment booking and management
- **Doctor Dashboard** - Patient queue, visit management, clinical notes
- **Prescriptions** - Digital prescription generation with print functionality
- **Billing & Invoicing** - Complete billing system with payment tracking
- **Laboratory Management** - Lab test orders, results, and reporting
- **Telemedicine** - Text chat and video consultation platform
- **AI Features** - Symptom triage, clinical note summarization, ICD code suggestions

### Security & Compliance

- **Row Level Security (RLS)** - Database-level access control
- **Audit Logging** - Complete audit trail for medical record access
- **Role-Based Access Control (RBAC)** - Fine-grained permissions
- **Data Encryption** - Secure storage of Protected Health Information (PHI)
- **OAuth Integration** - Google and GitHub authentication

## Tech Stack

### Frontend
- **Next.js 14** with App Router
- **TypeScript** for type safety
- **Tailwind CSS** for styling
- **Shadcn UI** component library
- **React Query** for data fetching

### Backend
- **Supabase** (PostgreSQL + Auth + Storage + RLS)
- **Next.js API Routes** (Serverless)
- **Python FastAPI** for AI microservice

### Infrastructure
- **Vercel** for Next.js deployment
- **Supabase Cloud** for managed database
- **Railway/Render** for AI service deployment
- **Docker** for containerization

## Getting Started

### Prerequisites

- Node.js 18.17+ and npm/yarn/pnpm
- Python 3.11+ (for AI service)
- Supabase account
- Git

### Installation

1. **Clone the repository**
   ```bash
   git clone https://github.com/yourusername/hospital-management-system.git
   cd hospital-management-system
   ```

2. **Install dependencies**
   ```bash
   npm install
   ```

3. **Setup environment variables**
   ```bash
   cp .env.example .env.local
   ```

   Update `.env.local` with your credentials:
   ```env
   NEXT_PUBLIC_SUPABASE_URL=your-supabase-url
   NEXT_PUBLIC_SUPABASE_ANON_KEY=your-supabase-anon-key
   SUPABASE_SERVICE_ROLE_KEY=your-service-role-key
   NEXT_PUBLIC_AI_API_URL=http://localhost:8000
   AI_API_KEY=your-ai-api-key
   ```

4. **Setup Supabase database**

   Run the SQL migrations in your Supabase SQL editor:
   ```bash
   # First, run the schema
   cat database/schema.sql | supabase db push

   # Then, apply RLS policies
   cat database/rls-policies.sql | supabase db push
   ```

5. **Start the development server**
   ```bash
   npm run dev
   ```

   The application will be available at `http://localhost:3000`

6. **Start the AI service (optional)**
   ```bash
   cd ai-service
   pip install -r requirements.txt
   python main.py
   ```

   Or using Docker:
   ```bash
   docker-compose up ai-service
   ```

## Database Setup

### Supabase Configuration

1. Create a new Supabase project at [supabase.com](https://supabase.com)

2. Copy your project URL and API keys to `.env.local`

3. Run the database migrations:
   - Navigate to SQL Editor in Supabase dashboard
   - Copy contents of `database/schema.sql` and execute
   - Copy contents of `database/rls-policies.sql` and execute

4. Enable authentication providers:
   - Go to Authentication > Providers
   - Enable Email and Google OAuth

### Database Schema

The system includes comprehensive tables:
- `profiles` - User profiles and roles
- `patients` - Patient records
- `doctors` - Doctor information
- `appointments` - Appointment scheduling
- `visits` - Medical visit records
- `prescriptions` - Prescription management
- `lab_orders` & `lab_results` - Laboratory management
- `invoices` & `payments` - Billing system
- `telemed_sessions` & `telemed_messages` - Telemedicine
- `audit_logs` - Security audit trail

See `database/schema.sql` for complete schema definition.

## AI Service

The AI microservice provides:

### Endpoints

**POST /triage**
- Analyzes symptoms and provides urgency assessment
- Returns recommended actions and possible conditions

**POST /summarize-note**
- Generates SOAP notes from visit details
- Creates concise clinical summaries

**POST /suggest-icd**
- Suggests ICD-10 codes based on diagnosis
- Matches symptoms to standard codes

### Running the AI Service

**Development:**
```bash
cd ai-service
uvicorn main:app --reload
```

**Production with Docker:**
```bash
docker build -t hms-ai-service ./ai-service
docker run -p 8000:8000 -e AI_API_KEY=your-key hms-ai-service
```

**Deploy to Railway:**
```bash
railway login
railway init
railway up
```

## Deployment

### Vercel Deployment (Frontend)

1. Install Vercel CLI:
   ```bash
   npm i -g vercel
   ```

2. Deploy:
   ```bash
   vercel
   ```

3. Add environment variables in Vercel dashboard

4. Configure production domain

### AI Service Deployment

**Option 1: Railway**
- Connect your GitHub repo
- Select `ai-service` directory
- Add environment variables
- Deploy automatically

**Option 2: Render**
- Create new Web Service
- Connect repository
- Docker deployment
- Add environment variables

## User Roles

The system supports multiple user roles:

- **Admin** - Full system access
- **Doctor** - Patient management, visits, prescriptions
- **Nurse** - Patient care, vital signs, assist doctors
- **Receptionist** - Appointments, patient registration, billing
- **Lab Technician** - Lab orders, results entry
- **Pharmacist** - Prescription viewing and dispensing
- **Patient** - View own records, appointments, bills

## Security Features

### Row Level Security (RLS)

All database tables use Postgres RLS policies to ensure users can only access authorized data.

### Audit Logging

Every access to sensitive medical records is logged with:
- User ID and role
- Action performed (view, create, update, delete)
- Timestamp and IP address
- Resource accessed

### Data Encryption

- All data encrypted at rest (Supabase)
- TLS/SSL for data in transit
- Secure password hashing (bcrypt)

## API Documentation

### REST API Endpoints

See `docs/API.md` for comprehensive API documentation including:
- Authentication endpoints
- Patient management
- Appointment scheduling
- Prescription management
- Billing operations
- Laboratory management

## Development

### Project Structure

```
hospital-management-system/
├── src/
│   ├── app/                 # Next.js app router pages
│   │   ├── auth/           # Authentication pages
│   │   ├── dashboard/      # Dashboard
│   │   ├── patients/       # Patient management
│   │   ├── appointments/   # Appointments
│   │   ├── doctor/         # Doctor dashboard
│   │   ├── prescriptions/  # Prescriptions
│   │   ├── billing/        # Billing
│   │   ├── labs/           # Laboratory
│   │   └── telemed/        # Telemedicine
│   ├── components/         # React components
│   │   ├── ui/            # Shadcn UI components
│   │   └── layout/        # Layout components
│   ├── lib/               # Utilities
│   │   └── supabase/      # Supabase client
│   ├── services/          # Business logic
│   └── types/             # TypeScript types
├── database/              # SQL migrations
├── ai-service/           # Python AI microservice
├── public/               # Static assets
└── docs/                 # Documentation
```

### Code Style

- TypeScript strict mode enabled
- ESLint for code quality
- Prettier for formatting
- Conventional commits

### Running Tests

```bash
npm run test
```

### Building for Production

```bash
npm run build
npm run start
```

## Contributing

1. Fork the repository
2. Create your feature branch (`git checkout -b feature/amazing-feature`)
3. Commit your changes (`git commit -m 'Add amazing feature'`)
4. Push to the branch (`git push origin feature/amazing-feature`)
5. Open a Pull Request

## License

This project is licensed under the MIT License - see the LICENSE file for details.

## Support

For support and questions:
- Open an issue on GitHub
- Email: support@yourhospitalsystem.com
- Documentation: https://docs.yourhospitalsystem.com

## Acknowledgments

- Next.js team for the amazing framework
- Supabase for the backend infrastructure
- Shadcn for the beautiful UI components
- All contributors who help improve this project

---

**Note:** This is a complete hospital management system. Ensure compliance with local healthcare regulations (HIPAA, GDPR, etc.) before deploying in production.
