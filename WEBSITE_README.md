# Standalone MCPrison Website

A complete, standalone website built from scratch without requiring any 3rd party software installation. Ready to use on XAMPP or any web server.

![Website Preview](assets/images/logo.png)

## Overview

This is a fully custom-built website designed to replace the NamelessMC installation. It's a static website with dynamic features powered by vanilla JavaScript - no frameworks, no dependencies, just pure HTML, CSS, and JavaScript.

## Features

### ✨ Core Features

- **Fully Responsive Design** - Works perfectly on desktop, tablet, and mobile devices
- **Modern UI/UX** - Clean, professional design with smooth animations
- **No Dependencies** - Pure HTML, CSS, and JavaScript (uses only Font Awesome CDN for icons)
- **Easy Customization** - Well-organized code structure for easy modifications
- **XAMPP Ready** - Drop it in and go - no installation or configuration required

### 🎯 Page Sections

1. **Navigation Bar**
   - Sticky navigation with dropdown menus
   - Smooth scrolling to sections
   - Active state highlighting

2. **Hero Section**
   - Server IP display with one-click copy functionality
   - Player count display
   - Discord integration widget
   - Animated logo

3. **Welcome Section**
   - Login and Register modals
   - Form validation
   - User-friendly authentication UI

4. **Posts & News**
   - Featured post section
   - Post grid layout
   - Category badges (Updates, News, Gameplay)
   - Author information
   - Read time indicators
   - Fullscreen image viewer

5. **Sidebar Widgets**
   - Store widget with call-to-action
   - Server statistics display
   - Discord join widget

6. **Footer**
   - About section
   - Quick links
   - Social media integration
   - Copyright information

### 🚀 Interactive Features

- **Copy Server IP** - Click to copy server IP to clipboard
- **Modal System** - Login and registration forms with validation
- **Fullscreen Images** - Click to expand post images
- **Smooth Animations** - Fade-in effects on scroll
- **Notification System** - Toast notifications for user feedback
- **Form Validation** - Client-side validation with helpful error messages

## Installation on XAMPP

### Method 1: Quick Install (Recommended)

1. Download and install [XAMPP](https://www.apachefriends.org/)
2. Copy all files from this website to `C:\xampp\htdocs\yoursite\` (Windows) or `/opt/lampp/htdocs/yoursite/` (Linux)
3. Start Apache in XAMPP Control Panel
4. Open your browser and visit `http://localhost/yoursite/`

That's it! No database setup, no configuration files, no installation wizards.

### Method 2: Custom Domain Setup

1. Follow steps 1-3 from Method 1
2. Edit `C:\xampp\apache\conf\extra\httpd-vhosts.conf`
3. Add a virtual host:
```apache
<VirtualHost *:80>
    DocumentRoot "C:/xampp/htdocs/yoursite"
    ServerName myminecraftsite.local
</VirtualHost>
```
4. Edit your hosts file (`C:\Windows\System32\drivers\etc\hosts`) and add:
```
127.0.0.1 myminecraftsite.local
```
5. Restart Apache and visit `http://myminecraftsite.local/`

## File Structure

```
website/
├── index.html              # Main homepage
├── assets/
│   ├── css/
│   │   └── style.css      # All styles
│   ├── js/
│   │   └── main.js        # All JavaScript functionality
│   └── images/            # Image assets
│       ├── logo.png
│       ├── placeholder.jpg
│       ├── default-avatar.png
│       ├── cobalt-icon.png
│       ├── author-avatar.png
│       ├── featured-post.jpg
│       ├── post-1.jpg
│       ├── post-2.jpg
│       └── README.md
└── WEBSITE_README.md      # This file
```

## Customization Guide

### Changing Server IP

Edit [`assets/js/main.js`](assets/js/main.js:19):
```javascript
const SERVER_IP = 'play.mcprison.com'; // Change this to your server IP
```

### Changing Colors

Edit [`assets/css/style.css`](assets/css/style.css:14) in the `:root` section:
```css
:root {
    --primary-color: #1e3a5f;      /* Main blue color */
    --secondary-color: #3498db;    /* Light blue */
    --accent-color: #00d4ff;       /* Bright cyan */
    /* ... more colors ... */
}
```

### Adding Your Logo

1. Replace [`assets/images/logo.png`](assets/images/logo.png) with your logo
2. Recommended size: 500x200px with transparent background
3. The logo will automatically appear on the homepage

### Replacing Placeholder Images

Replace the following files in [`assets/images/`](assets/images/):
- `featured-post.jpg` - Main featured post image (800x400px)
- `post-1.jpg` - Post card image 1 (800x400px)
- `post-2.jpg` - Post card image 2 (800x400px)
- `author-avatar.png` - Author avatar (100x100px)
- `cobalt-icon.png` - Welcome section icon (100x100px)

### Modifying Content

All content is in [`index.html`](index.html). Simply edit the text between the HTML tags:

```html
<!-- Example: Changing server statistics -->
<div class="stat-item">
    <span class="stat-label">Total Players:</span>
    <span class="stat-value">34,075</span> <!-- Edit this number -->
</div>
```

### Adding New Posts

Copy the post HTML structure in [`index.html`](index.html:201) and modify:

```html
<article class="post card-post">
    <div class="post-image">
        <img src="assets/images/your-new-post.jpg" alt="Your Post Title">
    </div>
    <div class="post-content">
        <h3 class="post-title">Your Post Title</h3>
        <div class="post-badges">
            <span class="badge badge-updates">Updates</span>
        </div>
        <p class="post-excerpt">Your post description...</p>
        <!-- ... rest of post structure ... -->
    </div>
</article>
```

### Styling New Badge Types

Add new badge styles in [`assets/css/style.css`](assets/css/style.css:371):

```css
.badge-yourtype {
    background: linear-gradient(135deg, #yourcolor1, #yourcolor2);
    color: white;
}
```

## Browser Compatibility

- ✅ Chrome 90+
- ✅ Firefox 88+
- ✅ Safari 14+
- ✅ Edge 90+
- ✅ Opera 76+

## Performance

- **Lightweight** - Total page weight: ~100KB (excluding images)
- **Fast Loading** - No framework overhead
- **SEO Friendly** - Semantic HTML structure
- **Mobile Optimized** - Responsive from 320px to 4K screens

## Adding Backend Functionality

This is currently a frontend-only website. To add backend features:

### Option 1: PHP Backend

Create [`api/login.php`](api/login.php):
```php
<?php
header('Content-Type: application/json');

// Get POST data
$data = json_decode(file_get_contents('php://input'), true);

// Add your authentication logic here
// Example: Check against database

echo json_encode(['success' => true, 'message' => 'Logged in!']);
?>
```

Update [`assets/js/main.js`](assets/js/main.js:210) to call your API:
```javascript
function handleLogin(event) {
    event.preventDefault();
    
    fetch('api/login.php', {
        method: 'POST',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify({
            username: document.getElementById('login-username').value,
            password: document.getElementById('login-password').value
        })
    })
    .then(response => response.json())
    .then(data => {
        if (data.success) {
            showNotification(data.message, 'success');
            closeModal('loginModal');
        }
    });
    
    return false;
}
```

### Option 2: Node.js Backend

See the Express.js documentation for setting up a backend API.

## Troubleshooting

### Images Not Loading

- Check that the `assets/images/` directory exists
- Verify image filenames match those in [`index.html`](index.html)
- Ensure file permissions allow reading (755 for directories, 644 for files)

### JavaScript Not Working

- Open browser console (F12) to check for errors
- Ensure [`assets/js/main.js`](assets/js/main.js) is loading correctly
- Check that you're not using `file://` protocol (use a web server)

### Styles Not Applied

- Clear browser cache (Ctrl+F5 or Cmd+Shift+R)
- Check that [`assets/css/style.css`](assets/css/style.css) path is correct
- Verify no CSS syntax errors in the stylesheet

### Copy IP Not Working

- This feature requires HTTPS or localhost
- Modern browsers block clipboard access on insecure connections
- On localhost it will work without HTTPS

## Security Considerations

Since this is a frontend-only website:

- ⚠️ **Never store sensitive data in JavaScript**
- ⚠️ **Always validate user input on the server-side**
- ⚠️ **Use HTTPS in production**
- ⚠️ **Implement proper authentication on the backend**
- ⚠️ **Sanitize all user-generated content**

## Support & Customization

Need help customizing or have questions?

1. Check the inline comments in the code
2. Review the browser console for JavaScript errors
3. Validate your HTML at https://validator.w3.org/
4. Check CSS syntax at https://jigsaw.w3.org/css-validator/

## License

This website template is provided as-is for use with your Minecraft server. Feel free to modify and customize it to your needs.

## Credits

- **Font Awesome** - Icons (CDN)
- **Google Fonts** - Roboto font family
- **Built with** - Pure HTML, CSS, and JavaScript

---

**Built from scratch - No 3rd party installation required!**

Ready to use on XAMPP or any web server. Just drop it in and go! 🚀
