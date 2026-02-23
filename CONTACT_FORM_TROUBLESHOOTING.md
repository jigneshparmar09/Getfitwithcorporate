# 🔧 Contact Form Email Troubleshooting Guide

## 🚨 Issue: "Send us a Message" not receiving emails

You're experiencing an issue where the contact form submits successfully but emails are not being received. Let's troubleshoot this step by step.

## ✅ **System Status Check**

### **1. Components Verified ✅**
- ✅ **ContactForm.tsx** - Frontend form is properly implemented
- ✅ **ContactController.cs** - API endpoint exists and configured
- ✅ **ContactService.cs** - Service layer properly implemented
- ✅ **EmailService.cs** - Email service configured for jigneshparmar0901@gmail.com
- ✅ **Contact Entity** - Database entity exists
- ✅ **Database Migration** - Contact table migration exists
- ✅ **Dependency Injection** - ContactService is registered

## 🔍 **Troubleshooting Steps**

### **Step 1: Check Application Logs**

1. **Start the backend**:
   ```cmd
   dotnet run --project src/CorporateFitnessWebsite.API
   ```

2. **Submit a contact form** from http://localhost:3000/contact

3. **Check the console logs** for these messages:
   ```
   ✅ SUCCESS: "Contact message created successfully from: [Name] ([Email])"
   ✅ SUCCESS: "EMAIL WOULD BE SENT TO: jigneshparmar0901@gmail.com"
   ✅ SUCCESS: "Contact notification sent successfully for: [Name] ([Email])"
   
   ❌ ERROR: Look for any error messages about database, email, or validation
   ```

### **Step 2: Verify Database Connection**

1. **Check if contact is saved to database**:
   ```cmd
   # In the API project directory
   dotnet ef database update --project src/CorporateFitnessWebsite.Infrastructure --startup-project src/CorporateFitnessWebsite.API
   ```

2. **Check database logs** for contact insertion

### **Step 3: Test Email Configuration**

The current setup logs emails instead of sending them. To actually send emails:

1. **Configure Gmail App Password** (see GMAIL_EMAIL_SETUP_GUIDE.md)
2. **Update appsettings.json** with real Gmail app password
3. **Restart the application**

### **Step 4: Test API Endpoint Directly**

Test the contact API endpoint directly:

```bash
# Test with curl or Postman
curl -X POST https://localhost:7001/api/contact \
  -H "Content-Type: application/json" \
  -d '{
    "name": "Test User",
    "email": "test@example.com",
    "phone": "+91 9876543210",
    "message": "This is a test message",
    "subject": "Test Subject"
  }'
```

Expected response:
```json
{
  "id": 1,
  "name": "Test User",
  "email": "test@example.com",
  "phone": "+91 9876543210",
  "message": "This is a test message",
  "subject": "Test Subject",
  "createdAt": "2026-01-29T..."
}
```

## 🐛 **Common Issues & Solutions**

### **Issue 1: Database Not Updated**
```
Error: Table 'Contacts' doesn't exist
```
**Solution**:
```cmd
dotnet ef database update --project src/CorporateFitnessWebsite.Infrastructure --startup-project src/CorporateFitnessWebsite.API
```

### **Issue 2: CORS Error**
```
Error: Access to XMLHttpRequest blocked by CORS policy
```
**Solution**: Ensure backend is running on https://localhost:7001

### **Issue 3: Email Not Actually Sent**
```
Log: "EMAIL WOULD BE SENT TO: jigneshparmar0901@gmail.com"
```
**Solution**: This is expected in development mode. To send real emails:
1. Follow GMAIL_EMAIL_SETUP_GUIDE.md
2. Configure Gmail App Password
3. Update appsettings.json

### **Issue 4: Form Validation Errors**
```
Error: Validation failed
```
**Solution**: Check all required fields are filled:
- Name (required)
- Email (required, valid format)
- Phone (required, valid format)
- Message (required)

## 🧪 **Testing Checklist**

### **Frontend Testing**
- [ ] Navigate to http://localhost:3000/contact
- [ ] Fill out the contact form completely
- [ ] Submit the form
- [ ] Check for success message: "Thank you for your message! We will get back to you within 24 hours."
- [ ] Verify form resets after successful submission

### **Backend Testing**
- [ ] Check API logs for contact creation message
- [ ] Check API logs for email sending message
- [ ] Verify no error messages in logs
- [ ] Test API endpoint directly with curl/Postman

### **Database Testing**
- [ ] Verify contact record is saved in database
- [ ] Check contact table has the submitted data
- [ ] Verify timestamps are correct

### **Email Testing (Development Mode)**
- [ ] Check logs for: "EMAIL WOULD BE SENT TO: jigneshparmar0901@gmail.com"
- [ ] Verify email content is logged correctly
- [ ] Check email subject and body in logs

### **Email Testing (Production Mode)**
- [ ] Configure Gmail App Password
- [ ] Update appsettings.json
- [ ] Submit contact form
- [ ] Check jigneshparmar0901@gmail.com inbox
- [ ] Verify email received with correct content

## 📧 **Expected Email Content**

When properly configured, you should receive an email like this:

```
To: jigneshparmar0901@gmail.com
From: jigneshparmar0901@gmail.com
Subject: New Contact Form Submission - [Customer Name]

Content:
- Customer name, email, phone
- Subject (if provided)
- Message content
- Timestamp
- Professional HTML formatting
```

## 🔧 **Quick Fix Commands**

### **Restart Everything**
```cmd
# Terminal 1 - Backend
dotnet run --project src/CorporateFitnessWebsite.API

# Terminal 2 - Frontend
cd frontend
npm start
```

### **Update Database**
```cmd
dotnet ef database update --project src/CorporateFitnessWebsite.Infrastructure --startup-project src/CorporateFitnessWebsite.API
```

### **Check Health**
```cmd
# Test API health
curl https://localhost:7001/api/contact/health

# Expected response:
# {"status":"Contact system is operational","timestamp":"..."}
```

## 📊 **Current Configuration Status**

### **✅ What's Working**
- Contact form UI and validation
- API endpoint and routing
- Database entity and migration
- Service layer implementation
- Email service configuration
- Dependency injection setup

### **⚠️ What Needs Configuration**
- Gmail App Password for actual email sending
- Production email settings
- SMTP authentication

## 🎯 **Next Steps**

1. **Test the form** and check application logs
2. **If logs show success** but no email received:
   - This is expected in development mode
   - Follow Gmail setup guide to enable real emails
3. **If logs show errors**:
   - Check database connection
   - Verify all services are registered
   - Check for validation errors

## 📞 **Expected Behavior**

### **Development Mode (Current)**
1. User submits contact form
2. Form validates and submits to API
3. API saves contact to database
4. API logs email content instead of sending
5. User sees success message
6. Admin receives NO actual email (logged only)

### **Production Mode (After Gmail Setup)**
1. User submits contact form
2. Form validates and submits to API
3. API saves contact to database
4. API sends real email to jigneshparmar0901@gmail.com
5. User sees success message
6. Admin receives actual email in Gmail inbox

---

## 🚀 **Ready to Test!**

The contact form system is fully implemented and ready. Follow the troubleshooting steps above to identify and resolve any issues.

**Status**: ✅ **SYSTEM READY**  
**Email Mode**: ⚠️ **DEVELOPMENT (LOGGING ONLY)**  
**To Enable Real Emails**: 📧 **Follow GMAIL_EMAIL_SETUP_GUIDE.md**