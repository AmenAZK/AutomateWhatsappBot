# 🤖 AutomateWhatsappBot

A powerful WhatsApp bot that automatically sends welcome messages and files to new group members. Perfect for educational groups, communities, and organizations.

## ✨ Features

- 🤖 **Automatic Welcome Messages** - Sends personalized welcome messages in multiple languages
- 📁 **File Distribution** - Automatically sends files from a designated folder to new members
- 🎯 **Group-Specific** - Works with any WhatsApp group you specify
- 🔄 **Auto-Restart** - Automatically reconnects if disconnected
- 📱 **Easy Setup** - Simple QR code authentication
- 🌍 **Multi-Language Support** - Arabic, French, and English welcome messages

## 🚀 Quick Start

### Prerequisites
- Node.js (v14 or higher)
- WhatsApp account
- Windows/Linux/macOS

### Installation

1. **Clone the repository**
```bash
git clone https://github.com/AmenAZK/AutomateWhatsappBot.git
cd AutomateWhatsappBot
```

2. **Install dependencies**
```bash
npm install
```

3. **Add your files**
Place the files you want to send to new members in the `files/` folder:
```
files/
├── welcome.pdf
├── course-materials.pdf
├── introduction.jpg
└── other-files/
```

4. **Configure the bot**
Edit `config.js` to customize:
- Target group name
- Welcome messages
- File settings

5. **Run the bot**
```bash
npm start
```

6. **Authenticate**
- Scan the QR code with your WhatsApp
- Add the bot to your group as admin

## 📁 Project Structure

```
AutomateWhatsappBot/
├── files/                 # Files to send to new members
├── config.js             # Bot configuration
├── index.js              # Main bot file
├── working-bot.js        # Simple working version
├── simple-bot.js         # Alternative version
├── package.json          # Dependencies
├── README.md            # This file
└── scripts/
    ├── start-bot.bat    # Windows startup script
    ├── big-terminal.bat # Large terminal window
    └── run-bot.bat      # Quick start script
```

## ⚙️ Configuration

### Basic Configuration (`config.js`)
```javascript
module.exports = {
    targetGroup: "Your Group Name",
    welcomeMessages: [
        "Welcome to our group! 🎉",
        "Bienvenue dans notre groupe! 🎉"
    ],
    files: {
        folder: './files/',
        delayBetweenFiles: 2000
    }
};
```

### Supported File Types
- 📄 PDF files (.pdf)
- 🖼️ Images (.jpg, .jpeg, .png, .gif)
- 🎥 Videos (.mp4)
- 🎵 Audio (.mp3)
- 📝 Text files (.txt)
- 📋 Documents (.doc, .docx)

## 🎯 Usage Examples

### Educational Groups
- Send course materials to new students
- Welcome messages in multiple languages
- Automatic file distribution

### Business Communities
- Welcome new team members
- Send onboarding documents
- Company guidelines and policies

### Social Groups
- Welcome new members
- Share group rules and guidelines
- Community resources

## 🔧 Advanced Features

### Custom Welcome Messages
Add personalized messages in `config.js`:
```javascript
welcomeMessages: [
    "مرحباً! أهلاً وسهلاً بك في مجموعة دروس التجويد 🕌",
    "Bienvenue dans le groupe Cours de Tajwīd! 🕌",
    "Welcome to our Tajwīd learning group! 🕌"
]
```

### File Management
- Automatic file size checking (16MB limit)
- Sequential file sending with delays
- Error handling for failed uploads

### Auto-Restart
The bot automatically restarts if disconnected, ensuring 24/7 operation.

## 🛠️ Troubleshooting

### Common Issues

**QR Code Not Scanning**
- Ensure WhatsApp is updated
- Check internet connection
- Try scanning quickly (QR expires in 20 seconds)

**Bot Not Detecting New Members**
- Make sure bot is admin in the group
- Verify group name matches configuration
- Check bot permissions

**Files Not Sending**
- Verify files are in the `files/` folder
- Check file size (max 16MB)
- Ensure supported file format

### Quick Fixes
```bash
# Clean authentication and restart
Remove-Item -Path ".wwebjs_auth" -Recurse -Force
Remove-Item -Path "auth" -Recurse -Force
npm start
```

## 📱 Supported Platforms

- ✅ Windows
- ✅ macOS
- ✅ Linux
- ✅ Raspberry Pi

## 🤝 Contributing

Contributions are welcome! Please feel free to submit a Pull Request.

### Development Setup
1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Test thoroughly
5. Submit a pull request

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## 🙏 Acknowledgments

- Built with [whatsapp-web.js](https://github.com/pedroslopez/whatsapp-web.js)
- QR code generation with [qrcode-terminal](https://github.com/gtanner/qrcode-terminal)

## 📞 Support

If you encounter any issues or have questions:
- Create an issue on GitHub
- Check the troubleshooting section
- Review the configuration options

---

**Made with ❤️ for the WhatsApp community** 