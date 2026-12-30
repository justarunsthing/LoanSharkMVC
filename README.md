# LoanShark

LoanShark is an ASP.NET Core MVC app that calculates a loan repayment schedule. Enter the amount, annual interest rate, and term in months, and the app returns the monthly payment, total interest, total cost, and a month-by-month breakdown.

This is a coding project that uses the MVC pattern in C#.

## Features

- Home page describing the project
- Loan calculator with amount, rate, and term inputs
- Amortization table showing payment, principal, interest, and remaining balance for each month

## Tech stack

- .NET 9
- ASP.NET Core MVC
- C#
- Bootstrap, HTML, and CSS

## Run locally

Requirements: [.NET 9 SDK](https://dotnet.microsoft.com/download/dotnet/9.0)

```bash
dotnet restore
dotnet run
```

The HTTPS profile serves the site at `https://localhost:7279` and `http://localhost:5062`.

## Run with Docker

```bash
docker build -t loanshark .
docker run --rm -e PORT=10000 -p 10000:10000 loanshark
```

Then open `http://localhost:10000`.

## Deploy on Render

Render has no native .NET runtime, so this app deploys with the included `Dockerfile`.

1. Sign in at [https://dashboard.render.com](https://dashboard.render.com).
2. Click **New** → **Web Service**.
3. Connect GitHub and select `justarunsthing/LoanSharkMVC`.
4. Set:
   - **Branch:** `main`
   - **Runtime:** Docker
   - **Dockerfile Path:** `./Dockerfile`
5. Choose a compute plan. Free is enough for this site.
6. Under **Advanced**, set:
   - `ASPNETCORE_ENVIRONMENT` = `Production`
   - Health check path: `/`
7. Click **Deploy Web Service**.

The app reads Render's `PORT` value and listens on `0.0.0.0`. HTTPS is terminated by Render, so the app does not redirect HTTP to HTTPS itself.

A Free Render service sleeps after 15 minutes without traffic and can take about a minute to wake on the next visit.

## Project layout

- `Controllers/HomeController.cs` — home page and calculator actions
- `Models/Loan.cs` and `Models/LoanPayment.cs` — loan and schedule data
- `Helpers/LoanHelper.cs` — payment and amortization calculations
- `Views/` — Razor pages
- `wwwroot/` — CSS, JavaScript, images, and client libraries
- `Dockerfile` — Render and container build
