<div class="ui vertical inverted sidebar menu left" id="toc">
  <div class="item">
    <h3>{$SITE_NAME}</h3>
  </div>
  {foreach from=$NAV_LINKS key=name item=item}
    {if isset($item.items)}
      <div class="ui pointing dropdown link item">
        <span class="text">{$item.icon} {$item.title}</span> <i class="dropdown icon"></i>
        <div class="menu">
          <div class="header">{$item.title}</div>
          {foreach from=$item.items item=dropdown}
            <a class="item" href="{$dropdown.link}" target="{$dropdown.target}">{$dropdown.icon} {$dropdown.title}</a>
          {/foreach}
        </div>
      </div>
    {else}
      <a class="item{if isset($item.active)} active{/if}{if $item.title|lower == 'store'} store-btn{/if}" href="{$item.link}" target="{$item.target}">{$item.icon} {$item.title}</a>
    {/if}
  {/foreach}
</div>

<div class="pusher">
  <div id="wrapper">
  
    <div class="ui secondary small menu" id="navbar">
      <div class="ui container">
        {foreach from=$NAV_LINKS key=name item=item}
          {if isset($item.items)}
            <div class="ui pointing dropdown link item">
              <span class="text">{$item.icon} {$item.title}</span> <i class="dropdown icon"></i>
              <div class="menu">
                <div class="header">{$item.title}</div>
                {foreach from=$item.items item=dropdown}
                  {if isset($dropdown.separator)}
                    <div class="divider"></div>
                  {else}
                    <a class="item" href="{$dropdown.link}" target="{$dropdown.target}">{$dropdown.icon} {$dropdown.title}</a>
                  {/if}
                {/foreach}
              </div>
            </div>
          {elseif $item.title|lower == 'store'}
            <a class="item store-btn{if isset($item.active)} active{/if}" href="{$item.link}" target="{$item.target}">{$item.icon} {$item.title}</a>
          {else}
            <a class="item{if isset($item.active)} active{/if}" href="{$item.link}" target="{$item.target}">{$item.icon} {$item.title}</a>
          {/if}
        {/foreach}
        <a class="toc item">
          <i class="sidebar icon"></i>
        </a>
        <div class="right menu">
          {foreach from=$USER_SECTION key=name item=item}
            {if isset($item.items)}
              {if ($name == "account")}
                <a class="ui medium image label" data-toggle="popup" data-position="bottom right" id="button-{$name}">{$item.icon} {$item.title}</a>
              {else}
                <a class="ui small default icon button" data-toggle="popup" data-position="bottom right" id="button-{$name}">{$item.icon}</a>
              {/if}
              <div class="ui wide basic popup">
                <h4 class="ui header">{$item.title}</h4>
                <div class="ui relaxed link list" id="list-{$name}">
                  {foreach from=$item.items item=dropdown}
                    {if isset($dropdown.separator)}
                      <div class="ui divider"></div>
                    {else}
                      <a class="item" href="{$dropdown.link}" target="{$dropdown.target}">{$dropdown.icon} {$dropdown.title}</a>
                    {/if}
                  {/foreach}
                </div>
                {if !empty($item.meta)}
                  <div class="ui link list">
                    <div class="ui divider"></div>
                    <a class="item" href="{$item.link}">{$item.meta}</a>
                  </div>
                {/if}
              </div>
            {else}
              {if ($name == "panel")}
                <a class="ui small primary icon button" href="{$item.link}" target="{$item.target}">{$item.icon}</a>
              {elseif ($name == "register")}
                <a class="ui small primary button" href="{$item.link}" target="{$item.target}">{$item.title}</a>
              {else}
                <a class="ui small default button" href="{$item.link}" target="{$item.target}">{$item.title}</a>
              {/if}
            {/if}
          {/foreach}
        </div>
      </div>
    </div>

    <div class="ui masthead"{if isset($BANNER_IMAGE)} style="background-image:url('{$BANNER_IMAGE}')"{/if}>
      <div class="ui container">
        <div class="hero-grid">
          <!-- Left Side: Player Count -->
          <div class="hero-left">
            {if isset($MINECRAFT) && isset($SERVER_QUERY)}
              <div class="player-count">
                <div class="play-btn" onclick="copy('#ip')" data-tooltip="{if isset($CLICK_TO_COPY_TOOLTIP)}{$CLICK_TO_COPY_TOOLTIP}{else}Click to copy IP{/if}" data-variation="mini" data-inverted="" data-position="bottom center">
                  <i class="play icon"></i>
                </div>
                <div class="count-text">
                  {if isset($SERVER_QUERY.status_value) && ($SERVER_QUERY.status_value == 1)}
                    {if isset($SERVER_QUERY.status_full)}
                      <span class="count-number">{$SERVER_QUERY.status_full}</span>
                    {else}
                      <span class="count-number">{$SERVER_QUERY.x_players_online}</span>
                    {/if}
                  {else}
                    <span class="count-number">{$SERVER_OFFLINE}</span>
                  {/if}
                  {if isset($CLICK_TO_COPY_TOOLTIP)}
                    <span class="count-label" onclick="copy('#ip')">{$CONNECT_WITH}</span>
                  {/if}
                </div>
              </div>
            {/if}
          </div>
          
          <!-- Center: Logo -->
          <div class="hero-center">
            {if isset($LOGO_IMAGE)}
              <img src="{$LOGO_IMAGE}" alt="{$SITE_NAME}" class="site-logo">
            {else}
              <h1 class="site-logo-text">{$SITE_NAME}</h1>
            {/if}
          </div>
          
          <!-- Right Side: Discord Stats -->
          <div class="hero-right">
            {if isset($DISCORD_GUILD_ID)}
              <a href="{if isset($DISCORD_INVITE_URL)}{$DISCORD_INVITE_URL}{else}#{/if}" class="discord-stats" target="_blank" id="discord-widget-link">
                <div class="discord-icon">
                  <i class="fab fa-discord"></i>
                </div>
                <div class="discord-text">
                  <span class="discord-count" id="discord-member-count">Loading...</span>
                  <span class="discord-label" id="discord-link-label">{if isset($DISCORD_INVITE_URL)}{$DISCORD_INVITE_URL|replace:'https://':''}{else}Discord{/if}</span>
                </div>
              </a>
            {else}
              <div class="discord-stats" style="display: none;" id="discord-widget-link">
                <div class="discord-icon">
                  <i class="fab fa-discord"></i>
                </div>
                <div class="discord-text">
                  <span class="discord-count" id="discord-member-count">--</span>
                  <span class="discord-label">Users Online</span>
                </div>
              </div>
            {/if}
          </div>
        </div>
      </div>
    </div>

    <!-- Welcome Banner -->
    <div class="ui container">
      <div class="welcome-banner">
        <div class="welcome-content">
          {if isset($LOGGED_IN_USER)}
            <img src="{$LOGGED_IN_USER.avatar}" alt="{$LOGGED_IN_USER.username}" class="welcome-avatar">
            <div class="welcome-text">
              <h3>Welcome back, {$LOGGED_IN_USER.username}!</h3>
              <p>Great to see you again in our community.</p>
            </div>
          {else}
            <img src="{$TEMPLATE.path}img/default_avatar.png" alt="Guest" class="welcome-avatar" onerror="this.src='https://crafatar.com/avatars/c06f89064c8a49119c29ea1dbd1aab82?size=50&overlay'">
            <div class="welcome-text">
              <h3>Welcome to {$SITE_NAME}</h3>
              <p>To join our community, please login or register!</p>
            </div>
          {/if}
        </div>
        
        <div class="welcome-actions">
          {if !isset($LOGGED_IN_USER)}
            <a href="{$LOGIN_URL}" class="ui button login-btn">Log In</a>
            <a href="{$REGISTER_URL}" class="ui button register-btn">Register</a>
          {else}
            <a href="{$USER_CP_URL}" class="ui button register-btn"><i class="user icon"></i> User CP</a>
          {/if}
        </div>
        
        {if isset($STORE_URL)}
          <a href="{$STORE_URL}" class="store-button">
            <div class="store-text">
              <span class="store-title">STORE</span>
              <span class="store-subtitle">Shop now!</span>
            </div>
            <i class="shopping cart icon"></i>
          </a>
        {/if}
      </div>
    </div>
    
  <div class="ui container">

    {if isset($NEW_UPDATE)}
      {if $NEW_UPDATE_URGENT eq true}
        <div class="ui negative icon message" id="update-message">
      {else}
        <div class="ui info icon message" id="update-message">
          <i class="close icon"></i>
      {/if}
      <a href="{$UPDATE_LINK}">
        <i class="download icon"></i>
      </a>
        <div class="content">
          <div class="header">{$NEW_UPDATE}</div>
          <ul class="list">
            <li>{$CURRENT_VERSION}</li>
            <li>{$NEW_VERSION}</li>
          </ul>
        </div>
      </div>
    {/if}

    {if !empty($ANNOUNCEMENTS)}
      {foreach from=$ANNOUNCEMENTS item=$ANNOUNCEMENT}
        <div class="ui icon message" id="announcement-{$ANNOUNCEMENT->id}" style="background-color:{$ANNOUNCEMENT->background_colour}; color:{$ANNOUNCEMENT->text_colour}">
          {if $ANNOUNCEMENT->closable}<i class="close icon"></i>{/if}
          {if isset($ANNOUNCEMENT->icon)}
           <i class="{$ANNOUNCEMENT->icon}"></i>
          {/if}
          <div class="content">
            <div class="header">{$ANNOUNCEMENT->header}</div>
            <p>{$ANNOUNCEMENT->message}</p>
          </div>
        </div>
      {/foreach}
    {/if}

    {if isset($MUST_VALIDATE_ACCOUNT)}
      <div class="ui message">
        {$MUST_VALIDATE_ACCOUNT}
      </div>
    {/if}
