module.exports = {
    // Group configuration
    targetGroup: "Bottest",
    
    // Welcome messages in Arabic and French
    welcomeMessages: [
        "مرحباً! أهلاً وسهلاً بك في مجموعة Bottest 🚀",
        "Bienvenue dans le groupe Bottest! 🚀",
        "نتمنى لك وقتاً مفيداً في المجموعة 📖",
        "Nous espérons que vous passerez un temps utile dans le groupe 📖"
    ],
    
    // File sending configuration
    files: {
        folder: './files/',
        delayBetweenFiles: 2000, // 2 seconds between files
        maxFileSize: 16 * 1024 * 1024 // 16MB limit
    },
    
    // Bot behavior
    bot: {
        autoRestart: true,
        restartDelay: 5000, // 5 seconds
        logLevel: 'info' // 'debug', 'info', 'warn', 'error'
    }
}; 