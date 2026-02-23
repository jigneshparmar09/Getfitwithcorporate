@echo off
echo ========================================
echo   Corporate Fitness Website - QA Deploy
echo ========================================

echo.
echo 1. Building Backend for QA...
dotnet publish src/CorporateFitnessWebsite.API -c Release -o ./qa-publish --environment QA

echo.
echo 2. Creating deployment package...
cd qa-publish
powershell Compress-Archive -Path * -DestinationPath ../qa-api.zip -Force
cd ..

echo.
echo 3. Deploying to Azure QA...
az webapp deployment source config-zip --resource-group CorporateFitnessQA --name corporate-fitness-qa-api --src qa-api.zip

echo.
echo 4. Building Frontend for QA...
cd frontend
call npm run build:qa
cd ..

echo.
echo 5. Deploying Frontend to QA...
az staticwebapp deploy --name corporate-fitness-qa-frontend --resource-group CorporateFitnessQA --source ./frontend/build

echo.
echo ========================================
echo   QA Deployment Complete!
echo   Frontend: https://corporate-fitness-qa-frontend.azurestaticapps.net
echo   Backend:  https://corporate-fitness-qa-api.azurewebsites.net
echo ========================================
pause