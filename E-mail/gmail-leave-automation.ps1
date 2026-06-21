# Student Details
$Name = "Dheeraj Kumar Sahu"
$Course = "B.Tech"
$Branch = "Computer Science"

# Leave Application Template
$Body = @"
Respected Sir/Madam,

I am Dheeraj Kumar Sahu, a B.Tech student from the Computer Science branch. I request leave from classes due to personal reasons. Kindly grant me leave.

Thank you.

Yours faithfully,
Dheeraj Kumar Sahu
B.Tech - Computer Science
"@

# URL Encode Subject and Body
Add-Type -AssemblyName System.Web

$Subject = [System.Web.HttpUtility]::UrlEncode("Leave Application")
$EncodedBody = [System.Web.HttpUtility]::UrlEncode($Body)

# Gmail Compose URL
$Url = "https://mail.google.com/mail/?view=cm&fs=1&su=$Subject&body=$EncodedBody"

# Open Gmail Compose Window
Start-Process $Url