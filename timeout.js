const params = new URLSearchParams(window.location.search);
const message = params.get("message") || "Time's up. Get back to what matters.";
document.getElementById("message").textContent = message;
