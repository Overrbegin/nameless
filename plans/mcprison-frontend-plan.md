# MCPrison-Style Frontend Recreation Plan

## Overview

This plan outlines the modifications needed to transform the existing DefaultRevamp template into a MCPrison/Cobalt-style gaming community website with a dark theme, custom navigation, hero header with server stats, welcome banner, and featured posts grid layout.

## Design Analysis

Based on the reference image, the key design elements are:

### Color Palette
- **Background**: Dark navy/charcoal (#1a1f2e or #1b2838)
- **Card Background**: Slightly lighter dark (#232b3e or #2a3f5f)
- **Primary Accent**: Teal/Cyan (#00b4b4 or #00c8c8)
- **Secondary Accent**: Blue (#2196F3)
- **Text Primary**: White (#ffffff)
- **Text Secondary**: Light gray (#b0b0b0)
- **Success/Online**: Green (#4caf50)

### Typography
- Clean sans-serif font (system fonts or custom gaming font for logo)
- Bold headings
- Readable body text with good contrast

---

## Component Breakdown

### 1. Navigation Bar

**Current State**: Light theme with Semantic UI styling
**Target State**: Dark themed navigation bar with:
- Centered navigation links
- Home icon + Forum, Store (highlighted button), Rules, More+ dropdown
- Dark background (#1a1f2e)

**Files to Modify**:
- `custom/templates/DefaultRevamp/navbar.tpl`
- `custom/templates/DefaultRevamp/css/custom.css`

**Implementation Details**:
```
Navigation Structure:
[Home Icon] [Forum] [Store Button] [Rules] [More+ Dropdown]
```

### 2. Hero Header Section

**Current State**: Simple masthead with site name and server status
**Target State**: Full-width hero with:
- Left side: Player count badge with play button, "CLICK TO COPY IP" text
- Center: Large stylized logo image
- Right side: Discord users count with QR/link icon

**Files to Modify**:
- `custom/templates/DefaultRevamp/navbar.tpl` (masthead section)
- `custom/templates/DefaultRevamp/css/custom.css`

**Data Requirements**:
- Server player count (existing `$SERVER_QUERY` variable)
- Server IP (existing `$CONNECT_WITH` variable)
- Discord member count (new - from Discord widget API)

**Implementation Details**:
```
Layout: Three-column grid
[Player Count + Copy IP] [Logo Image] [Discord Stats + Link]
```

### 3. Welcome Banner

**Current State**: No dedicated welcome section
**Target State**: Full-width banner with:
- Left side: Welcome message, subtitle about joining community
- Center: Login and Register buttons (teal color)
- Right side: STORE button with cart icon

**Files to Modify**:
- `custom/templates/DefaultRevamp/navbar.tpl` or `index.tpl`
- `custom/templates/DefaultRevamp/css/custom.css`

**Implementation Details**:
```
Layout: Flexbox row
[Welcome Text Container] [Login/Register Buttons] [Store Button]
```

### 4. Featured Posts Grid

**Current State**: Vertical card list for news posts
**Target State**: Grid layout with:
- One large featured post (full width top section)
- Two smaller post cards below (50% width each)
- Each card has: Image, title, categories, summary, author avatar, date, read time

**Files to Modify**:
- `custom/templates/DefaultRevamp/index.tpl`
- `custom/templates/DefaultRevamp/css/custom.css`

**Data Requirements**:
- Post featured image (may need to add to news system)
- Post categories/labels
- Post summary/excerpt
- Author avatar, name, date
- Estimated read time (calculated from content length)

**Implementation Details**:
```
Grid Layout:
+------------------------------------------+
|         Large Featured Post              |
|  [Image]            [Title]              |
|                     [Categories]         |
|                     [Summary]            |
|                     [Author | Date | Time]|
+------------------------------------------+
+-------------------+  +-------------------+
|   Smaller Post 1  |  |   Smaller Post 2  |
|   [Image]         |  |   [Image]         |
|   [Title]         |  |   [Title]         |
|   [Category]      |  |   [Category]      |
|   [Summary...]    |  |   [Summary...]    |
+-------------------+  +-------------------+
```

### 5. Footer

**Current State**: Light/inverted footer with three columns
**Target State**: Dark themed footer matching overall design

**Files to Modify**:
- `custom/templates/DefaultRevamp/footer.tpl`
- `custom/templates/DefaultRevamp/css/custom.css`

---

## File-by-File Implementation Guide

### File 1: custom/templates/DefaultRevamp/css/custom.css

Add/modify these sections:

```css
/* === DARK THEME VARIABLES === */
:root {
    --bg-primary: #1a1f2e;
    --bg-secondary: #232b3e;
    --bg-card: #2a3a4f;
    --accent-primary: #00b4b4;
    --accent-secondary: #2196F3;
    --text-primary: #ffffff;
    --text-secondary: #b0b0b0;
    --border-color: rgba(255,255,255,0.1);
}

/* === BODY DARK THEME === */
html, body { background: var(--bg-primary); color: var(--text-primary); }

/* === NAVIGATION DARK THEME === */
/* Dark nav bar, highlighted store button, etc. */

/* === HERO HEADER === */
/* Three-column layout, player count badge, logo, discord stats */

/* === WELCOME BANNER === */
/* Full-width banner with flex layout */

/* === FEATURED POSTS GRID === */
/* CSS Grid for featured post layout */

/* === CARDS DARK THEME === */
/* Card styling with images, hover effects */

/* === FOOTER DARK THEME === */
/* Matching footer styles */
```

### File 2: custom/templates/DefaultRevamp/navbar.tpl

Key modifications:
1. Update navigation menu structure for dark theme
2. Redesign masthead section with three-column layout
3. Add welcome banner section after masthead
4. Include Discord stats fetching logic

### File 3: custom/templates/DefaultRevamp/index.tpl

Key modifications:
1. Restructure news loop for grid layout
2. First post gets large card treatment
3. Remaining posts get smaller card treatment
4. Add image placeholders and read time calculation

### File 4: custom/templates/DefaultRevamp/footer.tpl

Key modifications:
1. Update color scheme to match dark theme
2. Adjust link colors for accessibility

---

## Backend Modifications

### Discord Stats Integration

The Discord widget already exists but we need member count in the header. Options:
1. Modify `DiscordWidget.php` to expose member count
2. Add JavaScript to fetch Discord widget JSON directly
3. Cache Discord API response and pass to template

**Recommended Approach**: JavaScript fetch from Discord widget API:
```javascript
fetch('https://discordapp.com/api/servers/GUILD_ID/widget.json')
    .then(r => r.json())
    .then(data => {
        document.getElementById('discord-count').textContent = data.presence_count;
    });
```

### Featured Image Support

The current news system may not have featured images. Options:
1. Use first image from post content (parse HTML)
2. Add featured image field to post creation
3. Use placeholder images based on category

**Recommended Approach**: Parse first image from post content, fallback to category-based placeholder.

### Read Time Calculation

Add JavaScript or PHP calculation:
```php
$word_count = str_word_count(strip_tags($content));
$read_time = ceil($word_count / 200); // 200 words per minute
```

---

## Responsive Design Considerations

### Breakpoints
- Desktop: 1200px+
- Tablet: 768px - 1199px
- Mobile: < 768px

### Mobile Adaptations
- Navigation collapses to hamburger menu (existing)
- Hero header stacks vertically
- Welcome banner stacks vertically
- Featured posts become single column
- Footer columns stack

---

## Implementation Order

1. **CSS Dark Theme Foundation** - Colors, variables, body/background
2. **Navigation Bar** - Dark theme, store button highlight
3. **Hero Header** - Three-column layout, stats badges
4. **Welcome Banner** - New component with buttons
5. **Featured Posts Grid** - Large + small card layout
6. **Card Styling** - Images, categories, metadata
7. **Footer** - Dark theme matching
8. **JavaScript** - Copy IP, Discord fetch, read time
9. **Responsive Testing** - All breakpoints
10. **Polish** - Hover effects, transitions, fixes

---

## Testing Checklist

- [ ] Dark theme displays correctly across all pages
- [ ] Navigation links work and Store button is highlighted
- [ ] Player count displays dynamically
- [ ] Copy IP functionality works
- [ ] Discord count fetches and displays
- [ ] Welcome banner shows correct login state
- [ ] Featured post grid displays correctly
- [ ] Post images load or show placeholders
- [ ] Categories/labels display correctly
- [ ] Author info and dates display correctly
- [ ] Read time calculates correctly
- [ ] Responsive design works on tablet
- [ ] Responsive design works on mobile
- [ ] Footer matches dark theme
- [ ] All links and buttons are accessible
- [ ] No console errors

---

## Mermaid Diagram: Component Architecture

```mermaid
flowchart TD
    subgraph Header
        NAV[Navigation Bar]
        HERO[Hero Header]
        WELCOME[Welcome Banner]
    end
    
    subgraph Content
        FP[Featured Post Large]
        SP1[Small Post 1]
        SP2[Small Post 2]
    end
    
    subgraph Footer
        FOOT[Footer Section]
    end
    
    NAV --> HERO
    HERO --> WELCOME
    WELCOME --> FP
    FP --> SP1
    FP --> SP2
    SP1 --> FOOT
    SP2 --> FOOT
    
    subgraph Data Sources
        SERVER[Server Query API]
        DISCORD[Discord Widget API]
        NEWS[News/Forum Posts]
    end
    
    SERVER --> HERO
    DISCORD --> HERO
    NEWS --> FP
    NEWS --> SP1
    NEWS --> SP2
```

---

## Risk Assessment

| Risk | Impact | Mitigation |
|------|--------|------------|
| Discord API rate limiting | Medium | Cache results, fallback to static count |
| Missing post images | Low | Category-based placeholder images |
| Semantic UI conflicts | Medium | Use specific CSS selectors, !important where needed |
| Mobile layout breaks | Medium | Thorough responsive testing |
| Browser compatibility | Low | Use standard CSS, test in major browsers |

---

## Next Steps

After plan approval, switch to Code mode to begin implementation starting with:
1. CSS dark theme variables and body styles
2. Navigation bar modifications
3. Hero header redesign

The implementation should be done incrementally, testing each component before moving to the next.
