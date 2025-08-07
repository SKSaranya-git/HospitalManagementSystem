<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Medical Report</title>
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600&family=Playfair+Display:wght@400;500;600&display=swap" rel="stylesheet">
    <style>
        :root {
            --primary-color: #4361ee;
            --secondary-color: #3f37c9;
            --accent-color: #4895ef;
            --light-color: #f8f9fa;
            --dark-color: #212529;
            --success-color: #4cc9f0;
            --warning-color: #f8961e;
            --danger-color: #f94144;
        }
        
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }
        
        body {
            font-family: 'Poppins', sans-serif;
            line-height: 1.7;
            background-color: #f5f7ff;
            color: var(--dark-color);
            padding: 20px;
        }
        
        .report-container {
            max-width: 900px;
            margin: 30px auto;
            padding: 40px;
            background: white;
            border-radius: 15px;
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.08);
            position: relative;
            overflow: hidden;
            transition: transform 0.3s ease;
        }
        
        .report-container:hover {
            transform: translateY(-5px);
        }
        
        .report-container::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 8px;
            background: linear-gradient(90deg, var(--primary-color), var(--accent-color));
        }
        
        .header {
            text-align: center;
            margin-bottom: 30px;
            padding-bottom: 20px;
            border-bottom: 1px solid rgba(0, 0, 0, 0.1);
            position: relative;
        }
        
        .header h1 {
            font-family: 'Playfair Display', serif;
            font-size: 2.5rem;
            color: var(--primary-color);
            margin-bottom: 10px;
            letter-spacing: 1px;
        }
        
        .header h3 {
            font-weight: 500;
            color: var(--secondary-color);
            font-size: 1.2rem;
        }
        
        .patient-info, .report-details {
            margin-bottom: 30px;
            animation: fadeIn 0.6s ease forwards;
        }
        
        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(20px); }
            to { opacity: 1; transform: translateY(0); }
        }
        
        h3 {
            color: var(--primary-color);
            margin-bottom: 15px;
            font-size: 1.4rem;
            font-weight: 600;
            position: relative;
            padding-bottom: 8px;
        }
        
        h3::after {
            content: '';
            position: absolute;
            bottom: 0;
            left: 0;
            width: 60px;
            height: 3px;
            background: linear-gradient(90deg, var(--primary-color), var(--accent-color));
            border-radius: 3px;
        }
        
        table {
            width: 100%;
            border-collapse: separate;
            border-spacing: 0;
            margin-bottom: 25px;
            border-radius: 10px;
            overflow: hidden;
            box-shadow: 0 4px 15px rgba(0, 0, 0, 0.05);
        }
        
        th {
            background: linear-gradient(135deg, var(--primary-color), var(--secondary-color));
            color: white;
            font-weight: 500;
            padding: 15px;
            text-align: left;
        }
        
        td {
            padding: 15px;
            border-bottom: 1px solid rgba(0, 0, 0, 0.05);
            transition: background 0.2s ease;
        }
        
        tr:hover td {
            background: rgba(67, 97, 238, 0.05);
        }
        
        .status-normal {
            color: var(--success-color);
            font-weight: 500;
        }
        
        .status-warning {
            color: var(--warning-color);
            font-weight: 500;
        }
        
        .status-danger {
            color: var(--danger-color);
            font-weight: 500;
        }
        
        .doctor-comments {
            background: rgba(67, 97, 238, 0.03);
            padding: 20px;
            border-radius: 10px;
            border-left: 4px solid var(--accent-color);
            margin: 25px 0;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.02);
        }
        
        .footer {
            margin-top: 40px;
            text-align: right;
        }
        
        .signature {
            display: inline-block;
            margin-top: 30px;
            border-top: 1px solid rgba(0, 0, 0, 0.2);
            padding-top: 15px;
        }
        
        .signature p:first-child {
            font-weight: 600;
            color: var(--primary-color);
            margin-bottom: 5px;
        }
        
        .signature p:last-child {
            font-style: italic;
            color: #666;
        }
        
        .download-btn {
            background: linear-gradient(135deg, var(--primary-color), var(--accent-color));
            color: white;
            border: none;
            padding: 12px 30px;
            font-size: 1rem;
            font-weight: 500;
            border-radius: 50px;
            cursor: pointer;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            box-shadow: 0 4px 15px rgba(67, 97, 238, 0.3);
            transition: all 0.3s ease;
            margin: 20px auto;
            outline: none;
        }
        
        .download-btn:hover {
            transform: translateY(-3px);
            box-shadow: 0 6px 20px rgba(67, 97, 238, 0.4);
        }
        
        .download-btn:active {
            transform: translateY(1px);
        }
        
        .download-btn i {
            margin-right: 8px;
            font-size: 1.1rem;
        }
        
        @media print {
            .download-btn {
                display: none;
            }
            
            body {
                background: none;
                padding: 0;
            }
            
            .report-container {
                box-shadow: none;
                margin: 0;
                padding: 20px;
                border-radius: 0;
            }
        }
        
        /* Loading animation */
        @keyframes spin {
            0% { transform: rotate(0deg); }
            100% { transform: rotate(360deg); }
        }
        
        .loading {
            display: inline-block;
            width: 20px;
            height: 20px;
            border: 3px solid rgba(255, 255, 255, 0.3);
            border-radius: 50%;
            border-top-color: white;
            animation: spin 1s ease-in-out infinite;
            margin-right: 10px;
        }
    </style>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css">
</head>
<body>
    <div class="report-container" id="medicalReport">
        <div class="header">
            <h1>MEDICAL EXAMINATION REPORT</h1>
            <h3>MediCore</h3>
        </div>
        
        <div class="patient-info">
            <h3>Patient Information</h3>
            <table>
                <tr>
                    <th>Patient ID</th>
                    <td>MR-2023-00125</td>
                    <th>Date</th>
                    <td><%= new java.text.SimpleDateFormat("MMMM dd, yyyy").format(new java.util.Date()) %></td>
                </tr>
                <tr>
                    <th>Patient Name</th>
                    <td>John Doe</td>
                    <th>Age/Gender</th>
                    <td>35 / Male</td>
                </tr>
                <tr>
                    <th>Contact No.</th>
                    <td>+1 555-123-4567</td>
                    <th>Blood Group</th>
                    <td>O+</td>
                </tr>
                <tr>
                    <th>Address</th>
                    <td colspan="3">123 Wellness Avenue, Healthville, HV 10001</td>
                </tr>
            </table>
        </div>
        
        <div class="report-details">
            <h3>Medical Test Results</h3>
            <table>
                <tr>
                    <th>Test Name</th>
                    <th>Result</th>
                    <th>Reference Range</th>
                    <th>Status</th>
                </tr>
                <tr>
                    <td>Complete Blood Count (CBC)</td>
                    <td>Normal</td>
                    <td>-</td>
                    <td class="status-normal">Normal</td>
                </tr>
                <tr>
                    <td>Hemoglobin (Hb)</td>
                    <td>14.2 g/dL</td>
                    <td>13.5-17.5 g/dL</td>
                    <td class="status-normal">Normal</td>
                </tr>
                <tr>
                    <td>Blood Glucose (Fasting)</td>
                    <td>92 mg/dL</td>
                    <td>70-100 mg/dL</td>
                    <td class="status-normal">Normal</td>
                </tr>
                <tr>
                    <td>Cholesterol (Total)</td>
                    <td>185 mg/dL</td>
                    <td>&lt; 200 mg/dL</td>
                    <td class="status-normal">Normal</td>
                </tr>
                <tr>
                    <td>Triglycerides</td>
                    <td>150 mg/dL</td>
                    <td>&lt; 150 mg/dL</td>
                    <td class="status-warning">Borderline High</td>
                </tr>
                <tr>
                    <td>Vitamin D</td>
                    <td>28 ng/mL</td>
                    <td>30-100 ng/mL</td>
                    <td class="status-warning">Low</td>
                </tr>
            </table>
            
            <div class="doctor-comments">
                <h3>Doctor's Comments</h3>
                <p>The patient's overall health assessment is good with most parameters within normal ranges. However, there are two areas that require attention:</p>
                <ul style="margin: 10px 0 10px 20px;">
                    <li>Triglyceride levels are slightly elevated, suggesting dietary modifications would be beneficial</li>
                    <li>Vitamin D levels are below optimal range, recommending supplementation</li>
                </ul>
                <p>Recommend follow-up tests in 3 months to monitor these values. No immediate medical intervention is required. Please maintain a balanced diet and regular exercise routine.</p>
            </div>
            
            <div class="footer">
                <div class="signature">
                    <p>Dr. Sarah Johnson, MD</p>
                    <p>Consultant Physician | EliteCare Medical Center</p>
                </div>
            </div>
        </div>
    </div>
    
    <center>
        <button class="download-btn" onclick="downloadAsPDF()">
            <i class="fas fa-file-pdf"></i> Download as PDF
        </button>
    </center>
    
    <!-- Include required libraries for PDF generation -->
    <script src="https://cdnjs.cloudflare.com/ajax/libs/html2pdf.js/0.10.1/html2pdf.bundle.min.js"></script>
    
    <script>
        function downloadAsPDF() {
            const element = document.getElementById('medicalReport');
            const opt = {
                margin: 15,
                filename: 'MedicalReport_<%= new java.text.SimpleDateFormat("yyyyMMdd").format(new java.util.Date()) %>.pdf',
                image: { type: 'jpeg', quality: 1 },
                html2canvas: { 
                    scale: 2,
                    logging: true,
                    useCORS: true,
                    letterRendering: true,
                    allowTaint: true
                },
                jsPDF: { 
                    unit: 'mm', 
                    format: 'a4', 
                    orientation: 'portrait',
                    hotfixes: ["px_scaling"] 
                },
                pagebreak: { mode: ['avoid-all', 'css', 'legacy'] }
            };
            
            // Show loading state
            const btn = document.querySelector('.download-btn');
            const originalHTML = btn.innerHTML;
            btn.innerHTML = '<span class="loading"></span> Generating PDF...';
            btn.disabled = true;
            
            // Generate PDF
            html2pdf().set(opt).from(element).save().then(() => {
                // Restore button
                btn.innerHTML = originalHTML;
                btn.disabled = false;
            }).catch(err => {
                console.error('PDF generation failed:', err);
                btn.innerHTML = '<i class="fas fa-exclamation-triangle"></i> Try Again';
                btn.disabled = false;
            });
        }
    </script>
</body>
</html>