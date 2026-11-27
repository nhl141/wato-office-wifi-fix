# Watonomous PSE5353 Slow Wifi Fix

## TLDR Installation steps
### Windows
1. Open powershell as administrator
2. Clone this repo 
3. run `run.ps1` 
### Linux
1. Open bash shell
2. Clone this repo
3. run `run.sh`

NOTE: This requires nmcli; most linux distros have this by default

## Background
The reason why the wifi is slow, especially during peak hours of the day, 
is because the office room defaults to 2.4GHz frequency access points. This frequency only has 3 network channels,
thus its bandwidth dramatically drops as many people share it across the floor. 

This repo's solution is to make your computer's network manager prefer 5GHz band access points by default. 
5GHz have many more channels, and won't be congested due to many people.

 
