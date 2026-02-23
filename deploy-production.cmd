@echo off
echo ========================================
echo Corporate Fitness Website - PROD Deploy
echo ========================================

echo.
echo WARNING: This will deploy to PRODUCTION!
set /p confirm="Are you sure? (y/N): "
if /i not "%confirm%"=="y" (
    echo Deployment cancelled.
    pause
    exit /b
)

echo.
echo 1. Building Backend for Production...
dotnet publish src/CorporateFitnessWebsite.API -c Release -o ./prod-publish --environment Production

echo.
echo 2. Creating deployment package...
cd prod-publish
powershell Compress-Archive -Path * -DestinationPath ../prod-api.zip -Force
cd ..

echo.
echo 3. Deploying to Azure Production...
az webapp deployment source config-zip --resource-group CorporateFitnessProd --name corporate-fitness-prod-api --src prod-api.zip

echo.
echo 4. Building Frontend for Production...
cd frontend
call npm run build:production
cd ..

echo.
echo 5. Deploying Frontend to Production...
az staticwebapp deploy --name corporate-fitness-prod-frontend --resource-group CorporateFitnessProd --source ./frontend/build

echo.
echo ========================================
echo   PRODUCTION Deployment Complete!
echo   Frontend: https://corporate-fitness-prod-frontend.azurestaticapps.net
echo   Backend:  https://corporate-fitness-prod-api.azurewebsites.net
echo ========================================
pause