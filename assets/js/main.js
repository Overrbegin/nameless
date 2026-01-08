/**
 * Main JavaScript File
 * Handles all interactive features for the website
 */

// ============================================================================
// Global Variables
// ============================================================================

const SERVER_IP = 'play.mcprison.com'; // Change this to your actual server IP

// ============================================================================
// Copy Server IP Function
// ============================================================================

function copyIP() {
    // Create a temporary input element
    const tempInput = document.createElement('input');
    tempInput.value = SERVER_IP;
    document.body.appendChild(tempInput);
    
    // Select and copy the text
    tempInput.select();
    tempInput.setSelectionRange(0, 99999); // For mobile devices
    
    try {
        document.execCommand('copy');
        showNotification('Server IP copied to clipboard!', 'success');
    } catch (err) {
        showNotification('Failed to copy IP. Please copy manually: ' + SERVER_IP, 'error');
    }
    
    // Remove the temporary input
    document.body.removeChild(tempInput);
}

// ============================================================================
// Modal Functions
// ============================================================================

function showLogin() {
    closeAllModals();
    const modal = document.getElementById('loginModal');
    if (modal) {
        modal.classList.add('active');
        modal.style.display = 'flex';
        document.body.style.overflow = 'hidden';
    }
}

function showRegister() {
    closeAllModals();
    const modal = document.getElementById('registerModal');
    if (modal) {
        modal.classList.add('active');
        modal.style.display = 'flex';
        document.body.style.overflow = 'hidden';
    }
}

function closeModal(modalId) {
    const modal = document.getElementById(modalId);
    if (modal) {
        modal.classList.remove('active');
        setTimeout(() => {
            modal.style.display = 'none';
        }, 300);
        document.body.style.overflow = 'auto';
    }
}

function closeAllModals() {
    const modals = document.querySelectorAll('.modal');
    modals.forEach(modal => {
        modal.classList.remove('active');
        modal.style.display = 'none';
    });
    document.body.style.overflow = 'auto';
}

// Close modal when clicking outside of it
window.onclick = function(event) {
    if (event.target.classList.contains('modal')) {
        closeAllModals();
    }
}

// Close modal on ESC key
document.addEventListener('keydown', function(event) {
    if (event.key === 'Escape') {
        closeAllModals();
    }
});

// ============================================================================
// Fullscreen Image Toggle
// ============================================================================

function toggleFullscreen(button) {
    const postImage = button.closest('.post-image');
    const img = postImage.querySelector('img');
    
    if (!img) return;
    
    // Create fullscreen overlay
    const overlay = document.createElement('div');
    overlay.style.cssText = `
        position: fixed;
        top: 0;
        left: 0;
        width: 100vw;
        height: 100vh;
        background: rgba(0, 0, 0, 0.95);
        z-index: 9999;
        display: flex;
        align-items: center;
        justify-content: center;
        cursor: zoom-out;
        animation: fadeIn 0.3s ease;
    `;
    
    // Create fullscreen image
    const fullscreenImg = document.createElement('img');
    fullscreenImg.src = img.src;
    fullscreenImg.style.cssText = `
        max-width: 95%;
        max-height: 95%;
        object-fit: contain;
        border-radius: 8px;
        box-shadow: 0 20px 60px rgba(0, 0, 0, 0.8);
    `;
    
    // Create close button
    const closeBtn = document.createElement('button');
    closeBtn.innerHTML = '<i class="fas fa-times"></i>';
    closeBtn.style.cssText = `
        position: absolute;
        top: 20px;
        right: 20px;
        background: rgba(231, 76, 60, 0.9);
        border: none;
        color: white;
        width: 50px;
        height: 50px;
        border-radius: 50%;
        font-size: 1.5rem;
        cursor: pointer;
        transition: all 0.3s ease;
        display: flex;
        align-items: center;
        justify-content: center;
    `;
    
    closeBtn.onmouseover = () => {
        closeBtn.style.background = 'rgba(231, 76, 60, 1)';
        closeBtn.style.transform = 'scale(1.1) rotate(90deg)';
    };
    
    closeBtn.onmouseout = () => {
        closeBtn.style.background = 'rgba(231, 76, 60, 0.9)';
        closeBtn.style.transform = 'scale(1) rotate(0deg)';
    };
    
    // Close on click
    const closeFullscreen = () => {
        overlay.style.animation = 'fadeOut 0.3s ease';
        setTimeout(() => {
            document.body.removeChild(overlay);
            document.body.style.overflow = 'auto';
        }, 300);
    };
    
    overlay.onclick = closeFullscreen;
    closeBtn.onclick = (e) => {
        e.stopPropagation();
        closeFullscreen();
    };
    
    // Append elements
    overlay.appendChild(fullscreenImg);
    overlay.appendChild(closeBtn);
    document.body.appendChild(overlay);
    document.body.style.overflow = 'hidden';
}

// ============================================================================
// Form Handlers
// ============================================================================

function handleLogin(event) {
    event.preventDefault();
    
    const username = document.getElementById('login-username').value;
    const password = document.getElementById('login-password').value;
    const rememberMe = document.getElementById('remember-me').checked;
    
    // Validate inputs
    if (!username || !password) {
        showNotification('Please fill in all fields', 'error');
        return false;
    }
    
    // In a real application, you would send this data to a server
    // For this demo, we'll just show a success message
    showNotification('Login functionality coming soon! This is a demo website.', 'info');
    
    // Simulate successful login (in production, wait for server response)
    setTimeout(() => {
        closeModal('loginModal');
        // You could redirect or update UI here
        console.log('Login attempt:', { username, rememberMe });
    }, 1500);
    
    return false;
}

function handleRegister(event) {
    event.preventDefault();
    
    const username = document.getElementById('register-username').value;
    const email = document.getElementById('register-email').value;
    const password = document.getElementById('register-password').value;
    const passwordConfirm = document.getElementById('register-password-confirm').value;
    const agreeTerms = document.getElementById('agree-terms').checked;
    
    // Validate inputs
    if (!username || !email || !password || !passwordConfirm) {
        showNotification('Please fill in all fields', 'error');
        return false;
    }
    
    if (username.length < 3) {
        showNotification('Username must be at least 3 characters long', 'error');
        return false;
    }
    
    if (password.length < 6) {
        showNotification('Password must be at least 6 characters long', 'error');
        return false;
    }
    
    if (password !== passwordConfirm) {
        showNotification('Passwords do not match', 'error');
        return false;
    }
    
    if (!agreeTerms) {
        showNotification('You must agree to the terms and conditions', 'error');
        return false;
    }
    
    // Validate email format
    const emailRegex = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
    if (!emailRegex.test(email)) {
        showNotification('Please enter a valid email address', 'error');
        return false;
    }
    
    // In a real application, you would send this data to a server
    // For this demo, we'll just show a success message
    showNotification('Registration functionality coming soon! This is a demo website.', 'info');
    
    // Simulate successful registration
    setTimeout(() => {
        closeModal('registerModal');
        // You could redirect or show login modal here
        console.log('Registration attempt:', { username, email });
    }, 1500);
    
    return false;
}

// ============================================================================
// Notification System
// ============================================================================

function showNotification(message, type = 'info') {
    // Remove any existing notifications
    const existingNotification = document.querySelector('.notification');
    if (existingNotification) {
        existingNotification.remove();
    }
    
    // Create notification element
    const notification = document.createElement('div');
    notification.className = `notification notification-${type}`;
    notification.textContent = message;
    
    // Style the notification
    const colors = {
        success: '#2ecc71',
        error: '#e74c3c',
        warning: '#f39c12',
        info: '#3498db'
    };
    
    notification.style.cssText = `
        position: fixed;
        top: 20px;
        right: 20px;
        background: ${colors[type] || colors.info};
        color: white;
        padding: 1rem 1.5rem;
        border-radius: 8px;
        box-shadow: 0 8px 16px rgba(0, 0, 0, 0.3);
        z-index: 10000;
        animation: slideInRight 0.3s ease, slideOutRight 0.3s ease 2.7s;
        max-width: 350px;
        font-weight: 500;
    `;
    
    // Add to page
    document.body.appendChild(notification);
    
    // Remove after 3 seconds
    setTimeout(() => {
        if (notification.parentNode) {
            notification.remove();
        }
    }, 3000);
}

// ============================================================================
// Smooth Scrolling for Anchor Links
// ============================================================================

document.addEventListener('DOMContentLoaded', function() {
    // Smooth scroll for all anchor links
    const anchorLinks = document.querySelectorAll('a[href^="#"]');
    
    anchorLinks.forEach(link => {
        link.addEventListener('click', function(e) {
            const href = this.getAttribute('href');
            
            // Skip if it's just "#" or if it's calling a function
            if (href === '#' || this.getAttribute('onclick')) {
                return;
            }
            
            e.preventDefault();
            
            const target = document.querySelector(href);
            if (target) {
                target.scrollIntoView({
                    behavior: 'smooth',
                    block: 'start'
                });
            }
        });
    });
    
    // Active navigation highlighting
    highlightActiveNav();
    window.addEventListener('scroll', highlightActiveNav);
});

// ============================================================================
// Navigation Active State
// ============================================================================

function highlightActiveNav() {
    const sections = document.querySelectorAll('section[id]');
    const navLinks = document.querySelectorAll('.nav-link');
    
    let currentSection = '';
    
    sections.forEach(section => {
        const sectionTop = section.offsetTop;
        const sectionHeight = section.clientHeight;
        
        if (window.pageYOffset >= sectionTop - 100) {
            currentSection = section.getAttribute('id');
        }
    });
    
    navLinks.forEach(link => {
        const href = link.getAttribute('href');
        if (href && href.includes('#' + currentSection)) {
            link.parentElement.classList.add('active');
        } else if (currentSection === '' && href === 'index.html') {
            link.parentElement.classList.add('active');
        } else {
            link.parentElement.classList.remove('active');
        }
    });
}

// ============================================================================
// Animations on Scroll
// ============================================================================

const observerOptions = {
    threshold: 0.1,
    rootMargin: '0px 0px -50px 0px'
};

const observer = new IntersectionObserver(function(entries) {
    entries.forEach(entry => {
        if (entry.isIntersecting) {
            entry.target.style.animation = 'fadeInUp 0.6s ease forwards';
            observer.unobserve(entry.target);
        }
    });
}, observerOptions);

document.addEventListener('DOMContentLoaded', function() {
    // Observe all posts and widgets
    const animatedElements = document.querySelectorAll('.post, .widget, .welcome-box');
    animatedElements.forEach(el => {
        el.style.opacity = '0';
        observer.observe(el);
    });
});

// ============================================================================
// Add CSS Animations Dynamically
// ============================================================================

const style = document.createElement('style');
style.textContent = `
    @keyframes fadeIn {
        from { opacity: 0; }
        to { opacity: 1; }
    }
    
    @keyframes fadeOut {
        from { opacity: 1; }
        to { opacity: 0; }
    }
    
    @keyframes slideInRight {
        from {
            transform: translateX(100%);
            opacity: 0;
        }
        to {
            transform: translateX(0);
            opacity: 1;
        }
    }
    
    @keyframes slideOutRight {
        from {
            transform: translateX(0);
            opacity: 1;
        }
        to {
            transform: translateX(100%);
            opacity: 0;
        }
    }
    
    @keyframes fadeInUp {
        from {
            opacity: 0;
            transform: translateY(30px);
        }
        to {
            opacity: 1;
            transform: translateY(0);
        }
    }
`;
document.head.appendChild(style);

// ============================================================================
// Console Welcome Message
// ============================================================================

console.log('%c🎮 Welcome to MCPrison! 🎮', 'color: #00d4ff; font-size: 20px; font-weight: bold;');
console.log('%cWebsite built from scratch - No 3rd party installation required!', 'color: #3498db; font-size: 14px;');
console.log('%cReady to use on XAMPP or any web server.', 'color: #2ecc71; font-size: 14px;');

// ============================================================================
// Utility Functions
// ============================================================================

// Debounce function for performance
function debounce(func, wait) {
    let timeout;
    return function executedFunction(...args) {
        const later = () => {
            clearTimeout(timeout);
            func(...args);
        };
        clearTimeout(timeout);
        timeout = setTimeout(later, wait);
    };
}

// Optimized scroll event listener
const debouncedHighlight = debounce(highlightActiveNav, 100);
window.removeEventListener('scroll', highlightActiveNav);
window.addEventListener('scroll', debouncedHighlight);

// ============================================================================
// Loading Complete
// ============================================================================

window.addEventListener('load', function() {
    console.log('%c✓ All resources loaded successfully!', 'color: #2ecc71; font-weight: bold;');
});
