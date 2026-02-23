# Corporate Fitness Website - Project Setup & Running Guide

## 🚀 Quick Start Guide

This guide will help you set up and run the Corporate Fitness Website project locally on your Windows machine.

## 📋 Prerequisites

Before running the project, ensure you have the following installed:

### Required Software
1. **.NET 8.0 SDK** - [Download here](https://dotnet.microsoft.com/download/dotnet/8.0)
2. **Node.js 18+** - [Download here](https://nodejs.org/)
3. **SQL Server LocalDB** (comes with Visual Studio or SQL Server Express)
4. **Git** (for version control)

### Optional but Recommended
- **Visual Studio 2022** or **Visual Studio Code**
- **SQL Server Management Studio (SSMS)**

## 🗄️ Database Setup

### Step 1: Verify SQL Server LocalDB
```cmd
sqllocaldb info
```
If LocalDB is not installed, install SQL Server Express with LocalDB.

### Step 2: Create Database
The project uses Entity Framework Code-First migrations. The database will be created automatically when you run migrations.

## 🔧 Backend Setup (ASP.NET Core API)

### Step 1: Navigate to Project Root
```cmd
cd path\to\your\project
```

### Step 2: Restore NuGet Packages
```cmd
dotnet restore
```

### Step 3: Build the Solution
```cmd
dotnet build
```

### Step 4: Run Database Migrations
```cmd
dotnet ef database update --project src/CorporateFitnessWebsite.Infrastructure --startup-project src/CorporateFitnessWebsite.API
```

### Step 5: Start the Backend API
```cmd
dotnet run --project src/CorporateFitnessWebsite.API
```

The API will start on:
- **HTTPS**: https://localhost:7001
- **HTTP**: http://localhost:5001

### Verify Backend is Running
Open your browser and navigate to:
- **API Health Check**: https://localhost:7001/api/health
- **Swagger Documentation**: https://localhost:7001/swagger (if available)

## 🎨 Frontend Setup (React.js)

### Step 1: Navigate to Frontend Directory
```cmd
cd frontend
```

### Step 2: Install Dependencies
```cmd
npm install
```

### Step 3: Start Development Server
```cmd
npm start
```

The React app will start on:
- **Frontend**: http://localhost:3000

### Verify Frontend is Running
The browser should automatically open to http://localhost:3000 showing the homepage.

## 🔄 Complete Running Flow

### Option 1: Manual Start (Recommended for Development)

1. **Start Backend First**:
   ```cmd
   # Terminal 1 - Backend
   dotnet run --project src/CorporateFitnessWebsite.API
   ```

2. **Start Frontend Second**:
   ```cmd
   # Terminal 2 - Frontend
   cd frontend
   npm start
   ```

### Option 2: Using Visual Studio

1. **Open Solution**: Open `CorporateFitnessWebsite.sln` in Visual Studio
2. **Set Startup Project**: Right-click on `CorporateFitnessWebsite.API` → Set as Startup Project
3. **Run**: Press F5 or click Start
4. **Start Frontend Separately**: Open terminal in frontend folder and run `npm start`

## 🌐 Application URLs

Once both services are running:

### Public Website
- **Homepage**: http://localhost:3000
- **About**: http://localhost:3000/about
- **Services**: http://localhost:3000/services
- **Packages**: http://localhost:3000/packages
- **Contact**: http://localhost:3000/contact
- **Enquiry**: http://localhost:3000/enquiry
- **Payment**: http://localhost:3000/payment

### Admin Dashboard
- **Admin Login**: http://localhost:3000/admin/login
- **Dashboard**: http://localhost:3000/admin/dashboard
- **Enquiries**: http://localhost:3000/admin/enquiries
- **Payments**: http://localhost:3000/admin/payments

### API Endpoints
- **Base API**: https://localhost:7001/api
- **Health Check**: https://localhost:7001/api/health
- **Authentication**: https://localhost:7001/api/auth/login

## 🔐 Default Admin Credentials

The system creates a default admin user on first run:
- **Username**: admin@getfitwithcorporate.com
- **Password**: Admin123!

## 🧪 Running Tests

### Backend Tests (Property-Based & Unit Tests)
```cmd
# Run all tests
dotnet test

# Run specific test project
dotnet test tests/CorporateFitnessWebsite.Tests

# Run with detailed output
dotnet test --verbosity normal
```

### Frontend Tests (Unit & Integration Tests)
```cmd
cd frontend

# Run all tests
npm test

# Run tests in watch mode
npm test -- --watchAll

# Run tests with coverage
npm test -- --coverage --watchAll=false
```

## 🔧 Configuration

### Backend Configuration
- **Database**: Configured in `appsettings.Development.json`
- **JWT Settings**: Configured in `appsettings.json`
- **File Storage**: Local uploads folder
- **Razorpay**: Test credentials configured

### Frontend Configuration
- **API Proxy**: Configured in `package.json` to proxy to https://localhost:7001
- **Environment**: Settings in `frontend/.env`

## 📁 Project Structure

```
Corporate-Fitness-Website/
├── src/                                 # Backend source code
│   ├── CorporateFitnessWebsite.API/     # Web API layer
│   ├── CorporateFitnessWebsite.Application/ # Application services
│   ├── CorporateFitnessWebsite.Domain/  # Domain entities
│   └── CorporateFitnessWebsite.Infrastructure/ # Data & services
├── tests/                               # Backend tests
│   └── CorporateFitnessWebsite.Tests/   # Test project
├── frontend/                            # React.js frontend
│   ├── src/                            # Frontend source code
│   ├── public/                         # Static assets
│   └── package.json                    # Frontend dependencies
├── .kiro/specs/                        # Project specifications
└── CorporateFitnessWebsite.sln         # Visual Studio solution
```

## 🚨 Troubleshooting

### Common Issues

#### 1. Database Connection Issues
```cmd
# Check LocalDB instances
sqllocaldb info

# Start LocalDB if stopped
sqllocaldb start mssqllocaldb
```

#### 2. Port Already in Use
- Backend: Change ports in `launchSettings.json`
- Frontend: React will automatically suggest alternative port

#### 3. CORS Issues
- Ensure backend is running before frontend
- Check CORS configuration in `Program.cs`

#### 4. Package Restore Issues
```cmd
# Clear NuGet cache
dotnet nuget locals all --clear

# Restore packages
dotnet restore
```

#### 5. Node Modules Issues
```cmd
cd frontend
# Clear npm cache
npm cache clean --force

# Delete node_modules and reinstall
rmdir /s node_modules
npm install
```

## 🎯 Development Workflow

### Daily Development Flow
1. **Start Backend**: `dotnet run --project src/CorporateFitnessWebsite.API`
2. **Start Frontend**: `cd frontend && npm start`
3. **Open Browser**: Navigate to http://localhost:3000
4. **Admin Access**: Use http://localhost:3000/admin/login

### Making Changes
- **Backend Changes**: API will auto-reload with file changes
- **Frontend Changes**: React will hot-reload automatically
- **Database Changes**: Create new migrations with `dotnet ef migrations add`

## 📊 Features Available

### ✅ Implemented Features
- **Public Website**: All marketing pages
- **Enquiry System**: Form submission and admin management
- **Payment System**: UPI/GPay confirmation and Razorpay integration
- **Contact System**: Contact form with WhatsApp integration
- **Admin Dashboard**: Complete management interface
- **Authentication**: JWT-based admin authentication
- **Responsive Design**: Mobile-first design
- **File Upload**: Secure payment screenshot handling
- **Export**: Excel export for enquiries and payments

### 🔧 Configuration Required
- **Email Service**: Configure SMTP settings for notifications
- **Razorpay**: Update with production keys for live payments
- **Database**: Configure production database connection

## 🚀 Production Deployment

For production deployment, refer to:
- `FINAL_SYSTEM_VERIFICATION_REPORT.md` - Complete system overview
- Update connection strings and API keys
- Configure HTTPS certificates
- Set up proper logging and monitoring

---

## 📞 Support

If you encounter any issues:
1. Check this guide first
2. Review error logs in `src/CorporateFitnessWebsite.API/logs/`
3. Check browser console for frontend errors
4. Ensure all prerequisites are installed correctly

**Project Status**: ✅ Production Ready
**Last Updated**: January 2026