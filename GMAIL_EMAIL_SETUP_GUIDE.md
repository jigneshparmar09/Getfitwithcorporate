# 📧 Gmail Email Setup Guide for jigneshparmar0901@gmail.com

## 🎯 Overview

This guide will help you configure Gmail to send emails from your Corporate Fitness Website application using **jigneshparmar0901@gmail.com**.

## 🔧 Gmail Configuration Steps

### **Step 1: Enable 2-Factor Authentication**

1. Go to [Google Account Security](https://myaccount.google.com/security)
2. Sign in with **jigneshparmar0901@gmail.com**
3. Under "Signing in to Google", click **2-Step Verification**
4. Follow the setup process to enable 2FA (required for app passwords)

### **Step 2: Generate App Password**

1. Go to [Google Account Security](https://myaccount.google.com/security)
2. Under "Signing in to Google", click **2-Step Verification**
3. Scroll down and click **App passwords**
4. Select **Mail** as the app
5. Select **Windows Computer** as the device (or Other if not listed)
6. Click **Generate**
7. **Copy the 16-character app password** (e.g., `abcd efgh ijkl mnop`)

### **Step 3: Update Application Settings**

Update your `appsettings.json` file with the app password:

```json
{
  "EmailSettings": {
    "SmtpServer": "smtp.gmail.com",
    "SmtpPort": 587,
    "SenderEmail": "jigneshparmar0901@gmail.com",
    "SenderName": "Get Fit With Corporate",
    "Username": "jigneshparmar0901@gmail.com",
    "Password": "your-16-character-app-password-here",
    "EnableSsl": true
  }
}
```

**Replace `your-16-character-app-password-here` with the actual app password from Step 2.**

## 🚀 Testing Email Configuration

### **Method 1: Run the Application and Test**

1. **Start the backend**:
   ```cmd
   dotnet run --project src/CorporateFitnessWebsite.API
   ```

2. **Start the frontend**:
   ```cmd
   cd frontend
   npm start
   ```

3. **Test payment confirmation**:
   - Go to http://localhost:3000/payment
   - Submit a payment confirmation
   - Check if email is sent successfully

### **Method 2: Check Application Logs**

Look for these log messages:
- ✅ `Email sent successfully to: customer@example.com`
- ❌ `Error sending email to: customer@example.com`

## 📧 Email Types That Will Be Sent

### **1. Payment Confirmation Emails**
- **To**: Customer who made payment
- **From**: jigneshparmar0901@gmail.com
- **Subject**: "Payment Confirmation - Get Fit With Corporate"
- **Content**: Professional HTML email with payment details

### **2. Admin Notification Emails**
- **To**: jigneshparmar0901@gmail.com (admin)
- **From**: jigneshparmar0901@gmail.com
- **Subject**: "New Corporate Fitness Enquiry - [Company]"
- **Content**: New enquiry details

### **3. Contact Form Notifications**
- **To**: jigneshparmar0901@gmail.com (admin)
- **From**: jigneshparmar0901@gmail.com
- **Subject**: "New Contact Form Submission - [Name]"
- **Content**: Contact form details

### **4. Payment Receipts**
- **To**: Customer
- **From**: jigneshparmar0901@gmail.com
- **Subject**: "Payment Receipt - Transaction [ID]"
- **Content**: Detailed receipt

## 🔒 Security Best Practices

### **App Password Security**
- ✅ Never share your app password
- ✅ Store it securely in configuration files
- ✅ Use different app passwords for different applications
- ✅ Revoke app passwords if compromised

### **Email Security**
- ✅ Always use SSL/TLS (port 587)
- ✅ Monitor sent emails for suspicious activity
- ✅ Set up email forwarding rules if needed
- ✅ Keep 2FA enabled on your Google account

## 🛠️ Troubleshooting

### **Common Issues and Solutions**

#### **1. "Authentication failed" Error**
```
Solution: 
- Ensure 2FA is enabled
- Generate a new app password
- Double-check the app password in settings
```

#### **2. "SMTP server requires authentication" Error**
```
Solution:
- Verify Username and Password are correct
- Ensure EnableSsl is set to true
- Check SmtpPort is 587
```

#### **3. "Less secure app access" Error**
```
Solution:
- Use App Password instead of regular password
- This error shouldn't occur with app passwords
```

#### **4. Emails not being sent**
```
Solution:
- Check application logs for error messages
- Verify internet connection
- Test with a simple email first
```

## 📊 Email Monitoring

### **Gmail Sent Items**
- All sent emails will appear in the **Sent** folder of jigneshparmar0901@gmail.com
- You can monitor all outgoing emails from the application

### **Application Logs**
- Check `src/CorporateFitnessWebsite.API/logs/` for email sending logs
- Look for success/failure messages

## 🎯 Production Considerations

### **For Production Deployment**
1. **Use Environment Variables** for sensitive data:
   ```json
   "Password": "${EMAIL_APP_PASSWORD}"
   ```

2. **Consider Professional Email Service**:
   - SendGrid
   - AWS SES
   - Mailgun
   - For higher volume and better deliverability

3. **Set up Email Monitoring**:
   - Track delivery rates
   - Monitor bounce rates
   - Set up alerts for failures

## 📋 Configuration Summary

### **Current Configuration**
- **SMTP Server**: smtp.gmail.com
- **Port**: 587 (TLS)
- **Sender Email**: jigneshparmar0901@gmail.com
- **Admin Email**: jigneshparmar0901@gmail.com
- **Authentication**: App Password (secure)

### **What Happens When Configured**
1. **Payment Confirmations** → Sent to customers automatically
2. **Enquiry Notifications** → Sent to jigneshparmar0901@gmail.com
3. **Contact Notifications** → Sent to jigneshparmar0901@gmail.com
4. **Payment Receipts** → Sent to customers when requested

## ✅ Quick Setup Checklist

- [ ] Enable 2-Factor Authentication on jigneshparmar0901@gmail.com
- [ ] Generate Gmail App Password
- [ ] Update `appsettings.json` with the app password
- [ ] Test email sending with the application
- [ ] Verify emails appear in Gmail Sent folder
- [ ] Check application logs for success messages

---

## 🎉 Ready to Send Emails!

Once configured, your Corporate Fitness Website will automatically send professional emails to clients when they make payments, and you'll receive notifications for new enquiries and contact form submissions at **jigneshparmar0901@gmail.com**.

**Status**: ✅ **CONFIGURED FOR jigneshparmar0901@gmail.com**  
**Email Type**: ✅ **Gmail with App Password**  
**Security**: ✅ **2FA + App Password (Secure)**