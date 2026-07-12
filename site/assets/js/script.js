const banner = document.getElementById("security-banner");

if (window.isSecureContext && location.protocol === "https:") {
    banner.textContent = "🔒 Secure connection (HTTPS / TLS)";
    banner.className = "secure";
} else {
    banner.textContent = "⚠️ Insecure connection (HTTP)";
    banner.className = "insecure";
}
