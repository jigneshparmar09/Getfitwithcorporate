# 🚀 Free Deployment Guide - Corporate Fitness Website

## 🎯 **Best Free Deployment Options**

Your application has **React frontend** + **ASP.NET Core backend** + **SQL Server database**. Here are the best free options:

## 🥇 **Option 1: Azure (Recommended) - 100% Free**

### **What You Get FREE:**
- ✅ **App Service**: Free tier (F1) - 1GB storage, 165 minutes/day
- ✅ **SQL Database**: Free tier - 32MB database
- ✅ **Custom Domain**: Supported
- ✅ **SSL Certificate**: Free
- ✅ **Email**: Works with Gmail SMTP

### **Deployment Steps:**

#### **Step 1: Create Azure Account**
1. Go to [Azure Portal](https://portal.azure.com)
2. Sign up with Microsoft account (free)
3. Get $200 free credits + always-free services

#### **Step 2: Deploy Backend (ASP.NET Core)**
```bash
# Install Azure CLI
# Download from: https://aka.ms/installazurecliwindows

# Login to Azure
az login

# Create resource group
az group create --name CorporateFitnessRG --location "East US"

# Create App Service plan (Free tier)
az appservice plan create --name CorporateFitnessPlan --resource-group CorporateFitnessRG --sku F1

# Create web app for backend
az webapp create --name your-fitness-api --resource-group CorporateFitnessRG --plan CorporateFitnessPlan --runtime "DOTNET|8.0"

# Deploy backend
cd your-project-folder
dotnet publish -c Release -o ./publish
az webapp deployment source config-zip --resource-group CorporateFitnessRG --name your-fitness-api --src ./publish.zip
```

#### **Step 3: Create Free SQL Database**
```bash
# Create SQL Server
az sql server create --name your-fitness-server --resource-group CorporateFitnessRG --location "East US" --admin-user sqladmin --admin-password YourPassword123!

# Create free database
az sql db create --resource-group CorporateFitnessRG --server your-fitness-server --name CorporateFitnessDB --service-objective Basic
```

#### **Step 4: Deploy Frontend (React)**
```bash
# Build React app
cd frontend
npm run build

# Create static web app
az staticwebapp create --name your-fitness-frontend --resource-group CorporateFitnessRG --source ./build --location "East US2"
```

### **Final URLs:**
- **Frontend**: https://your-fitness-frontend.azurestaticapps.net
- **Backend API**: https://your-fitness-api.azurewebsites.net

---

## 🥈 **Option 2: Vercel + Railway - Free**

### **Frontend: Vercel (Free)**
- ✅ **React hosting**: Unlimited
- ✅ **Custom domain**: Free
- ✅ **SSL**: Free
- ✅ **CDN**: Global

### **Backend: Railway (Free)**
- ✅ **ASP.NET Core**: $5/month (500 hours free)
- ✅ **PostgreSQL**: Free tier
- ✅ **Custom domain**: Free

#### **Deployment Steps:**

**Frontend (Vercel):**
```bash
# Install Vercel CLI
npm i -g vercel

# Build and deploy
cd frontend
npm run build
vercel --prod
```

**Backend (Railway):**
1. Go to [Railway.app](https://railway.app)
2. Connect GitHub repository
3. Deploy ASP.NET Core project
4. Add PostgreSQL database (free)

---

## 🥉 **Option 3: Netlify + Heroku - Free**

### **Frontend: Netlify**
- ✅ **React hosting**: Free
- ✅ **Custom domain**: Free
- ✅ **SSL**: Free

### **Backend: Heroku**
- ✅ **ASP.NET Core**: Free dyno (sleeps after 30min)
- ✅ **PostgreSQL**: Free tier (10k rows)

#### **Deployment Steps:**

**Frontend (Netlify):**
```bash
cd frontend
npm run build
# Drag & drop 'build' folder to netlify.com
```

**Backend (Heroku):**
```bash
# Install Heroku CLI
# Create Dockerfile for .NET Core
# Deploy via Git
```

---

## 🏆 **Recommended: Azure (Best for .NET)**

### **Why Azure is Best:**
- ✅ **Native .NET support**
- ✅ **SQL Server compatibility**
- ✅ **Free tier generous**
- ✅ **Professional URLs**
- ✅ **Easy scaling**

## 📋 **Pre-Deployment Checklist**

### **1. Prepare Your Code**
```bash
# Update API URLs in React
# In frontend/src/services/api.ts
const API_BASE_URL = 'https://your-fitness-api.azurewebsites.net';

# Update CORS in backend
# In Program.cs
builder.Services.AddCors(options =>
{
    options.AddPolicy("AllowFrontend", policy =>
    {
        policy.WithOrigins("https://your-fitness-frontend.azurestaticapps.net")
              .AllowAnyMethod()
              .AllowAnyHeader();
    });
});
```

### **2. Environment Variables**
```json
// appsettings.Production.json
{
  "ConnectionStrings": {
    "DefaultConnection": "Server=your-fitness-server.database.windows.net;Database=CorporateFitnessDB;User Id=sqladmin;Password=YourPassword123!;"
  },
  "EmailSettings": {
    "Username": "jigneshparmar0901@gmail.com",
    "Password": "your-gmail-app-password"
  }
}
```

### **3. Database Migration**
```bash
# Run migrations on production
dotnet ef database update --connection "your-production-connection-string"
```

## 🎯 **Step-by-Step Azure Deployment**

### **Phase 1: Setup (5 minutes)**
1. **Create Azure account** (free)
2. **Install Azure CLI**
3. **Login**: `az login`

### **Phase 2: Backend (10 minutes)**
1. **Create resource group**
2. **Create App Service** (free tier)
3. **Deploy .NET Core app**
4. **Create SQL database** (free tier)

### **Phase 3: Frontend (5 minutes)**
1. **Build React app**: `npm run build`
2. **Create Static Web App**
3. **Deploy build folder**

### **Phase 4: Configuration (5 minutes)**
1. **Update API URLs**
2. **Configure CORS**
3. **Set environment variables**
4. **Run database migrations**

## 💰 **Cost Breakdown**

### **Azure Free Tier:**
- **App Service**: $0/month (F1 tier)
- **SQL Database**: $0/month (32MB limit)
- **Static Web App**: $0/month
- **Total**: **$0/month**

### **Limitations:**
- **App Service**: Sleeps after 20min inactivity
- **Database**: 32MB storage limit
- **Bandwidth**: 165 minutes/day compute

### **Upgrade Path:**
- **Basic App Service**: $13/month (always on)
- **Basic SQL**: $5/month (2GB storage)

## 🔧 **Quick Deploy Commands**

### **One-Click Azure Deploy:**
```bash
# Clone and prepare
git clone your-repo
cd your-project

# Build frontend
cd frontend && npm run build && cd ..

# Deploy to Azure
az group create --name CorporateFitnessRG --location "East US"
az deployment group create --resource-group CorporateFitnessRG --template-file azure-deploy.json
```

### **Alternative: GitHub Actions (Auto-Deploy)**
```yaml
# .github/workflows/deploy.yml
name: Deploy to Azure
on:
  push:
    branches: [main]
jobs:
  deploy:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v2
      - name: Deploy to Azure
        uses: azure/webapps-deploy@v2
```

## 🌐 **Custom Domain (Free)**

### **After Deployment:**
1. **Buy domain** (₹500/year from GoDaddy/Namecheap)
2. **Add CNAME record**: `www.yoursite.com` → `your-app.azurestaticapps.net`
3. **Configure in Azure**: Add custom domain
4. **SSL**: Automatically provided

## 📊 **Performance Expectations**

### **Free Tier Performance:**
- **Load Time**: 2-3 seconds
- **Uptime**: 99% (with sleep limitations)
- **Concurrent Users**: 10-50
- **Database**: Fast for small data

### **Production Ready:**
- ✅ **Professional appearance**
- ✅ **SSL security**
- ✅ **Email functionality**
- ✅ **Payment processing**
- ✅ **Admin dashboard**

## 🎉 **Final Result**

After deployment, you'll have:
- ✅ **Live website**: https://yoursite.com
- ✅ **Professional email**: Working Gmail integration
- ✅ **Payment system**: Razorpay integration
- ✅ **Admin panel**: Full management system
- ✅ **Mobile responsive**: Works on all devices
- ✅ **SEO optimized**: Search engine friendly

## 🚀 **Ready to Deploy?**

**Recommended deployment order:**
1. **Start with Azure** (best for .NET)
2. **Deploy backend first**
3. **Then deploy frontend**
4. **Configure custom domain**
5. **Test all functionality**

**Time needed**: 30-45 minutes total
**Cost**: $0/month (free tier)
**Result**: Professional business website

---

## 📞 **Need Help?**

If you need assistance with deployment:
1. **Follow this guide step by step**
2. **Check Azure documentation**
3. **Use Azure support (free tier included)**

**Your Corporate Fitness Website is ready for the world! 🌍**