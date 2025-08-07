<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>Google Calendar Embed</title>
    <style>
        body {
            font-family: 'Arial', sans-serif;
            margin: 0;
            padding: 20px;
            background-color: #f5f5f5;
        }
        .container {
            max-width: 1200px;
            margin: 0 auto;
            background-color: white;
            border-radius: 8px;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
            padding: 20px;
        }
        h1 {
            color: #4285F4;
            text-align: center;
            margin-bottom: 20px;
        }
        .calendar-wrapper {
            position: relative;
            padding-bottom: 75%; /* Aspect ratio for responsive calendar */
            height: 0;
            overflow: hidden;
            border-radius: 6px;
            border: 1px solid #e0e0e0;
        }
        .calendar-wrapper iframe {
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
        }
        .calendar-options {
            text-align: center;
            margin: 20px 0;
        }
        .view-toggle {
            display: inline-block;
            margin: 0 10px;
            padding: 8px 15px;
            background-color: #f1f1f1;
            border-radius: 4px;
            color: #555;
            text-decoration: none;
            transition: all 0.3s;
        }
        .view-toggle:hover {
            background-color: #4285F4;
            color: white;
        }
    </style>
</head>
<body>
    <div class="container">
        <h1>Appointment Calendar</h1>
        
        <div class="calendar-options">
            <a href="javascript:changeView('month')" class="view-toggle">Month View</a>
            <a href="javascript:changeView('week')" class="view-toggle">Week View</a>
            <a href="javascript:changeView('day')" class="view-toggle">Day View</a>
            <a href="javascript:changeView('agenda')" class="view-toggle">Agenda View</a>
        </div>
        
        <div class="calendar-wrapper">
            <iframe id="google-calendar" src="https://calendar.google.com/calendar/embed?height=600&wkst=1&bgcolor=%23ffffff&ctz=UTC" frameborder="0" scrolling="no"></iframe>
        </div>
    </div>
    
    <script>
        function changeView(view) {
            const iframe = document.getElementById('google-calendar');
            let src = iframe.src.split('&')[0]; // Get base URL
            
            // Remove existing view parameter if it exists
            if (src.includes('view=')) {
                src = src.split('view=')[0];
            }
            
            // Add the new view parameter
            iframe.src = src + '&mode=' + view;
        }
        
        // Optional: Set timezone to user's local timezone
        document.getElementById('google-calendar').src += '&ctz=' + Intl.DateTimeFormat().resolvedOptions().timeZone;
    </script>
</body>
</html>