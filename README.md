# Get_fit_with_Corporate - Corporate Fitness Website

A comprehensive corporate fitness and wellness website built with React.js frontend and ASP.NET Core backend, designed to serve corporate clients seeking fitness solutions.

## Project Structure

### Backend (ASP.NET Core)
```
src/
├── CorporateFitnessWebsite.API/          # Web API layer
├── CorporateFitnessWebsite.Application/  # Application services and DTOs
├── CorporateFitnessWebsite.Domain/       # Domain entities and business logic
└── CorporateFitnessWebsite.Infrastructure/ # Data access and external services

tests/
└── CorporateFitnessWebsite.Tests/        # Unit and integration tests
```

### Frontend (React.js)
```
frontend/
├── public/                               # Static assets
├── src/
│   ├── components/                       # Reusable components
│   ├── pages/                           # Page components
│   ├── services/                        # API services
│   └── ...
└── package.json
```

## Technology Stack

### Backend
- **Framework**: ASP.NET Core 8.0
- **Database**: MS SQL Server with Entity Framework Core
- **Authentication**: JWT Bearer tokens
- **Architecture**: Clean Architecture pattern
- **Logging**: Serilog
- **Testing**: xUnit with FsCheck for property-based testing

### Frontend
- **Framework**: React.js 18 with TypeScript
- **Styling**: Tailwind CSS
- **Routing**: React Router v6
- **HTTP Client**: Axios
- **SEO**: React Helmet
- **Testing**: Jest with fast-check for property-based testing

## Features

- **Public Website**: Marketing pages with corporate fitness information
- **Client Enquiry System**: Form-based enquiry submission and management
- **Manual Payment Processing**: UPI/GPay payment confirmation system
- **Admin Dashboard**: Enquiry and payment management interface
- **Responsive Design**: Mobile-first design with Tailwind CSS
- **Security**: JWT authentication, input validation, and secure file uploads

## Getting Started

### Prerequisites
- .NET 8.0 SDK
- Node.js 18+ and npm
- SQL Server (LocalDB for development)

### Backend Setup
1. Navigate to the project root
2. Restore NuGet packages: `dotnet restore`
3. Update database: `dotnet ef database update --project src/CorporateFitnessWebsite.Infrastructure --startup-project src/CorporateFitnessWebsite.API`
4. Run the API: `dotnet run --project src/CorporateFitnessWebsite.API`

### Frontend Setup
1. Navigate to the frontend directory: `cd frontend`
2. Install dependencies: `npm install`
3. Start development server: `npm start`

## Development Status

This project is currently under development. The basic project structure and infrastructure have been set up. Subsequent tasks will implement:

1. Database models and Entity Framework configuration
2. Authentication system with JWT
3. Enquiry management system
4. Payment confirmation system
5. Contact system
6. Security and validation middleware
7. Complete frontend implementation
8. Admin dashboard functionality
9. Testing implementation

## Business Information

- **Business Name**: Get_fit_with_Corporate
- **Theme**: Navy/blue primary color with green and orange accents
- **Target Audience**: Corporate HR managers, startup founders, office employees, wellness coordinators
- **Services**: Corporate fitness programs, wellness workshops, health assessments, nutrition counseling

## Contact Information (Placeholder)
- **Email**: info@getfitwithcorporate.com
- **Phone**: +91 98765 43210
- **Address**: Business District, Mumbai, Maharashtra 400001
- **WhatsApp**: +91 98765 43210

## License

This project is proprietary software for Get_fit_with_Corporate.