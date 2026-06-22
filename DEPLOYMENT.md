# Deployment Guide

This guide provides step-by-step instructions for deploying the SmartBook Learning App to production.

## Table of Contents

1. [Prerequisites](#prerequisites)
2. [Backend Deployment](#backend-deployment)
3. [Frontend Deployment](#frontend-deployment)
4. [Database Setup](#database-setup)
5. [Firebase Configuration](#firebase-configuration)
6. [Environment Variables](#environment-variables)
7. [Monitoring and Logging](#monitoring-and-logging)
8. [Scaling Considerations](#scaling-considerations)

## Prerequisites

- AWS/GCP/Azure account (or preferred cloud provider)
- Domain name
- SSL certificate
- PostgreSQL database instance
- Firebase project
- OpenAI API key

## Backend Deployment

### Option 1: Heroku

1. **Create a new Heroku app**
   ```bash
   heroku create smartbook-api
   ```

2. **Add PostgreSQL addon**
   ```bash
   heroku addons:create heroku-postgresql:standard-0
   ```

3. **Set environment variables**
   ```bash
   heroku config:set DATABASE_URL=your-database-url
   heroku config:set SECRET_KEY=your-secret-key
   heroku config:set OPENAI_API_KEY=your-openai-key
   ```

4. **Create Procfile**
   ```file
   web: uvicorn app.main:app --host 0.0.0.0 --port $PORT
   ```

5. **Deploy**
   ```bash
   git push heroku main
   ```

### Option 2: AWS EC2

1. **Launch an EC2 instance**
   - Ubuntu 20.04 LTS
   - t3.medium or larger
   - Configure security groups (ports 22, 80, 443, 8000)

2. **SSH into the instance**
   ```bash
   ssh -i your-key.pem ubuntu@your-instance-ip
   ```

3. **Install dependencies**
   ```bash
   sudo apt update
   sudo apt install python3-pip python3-venv postgresql nginx
   ```

4. **Set up the application**
   ```bash
   git clone your-repo
   cd smartbook_app/backend
   python3 -m venv venv
   source venv/bin/activate
   pip install -r requirements.txt
   ```

5. **Configure Nginx**
   ```nginx
   server {
       listen 80;
       server_name your-domain.com;

       location / {
           proxy_pass http://localhost:8000;
           proxy_set_header Host $host;
           proxy_set_header X-Real-IP $remote_addr;
       }
   }
   ```

6. **Set up systemd service**
   ```ini
   [Unit]
   Description=SmartBook API
   After=network.target

   [Service]
   User=ubuntu
   WorkingDirectory=/home/ubuntu/smartbook_app/backend
   ExecStart=/home/ubuntu/smartbook_app/backend/venv/bin/uvicorn app.main:app --host 0.0.0.0 --port 8000
   Restart=always

   [Install]
   WantedBy=multi-user.target
   ```

7. **Start the service**
   ```bash
   sudo systemctl start smartbook
   sudo systemctl enable smartbook
   ```

### Option 3: Docker

1. **Create Dockerfile**
   ```dockerfile
   FROM python:3.9-slim

   WORKDIR /app

   COPY requirements.txt .
   RUN pip install --no-cache-dir -r requirements.txt

   COPY . .

   CMD ["uvicorn", "app.main:app", "--host", "0.0.0.0", "--port", "8000"]
   ```

2. **Build and run**
   ```bash
   docker build -t smartbook-api .
   docker run -p 8000:8000 smartbook-api
   ```

3. **Deploy to Docker Hub or AWS ECR**

## Frontend Deployment

### Android (Google Play Store)

1. **Build release APK**
   ```bash
   flutter build apk --release
   ```

2. **Build app bundle (recommended)**
   ```bash
   flutter build appbundle --release
   ```

3. **Sign the APK/AAB**
   - Generate signing key
   - Configure `android/key.properties`
   - Update `android/app/build.gradle`

4. **Upload to Google Play Console**
   - Create new app
   - Upload AAB file
   - Complete store listing
   - Submit for review

### iOS (Apple App Store)

1. **Build iOS release**
   ```bash
   flutter build ios --release
   ```

2. **Configure Xcode**
   - Set bundle identifier
   - Configure signing
   - Add capabilities

3. **Upload to App Store Connect**
   - Archive the app
   - Upload to App Store
   - Complete store listing
   - Submit for review

### Web Deployment

1. **Build web release**
   ```bash
   flutter build web --release
   ```

2. **Deploy to hosting**
   - Netlify
   - Vercel
   - Firebase Hosting
   - AWS S3 + CloudFront

## Database Setup

### PostgreSQL Configuration

1. **Create database**
   ```sql
   CREATE DATABASE smartbook;
   ```

2. **Create user**
   ```sql
   CREATE USER smartbook_user WITH PASSWORD 'secure_password';
   GRANT ALL PRIVILEGES ON DATABASE smartbook TO smartbook_user;
   ```

3. **Run migrations**
   ```bash
   alembic upgrade head
   ```

4. **Set up backups**
   ```bash
   # Daily backup
   pg_dump smartbook > backup_$(date +%Y%m%d).sql
   ```

### Database Optimization

- Add indexes to frequently queried columns
- Use connection pooling (PgBouncer)
- Enable query caching
- Monitor slow queries
- Regular vacuum and analyze

## Firebase Configuration

### Authentication

1. Enable Email/Password authentication
2. Configure password policy
3. Enable account verification (optional)

### Storage

1. Enable Cloud Storage
2. Set up security rules
3. Configure CORS
4. Set up lifecycle policies

### Cloud Messaging

1. Enable FCM
2. Generate server key
3. Configure APNs (iOS)
4. Set up notification topics

### Firestore (Optional)

1. Enable Cloud Firestore
2. Set up security rules
3. Configure indexes
4. Enable offline persistence

## Environment Variables

### Required Variables

```env
# Database
DATABASE_URL=postgresql://user:password@host:port/database

# Security
SECRET_KEY=your-secret-key-min-32-chars
ALGORITHM=HS256
ACCESS_TOKEN_EXPIRE_MINUTES=10080

# OpenAI
OPENAI_API_KEY=sk-your-openai-api-key

# Firebase
FIREBASE_CREDENTIALS_PATH=/path/to/firebase-credentials.json
FIREBASE_API_KEY=your-firebase-api-key
FIREBASE_PROJECT_ID=your-project-id

# File Upload
MAX_FILE_SIZE=52428800
UPLOAD_DIR=/app/uploads

# Redis (optional)
REDIS_URL=redis://localhost:6379
```

### Security Best Practices

- Use strong, randomly generated secrets
- Never commit `.env` files
- Use environment-specific variables
- Rotate secrets regularly
- Use secret management services (AWS Secrets Manager, HashiCorp Vault)

## Monitoring and Logging

### Application Monitoring

1. **Set up logging**
   ```python
   import logging
   
   logging.basicConfig(
       level=logging.INFO,
       format='%(asctime)s - %(name)s - %(levelname)s - %(message)s'
   )
   ```

2. **Use monitoring services**
   - Sentry for error tracking
   - Datadog or New Relic for APM
   - Prometheus + Grafana for metrics

3. **Database monitoring**
   - Monitor connection pool usage
   - Track slow queries
   - Monitor disk space
   - Set up alerts

### Log Management

- Centralize logs (ELK Stack, CloudWatch, Loggly)
- Set up log rotation
- Monitor error rates
- Create alert rules

## Scaling Considerations

### Horizontal Scaling

1. **Load Balancing**
   - Use AWS ALB or NGINX
   - Configure health checks
   - Set up SSL termination

2. **Auto Scaling**
   - Configure auto-scaling groups
   - Set up scaling policies
   - Monitor metrics

### Vertical Scaling

1. **Database**
   - Use managed database (RDS, Cloud SQL)
   - Enable read replicas
   - Use connection pooling

2. **Application Server**
   - Increase instance size
   - Add more CPU/RAM
   - Use SSD storage

### Caching Strategy

1. **Redis Cache**
   - Cache API responses
   - Cache database queries
   - Cache session data

2. **CDN**
   - Serve static files via CDN
   - Cache PDF files
   - Enable compression

### Performance Optimization

1. **Database**
   - Add appropriate indexes
   - Optimize queries
   - Use connection pooling

2. **Application**
   - Implement pagination
   - Use async operations
   - Optimize file uploads

3. **Frontend**
   - Lazy load components
   - Optimize images
   - Use code splitting

## Backup and Disaster Recovery

### Database Backups

1. **Automated backups**
   ```bash
   # Daily backup
   0 2 * * * pg_dump smartbook | gzip > /backups/smartbook_$(date +\%Y\%m\%d).sql.gz
   ```

2. **Point-in-time recovery**
   - Enable WAL archiving
   - Configure PITR
   - Test recovery procedures

### File Storage Backups

1. **Firebase Storage**
   - Enable versioning
   - Set up lifecycle policies
   - Cross-region replication

2. **Local storage**
   - Sync to cloud storage
   - Regular backups
   - Off-site copies

## Security Hardening

### Network Security

1. **Firewall rules**
   - Only allow necessary ports
   - Use security groups
   - Implement IP whitelisting

2. **SSL/TLS**
   - Use HTTPS everywhere
   - Enable HSTS
   - Use strong ciphers

### Application Security

1. **Dependencies**
   - Regular updates
   - Security scanning
   - Vulnerability assessment

2. **Authentication**
   - Multi-factor authentication
   - Session management
   - Rate limiting

## Troubleshooting

### Common Issues

1. **Database connection errors**
   - Check connection string
   - Verify database is running
   - Check firewall rules

2. **File upload failures**
   - Check file size limits
   - Verify storage permissions
   - Check disk space

3. **API errors**
   - Check logs
   - Verify environment variables
   - Test API endpoints

## Support and Maintenance

### Regular Tasks

- Weekly security updates
- Monthly dependency updates
- Quarterly performance reviews
- Annual disaster recovery testing

### Monitoring Checklist

- [ ] Application uptime
- [ ] Error rates
- [ ] Response times
- [ ] Database performance
- [ ] Storage usage
- [ ] API rate limits
- [ ] Security alerts

## Cost Optimization

1. **Use reserved instances**
2. **Optimize storage**
3. **Implement caching**
4. **Monitor usage**
5. **Right-size resources

## Compliance

### GDPR

- Data encryption at rest and in transit
- User consent management
- Data export functionality
- Right to be forgotten

### Educational Compliance

- COPPA compliance (for minors)
- FERPA compliance (for student data)
- Accessibility standards (WCAG 2.1)

## Additional Resources

- [Flutter Deployment Guide](https://flutter.dev/docs/deployment)
- [FastAPI Deployment](https://fastapi.tiangolo.com/deployment/)
- [AWS Documentation](https://docs.aws.amazon.com/)
- [Firebase Documentation](https://firebase.google.com/docs)
