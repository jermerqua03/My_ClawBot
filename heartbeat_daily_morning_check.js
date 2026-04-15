const { exec } = require('child_process');

async function dailyMorningCheck() {
  // Get weather in Kirkland
  const weatherResponse = await fetch('https://wttr.in/Kirkland?format=3');
  const weather = await weatherResponse.text();

  // Get urgent emails (last 24h with "urgent" in subject or body)
  const urgentEmailCommand = 'gog gmail search "newer_than:1d urgent" --max=5';
  const urgentEmails = await execCommand(urgentEmailCommand);

  // Get today's calendar events
  const today = new Date().toISOString().split('T')[0];
  const calendarCommand = `gog calendar events primary --from ${today}T00:00:00-07:00 --to ${today}T23:59:59-07:00 --max=10`;
  const calendarEvents = await execCommand(calendarCommand);

  // Compose summary
  const summary = `Daily Morning Summary:\nWeather in Kirkland: ${weather}\n\nUrgent Emails (last 24h):\n${urgentEmails}\n\nToday's Calendar Events:\n${calendarEvents}`;

  // Send summary - here just output to console for now
  console.log(summary);
}

function execCommand(cmd) {
  return new Promise((resolve, reject) => {
    exec(cmd, (error, stdout, stderr) => {
      if (error) reject(`Error: ${error.message}`);
      else if (stderr) reject(`Stderr: ${stderr}`);
      else resolve(stdout.trim());
    });
  });
}

module.exports = dailyMorningCheck;
