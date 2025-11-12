<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>Stake VIP Progress Calculator</title>
</head>
<body>
  <h1>Stake VIP Progress Calculator</h1>
  <label for="currentLevel">Current Level:</label>
  <select id="currentLevel">
    <option value="Gold">Gold</option>
    <option value="Platinum I">Platinum I</option>
    <!-- you can add more levels as needed -->
  </select><br>

  <label for="nextTarget">Next Level Requirement (USD):</label>
  <input type="number" id="nextTarget" placeholder="e.g., 250000"><br>

  <label for="currentTarget">Current Level Requirement (USD):</label>
  <input type="number" id="currentTarget" placeholder="e.g., 100000"><br>

  <label for="progressPct">Current Progress % (e.g., 94.43):</label>
  <input type="number" id="progressPct" step="0.01"><br>

  <label>
    <input type="checkbox" id="sportsMultiplier">
    My wagers are sports (3× points)
  </label><br>

  <button id="calcBtn">Calculate</button>

  <h2>Results</h2>
  <div id="results"></div>

  <script>
    document.getElementById('calcBtn').addEventListener('click', function(){
      const nextReq = parseFloat(document.getElementById('nextTarget').value);
      const currReq = parseFloat(document.getElementById('currentTarget').value);
      const pct = parseFloat(document.getElementById('progressPct').value) / 100;
      const sports = document.getElementById('sportsMultiplier').checked;

      const gap = nextReq - currReq;
      const wagered = pct * gap;
      let remaining = gap - wagered;
      if (sports) {
        // since sports count 3× towards progress, adjust effective remaining
        remaining = remaining / 3;
      }

      document.getElementById('results').innerHTML =
        `<p>Wagered so far (towards gap): $${wagered.toFixed(2)}</p>` +
        `<p>Remaining wagering needed: $${remaining.toFixed(2)}</p>` +
        (sports ? `<p>(Adjusted for 3× sports multiplier)</p>` : '');
    });
  </script>
</body>
</html>
