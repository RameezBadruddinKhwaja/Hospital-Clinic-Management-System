# Deployment Guide

Complete guide to deploying the Hospital Management System to production.

## Prerequisites

- Vercel account (for Next.js frontend)
- Supabase account (for database)
- Railway/Render account (for AI service)
- Domain name (optional but recommended)

---

## 1. Supabase Setup

### Create Project

1. Go to [supabase.com](https://supabase.com) and create a new project
2. Choose a region close to your users
3. Wait for the project to be provisioned (2-3 minutes)

### Configure Database

1. Navigate to SQL Editor in Supabase dashboard
2. Run the schema migration:
   - Copy contents of `database/schema.sql`
   - Paste and execute in SQL Editor
3. Run the RLS policies:
   - Copy contents of `database/rls-policies.sql`
   - Paste and execute in SQL Editor

### Setup Authentication

1. Go to Authentication > Providers
2. Enable Email provider
3. Configure email templates (optional)
4. Enable Google OAuth:
   - Add Google Client ID and Secret
   - Configure redirect URLs
5. Configure GitHub OAuth (optional):
   - Add GitHub Client ID and Secret

### Get API Keys

1. Go to Settings > API
2. Copy these values:
   - Project URL
   - `anon` public key
   - `service_role` secret key (keep this secure!)

---

## 2. Deploy AI Service

### Option A: Railway Deployment

1. **Install Railway CLI**
   ```bash
   npm i -g @railway/cli
   ```

2. **Login to Railway**
   ```bash
   railway login
   ```

3. **Initialize project**
   ```bash
   cd ai-service
   railway init
   ```

4. **Deploy**
   ```bash
   railway up
   ```

5. **Set environment variables**
   ```bash
   railway variables set AI_API_KEY=your-secure-api-key
   ```

6. **Get deployment URL**
   ```bash
   railway domain
   ```

### Option B: Render Deployment

1. Go to [render.com](https://render.com)
2. Click "New +" → "Web Service"
3. Connect your GitHub repository
4. Configure:
   - **Name**: `hms-ai-service`
   - **Root Directory**: `ai-service`
   - **Environment**: `Docker`
   - **Instance Type**: Start with "Free" or "Starter"
5. Add environment variable:
   - `AI_API_KEY`: your-secure-api-key
6. Click "Create Web Service"
7. Copy the deployment URL

### Option C: Docker + VPS

1. **Build the image**
   ```bash
   docker build -t hms-ai-service ./ai-service
   ```

2. **Push to registry**
   ```bash
   docker tag hms-ai-service your-registry/hms-ai-service
   docker push your-registry/hms-ai-service
   ```

3. **Deploy to VPS**
   ```bash
   docker run -d \
     -p 8000:8000 \
     -e AI_API_KEY=your-secure-api-key \
     --restart unless-stopped \
     your-registry/hms-ai-service
   ```

---

## 3. Deploy Next.js Frontend

### Vercel Deployment (Recommended)

1. **Install Vercel CLI**
   ```bash
   npm i -g vercel
   ```

2. **Login**
   ```bash
   vercel login
   ```

3. **Deploy**
   ```bash
   vercel
   ```

4. **Configure environment variables**

   In Vercel dashboard, go to Settings > Environment Variables and add:

   ```
   NEXT_PUBLIC_SUPABASE_URL=your-supabase-url
   NEXT_PUBLIC_SUPABASE_ANON_KEY=your-supabase-anon-key
   SUPABASE_SERVICE_ROLE_KEY=your-service-role-key
   NEXT_PUBLIC_AI_API_URL=your-ai-service-url
   AI_API_KEY=your-ai-api-key
   NEXT_PUBLIC_APP_URL=https://your-domain.com
   ```

5. **Deploy to production**
   ```bash
   vercel --prod
   ```

6. **Configure custom domain** (optional)
   - Go to Settings > Domains
   - Add your custom domain
   - Configure DNS records as instructed

### Alternative: Netlify Deployment

1. Connect your GitHub repository to Netlify
2. Configure build settings:
   - Build command: `npm run build`
   - Publish directory: `.next`
3. Add environment variables in Netlify dashboard
4. Deploy

---

## 4. Post-Deployment Configuration

### Update CORS Settings

1. In AI service, update CORS origins to include your frontend domain
2. In Supabase, go to Authentication > URL Configuration
3. Add your production URL to allowed redirect URLs

### Configure Email

1. In Supabase, go to Authentication > Email Templates
2. Customize welcome email, password reset, etc.
3. Configure SMTP settings (optional) for custom email domain

### Setup SSL/TLS

- Vercel and Railway provide automatic SSL certificates
- For custom VPS deployments, use Let's Encrypt:
  ```bash
  certbot --nginx -d yourdomain.com
  ```

### Enable Monitoring

1. **Vercel Analytics**
   - Enable in Vercel dashboard
   - View performance metrics

2. **Supabase Monitoring**
   - Check database performance
   - Monitor API usage

3. **Error Tracking** (optional)
   - Setup Sentry for error tracking
   - Add Sentry DSN to environment variables

---

## 5. Security Checklist

- [ ] All environment variables are set and secure
- [ ] Service role keys are not exposed to client
- [ ] RLS policies are enabled on all tables
- [ ] CORS is configured with specific origins
- [ ] SSL/TLS certificates are active
- [ ] Rate limiting is configured
- [ ] API keys are rotated regularly
- [ ] Backup strategy is in place
- [ ] Audit logging is enabled

---

## 6. Database Backups

### Automated Backups (Supabase)

Supabase automatically backs up your database daily. To restore:

1. Go to Database > Backups
2. Select backup point
3. Click "Restore"

### Manual Backups

```bash
# Export database
supabase db dump -f backup.sql

# Import database
supabase db push backup.sql
```

---

## 7. Scaling Considerations

### Database Scaling

- Start with Supabase Free/Pro tier
- Upgrade to Team/Enterprise as needed
- Monitor connection pool usage
- Add read replicas for high traffic

### Application Scaling

- Vercel automatically scales on demand
- Monitor function execution time
- Optimize images and assets
- Use CDN for static files

### AI Service Scaling

- Start with single instance
- Add horizontal scaling for high load
- Consider caching frequent requests
- Use queue for async processing

---

## 8. Monitoring & Alerts

### Setup Alerts

1. **Database**
   - High connection count
   - Slow queries
   - Storage usage >80%

2. **Application**
   - High error rate
   - Slow response times
   - Failed deployments

3. **AI Service**
   - Service downtime
   - High latency
   - API errors

### Logging

- Vercel provides automatic logging
- Supabase logs all database queries
- Setup centralized logging (optional):
  - LogDNA
  - Papertrail
  - CloudWatch

---

## 9. Disaster Recovery

### Backup Strategy

1. Database: Daily automated backups
2. Code: Version controlled in Git
3. Configuration: Document all settings

### Recovery Plan

1. Restore database from backup
2. Redeploy applications from Git
3. Reconfigure environment variables
4. Verify all services are running

### Testing Recovery

- Test restore process quarterly
- Document recovery time objective (RTO)
- Update procedures as system evolves

---

## 10. CI/CD Pipeline (Optional)

### GitHub Actions

Create `.github/workflows/deploy.yml`:

```yaml
name: Deploy to Production

on:
  push:
    branches: [main]

jobs:
  deploy:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v2
      - uses: vercel/actions/cli@v1
        with:
          vercel-token: ${{ secrets.VERCEL_TOKEN }}
          vercel-org-id: ${{ secrets.VERCEL_ORG_ID }}
          vercel-project-id: ${{ secrets.VERCEL_PROJECT_ID }}
```

---

## Support

For deployment issues:
- Check deployment logs
- Review environment variables
- Verify database connections
- Contact support team

## Maintenance

- Review logs weekly
- Update dependencies monthly
- Security audit quarterly
- Disaster recovery test quarterly
