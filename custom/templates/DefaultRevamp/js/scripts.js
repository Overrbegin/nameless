/**
 * MCPrison/Cobalt Dark Theme Scripts
 * Enhanced version for NamelessMC
 */

// Fix footer positioning
function fixFooter() {
    var footerHeight = $("#footer").outerHeight() + "px";
    var wrapperHeight = "calc(100vh - " + footerHeight + ")";
    $("#wrapper").css({'min-height': wrapperHeight});
}

$(document).ready(fixFooter);
$(window).resize(fixFooter);

// Copy to clipboard functionality
function copy(selector) {
    var el = document.querySelector(selector);
    if (el) {
        var text = el.textContent || el.innerText || el.value;
        copyToClipboard(text.trim());
    }
}

function copyToClipboard(text) {
    if (navigator.clipboard && navigator.clipboard.writeText) {
        navigator.clipboard.writeText(text).then(function() {
            showCopiedNotification(text);
        }).catch(function() {
            fallbackCopy(text);
        });
    } else {
        fallbackCopy(text);
    }
}

function fallbackCopy(text) {
    var textArea = document.createElement('textarea');
    textArea.value = text;
    textArea.style.position = 'fixed';
    textArea.style.left = '-9999px';
    textArea.style.top = '0';
    document.body.appendChild(textArea);
    textArea.focus();
    textArea.select();
    try {
        document.execCommand('copy');
        showCopiedNotification(text);
    } catch (err) {
        console.error('Copy failed:', err);
        toastr.error('Failed to copy to clipboard');
    }
    document.body.removeChild(textArea);
}

function showCopiedNotification(text) {
    if (typeof toastr !== 'undefined') {
        var message = typeof copied !== 'undefined' ? copied : 'Copied!';
        toastr.success(message + '<br><small>' + text + '</small>');
    }
}

// Initialize on document ready
$(document).ready(function() {
    
    // Smooth scroll for anchor links
    $('a[href^="#"]').on('click', function(e) {
        var target = $(this.getAttribute('href'));
        if (target.length) {
            e.preventDefault();
            $('html, body').animate({
                scrollTop: target.offset().top - 80
            }, 500);
        }
    });
    
    // Add hover effects to post cards
    $('.post-card-large, .post-card-small').hover(
        function() {
            $(this).addClass('hovered');
        },
        function() {
            $(this).removeClass('hovered');
        }
    );
    
    // Lazy load images with fade-in effect
    $('img').on('load', function() {
        $(this).addClass('loaded');
    }).each(function() {
        if (this.complete) {
            $(this).addClass('loaded');
        }
    });
    
    // Initialize tooltips for new elements
    if ($.fn.popup) {
        $('[data-tooltip]').popup({
            variation: 'mini inverted',
            position: 'bottom center'
        });
    }
    
    // Player count click handler
    $('.player-count .play-btn, .player-count .count-label').on('click', function(e) {
        e.preventDefault();
        copy('#ip');
    });
    
    // Welcome banner animation on scroll
    var welcomeBanner = $('.welcome-banner');
    if (welcomeBanner.length) {
        $(window).on('scroll', function() {
            var scrollTop = $(window).scrollTop();
            var bannerTop = welcomeBanner.offset().top;
            if (scrollTop > bannerTop - $(window).height() + 100) {
                welcomeBanner.addClass('visible');
            }
        });
        // Trigger initial check
        $(window).trigger('scroll');
    }
    
    // Add loading state to buttons on click
    $('.ui.button').on('click', function() {
        var $btn = $(this);
        if ($btn.hasClass('loading') || $btn.hasClass('disabled')) return;
        
        // Don't add loading state to navigation buttons
        if ($btn.closest('.menu').length || $btn.closest('.welcome-banner').length) return;
        
        // Add loading class temporarily for form submissions
        if ($btn.closest('form').length) {
            $btn.addClass('loading');
        }
    });
    
    // Auto-hide flash messages
    setTimeout(function() {
        $('.ui.message:not(.permanent)').transition('fade');
    }, 5000);
    
    // Mobile menu enhancements
    $('.toc.item').on('click', function() {
        $('#toc').sidebar('toggle');
    });
    
    // Dark theme scrollbar enhancement
    $('html').addClass('dark-theme');
    
    // Image placeholder error handling
    $('img').on('error', function() {
        var $img = $(this);
        if (!$img.hasClass('error-handled')) {
            $img.addClass('error-handled');
            // Replace with placeholder
            if ($img.closest('.post-image').length) {
                $img.replaceWith('<div class="post-image-placeholder"><i class="image outline icon"></i></div>');
            }
        }
    });
    
    // Featured post image extraction (extract first image from content if available)
    $('.post-card-large .post-image-placeholder, .post-card-small .post-image-placeholder').each(function() {
        var $placeholder = $(this);
        var $card = $placeholder.closest('.post-card-large, .post-card-small');
        
        // Try to find an image in the original content (hidden legacy cards)
        var postTitle = $card.find('.post-title a').text();
        var $legacyCard = $('#news-post').filter(function() {
            return $(this).find('.header a').text() === postTitle;
        });
        
        if ($legacyCard.length) {
            var $contentImg = $legacyCard.find('.description img').first();
            if ($contentImg.length) {
                $placeholder.replaceWith('<img src="' + $contentImg.attr('src') + '" alt="' + postTitle + '">');
            }
        }
    });
    
});

// Expose functions globally
window.copy = copy;
window.copyToClipboard = copyToClipboard;
