# Lab 6 - ASP.NET Core MVC Chart Implementation

## Project Overview

This project demonstrates creating charts using ASP.NET Core MVC with Chart.js library. The application displays sample data in both bar chart and pie chart formats without requiring a database connection.

## Implementation Summary

### Controllers

1. **ClassSummaryController.cs**
   - `ShowChart()` - Returns the bar chart view
   - `GetClassSummary()` - Returns sample data for the bar chart via AJAX

2. **ProgrammeSummaryController.cs**
   - `ShowPieChart()` - Returns the pie chart view
   - `GetProgrammeSummary()` - Returns sample data for the pie chart via AJAX

### Views

1. **ShowChart.cshtml** (ClassSummary folder)
   - Displays a bar chart showing student count by programme
   - Uses Chart.js from CDN
   - Implements AJAX call to fetch data on button click
   - Colors: red, blue, yellow, green

2. **ShowPieChart.cshtml** (ProgrammeSummary folder)
   - Displays a pie chart showing student distribution by programme
   - Uses Chart.js from CDN
   - Implements AJAX call to fetch data on button click
   - Vibrant pie colors with legend

### Sample Data

Both charts display the same sample data:
- Computer Science: 30 students
- Information Technology: 25 students
- Software Engineering: 20 students

## How to Run

1. Open the project in Visual Studio
2. Press F5 or click "Run"
3. Navigate to the charts:
   - **Bar Chart:** `/ClassSummary/ShowChart`
   - **Pie Chart:** `/ProgrammeSummary/ShowPieChart`
4. Click "Show Graph" button to display the chart

## Technologies Used

- ASP.NET Core MVC (.NET 10)
- Chart.js (from CDN)
- jQuery (from project libraries)
- HTML5 Canvas

## Project Structure

```
Lab 6/
??? Controllers/
?   ??? ClassSummaryController.cs (Bar chart)
?   ??? ProgrammeSummaryController.cs (Pie chart)
?   ??? HomeController.cs
??? Views/
?   ??? ClassSummary/
?   ?   ??? ShowChart.cshtml
?   ??? ProgrammeSummary/
?   ?   ??? ShowPieChart.cshtml
?   ??? Home/
?   ??? Shared/
?   ?   ??? _Layout.cshtml
??? Program.cs
??? appsettings.json
??? Lab 6.csproj
```

## Notes

- No database setup required - the project uses sample data
- Chart data is fetched via AJAX POST requests
- Responsive design using Chart.js responsive options
- Error handling included for failed AJAX requests
