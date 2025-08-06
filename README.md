# PowerShell-simple-TCP-Port-Scan
This is a basic PowerShell script for scanning ports by completing a TCP connection.

The syntax for use is:

simplyport.ps1 -ip IP -port PORT(s)

There are two flags:

- ip: Used to specify the IP address to be scanned for TCP ports

- port: Used to identify which ports or range of ports will be scanned. For example, -port 400-405 will scan ports 400 to 405, or -port 400,405 will scan ports 400 and 405.