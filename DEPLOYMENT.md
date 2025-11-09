# 🚀 Deployment Guide

This guide covers deploying your hate speech detection system to various hosting platforms.

## 🌐 **Hosting Options**

### **🟢 Recommended for Beginners**

#### **1. Railway (Full-Stack)**
- **Cost**: Free tier available
- **Complexity**: ⭐⭐☆☆☆ (Easy)
- **Features**: Auto-deployment, databases, custom domains

**Steps:**
1. Push code to GitHub
2. Connect Railway to your GitHub repo
3. Deploy automatically on push
4. Get public URL instantly

#### **2. Vercel (Frontend) + Railway (Backend)**
- **Cost**: Free tiers available
- **Complexity**: ⭐⭐⭐☆☆ (Medium)
- **Features**: Global CDN, serverless functions

**Frontend (Vercel):**
```bash
cd frontend
npm run build
# Deploy to Vercel
```

**Backend (Railway):**
- Deploy FastAPI to Railway
- Update frontend API URL

### **🟡 Intermediate Options**

#### **3. Heroku**
- **Cost**: $7/month minimum
- **Complexity**: ⭐⭐⭐☆☆ (Medium)
- **Features**: Add-ons, scaling, monitoring

**Files needed:**
```
Procfile
runtime.txt
requirements.txt
```

#### **4. DigitalOcean App Platform**
- **Cost**: $5/month minimum
- **Complexity**: ⭐⭐⭐☆☆ (Medium)
- **Features**: Managed databases, auto-scaling

### **🔴 Advanced Options**

#### **5. AWS/GCP/Azure**
- **Cost**: Pay-as-you-go
- **Complexity**: ⭐⭐⭐⭐⭐ (Expert)
- **Features**: Full control, enterprise features

## 🚀 **Quick Deploy: Railway**

### **Step 1: Prepare Repository**
```bash
# Clean up unnecessary files
cleanup_for_github.bat

# Initialize git (if not done)
git init
git add .
git commit -m "Initial commit"

# Push to GitHub
git remote add origin https://github.com/yourusername/hate-speech-detection.git
git push -u origin main
```

### **Step 2: Deploy Backend**
1. Go to [Railway.app](https://railway.app)
2. Sign up with GitHub
3. Click "New Project" → "Deploy from GitHub repo"
4. Select your repository
5. Railway auto-detects Python and deploys!

### **Step 3: Deploy Frontend**
1. Create new Railway service
2. Connect same GitHub repo
3. Set root directory to `frontend`
4. Railway auto-detects Node.js and deploys!

### **Step 4: Configure Environment**
```env
# Backend environment variables
API_KEY=your-secure-api-key
ENVIRONMENT=production

# Frontend environment variables  
REACT_APP_API_URL=https://your-backend-url.railway.app
REACT_APP_API_KEY=your-secure-api-key
```

## 🔧 **Production Configuration**

### **Backend (`industry_ready_api.py`)**
```python
# Add CORS for production
from fastapi.middleware.cors import CORSMiddleware

app.add_middleware(
    CORSMiddleware,
    allow_origins=["https://your-frontend-url.vercel.app"],
    allow_credentials=True,
    allow_methods=["*"],
    allow_headers=["*"],
)
```

### **Frontend (`package.json`)**
```json
{
  "scripts": {
    "build": "react-scripts build",
    "start": "serve -s build"
  },
  "dependencies": {
    "serve": "^14.0.0"
  }
}
```

## 🌍 **Custom Domain Setup**

### **Railway**
1. Go to project settings
2. Add custom domain
3. Update DNS records
4. SSL automatically configured

### **Vercel**
1. Project settings → Domains
2. Add your domain
3. Configure DNS
4. SSL automatically configured

## 📊 **Monitoring & Analytics**

### **Health Checks**
```bash
# Check backend health
curl https://your-api-url.railway.app/api/v1/health

# Check frontend
curl https://your-frontend-url.vercel.app
```

### **Performance Monitoring**
- **Railway**: Built-in metrics
- **Vercel**: Analytics dashboard
- **Custom**: Add logging and monitoring

## 🔐 **Security Considerations**

### **API Keys**
```python
# Generate secure API keys
import secrets
api_key = secrets.token_urlsafe(32)
```

### **HTTPS Only**
```python
# Redirect HTTP to HTTPS
@app.middleware("http")
async def force_https(request, call_next):
    if request.headers.get("x-forwarded-proto") == "http":
        url = request.url.replace(scheme="https")
        return RedirectResponse(url, status_code=301)
    return await call_next(request)
```

### **Rate Limiting**
```python
from slowapi import Limiter
from slowapi.util import get_remote_address

limiter = Limiter(key_func=get_remote_address)

@app.post("/api/v1/moderation/analyze")
@limiter.limit("100/minute")
async def analyze_message(...):
    ...
```

## 🎯 **Browser Extension Distribution**

### **Chrome Web Store**
1. Create developer account ($5 fee)
2. Package extension as ZIP
3. Upload to Chrome Web Store
4. Wait for review (1-3 days)

### **Edge Add-ons**
1. Create Microsoft Partner account (free)
2. Upload extension package
3. Submit for review

### **Manual Installation**
Users can install directly:
1. Download extension folder
2. Enable Developer Mode
3. Load unpacked extension

## 📈 **Scaling Considerations**

### **Performance Optimization**
- **Caching**: Add Redis for response caching
- **CDN**: Use CloudFlare for static assets
- **Load Balancing**: Multiple backend instances

### **Database Migration**
When you need persistence:
```python
# Add MongoDB/PostgreSQL
DATABASE_URL = os.getenv("DATABASE_URL")
```

### **Monitoring**
```python
# Add application monitoring
import sentry_sdk
sentry_sdk.init(dsn="your-sentry-dsn")
```

## 💰 **Cost Estimation**

### **Free Tier (Hobby)**
- **Railway**: Free tier (limited hours)
- **Vercel**: Free tier (100GB bandwidth)
- **Total**: $0/month

### **Production (Small)**
- **Railway**: $5/month per service
- **Vercel**: Free (or $20/month Pro)
- **Domain**: $10-15/year
- **Total**: $10-25/month

### **Enterprise**
- **AWS/GCP**: $50-500/month
- **Monitoring**: $20-100/month
- **Support**: $100-500/month
- **Total**: $170-1100/month

## 🎉 **Success Checklist**

### **Pre-Deployment**
- [ ] Code cleaned up
- [ ] Tests passing
- [ ] Documentation updated
- [ ] Environment variables configured
- [ ] Security measures implemented

### **Post-Deployment**
- [ ] Health checks passing
- [ ] Frontend loads correctly
- [ ] API endpoints working
- [ ] Browser extension installable
- [ ] Analytics tracking
- [ ] Custom domain configured (optional)

### **Go Live**
- [ ] Share with users
- [ ] Monitor performance
- [ ] Collect feedback
- [ ] Plan improvements

---

**🚀 Your hate speech detection system is now ready for the world!**
