    </div>
  </div>
  
  <div class="ui inverted vertical footer segment" id="footer">
    <div class="ui container">
      <div class="ui stackable inverted divided equal height stackable grid">
        <div class="six wide column">
          <h4 class="ui inverted header">{$SITE_NAME}</h4>
          <div class="ui inverted link list">
            <span class="item">&copy; {$SITE_NAME} {'Y'|date}</span>
            <span class="item">Powered By <a href="https://namelessmc.com" target="_blank">NamelessMC</a></span>
          </div>
        </div>
        <div class="five wide column">
          <h4 class="ui inverted header">Links</h4>
          <div class="ui inverted link list">
            {foreach from=$FOOTER_NAVIGATION key=name item=item}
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
                <a class="item" href="{$item.link}" target="{$item.target}">{$item.icon} {$item.title}</a>
              {/if}
            {/foreach}
            <a class="item" href="{$TERMS_LINK}">{$TERMS_TEXT}</a>
            <a class="item" href="{$PRIVACY_LINK}">{$PRIVACY_TEXT}</a>
          </div>
        </div>
        <div class="five wide column">
          <h4 class="ui inverted header">Social</h4>
          <div class="ui inverted link list">
            {foreach from=$SOCIAL_MEDIA_ICONS item=icon}
              <a class="item" href="{$icon.link}" target="_blank">{$icon.text}</a>
            {/foreach}
          </div>
        </div>
      </div>
    </div>
  </div>

  {if isset($GLOBAL_WARNING_TITLE)}
    <div class="ui medium modal" id="modal-acknowledge">
      <div class="header">
        {$GLOBAL_WARNING_TITLE}
      </div>
      <div class="content">
        {$GLOBAL_WARNING_REASON}
      </div>
      <div class="actions">
        <a class="ui positive button" href="{$GLOBAL_WARNING_ACKNOWLEDGE_LINK}">{$GLOBAL_WARNING_ACKNOWLEDGE}</a>
      </div>
    </div>
  {/if}

  {foreach from=$TEMPLATE_JS item=script}
    {$script}
  {/foreach}
  
  {if isset($NEW_UPDATE) && ($NEW_UPDATE_URGENT != true)}
    <script src="{$TEMPLATE.path}/js/core/update.js"></script>
  {/if}
  
  <!-- Discord Member Count Fetcher -->
  <script>
  (function() {
    // Fetch Discord member count if guild ID is available
    {if isset($DISCORD_GUILD_ID)}
    var discordGuildId = '{$DISCORD_GUILD_ID}';
    if (discordGuildId) {
      fetch('https://discord.com/api/guilds/' + discordGuildId + '/widget.json')
        .then(function(response) {
          if (!response.ok) throw new Error('Discord widget not available');
          return response.json();
        })
        .then(function(data) {
          var countEl = document.getElementById('discord-member-count');
          if (countEl && data.presence_count !== undefined) {
            countEl.textContent = data.presence_count + ' Users Online';
          }
        })
        .catch(function(error) {
          console.log('Discord widget error:', error);
          var countEl = document.getElementById('discord-member-count');
          if (countEl) {
            countEl.textContent = 'Join Discord';
          }
        });
    }
    {/if}
    
    // Copy to clipboard functionality enhancement
    window.copyToClipboard = function(text) {
      if (navigator.clipboard && navigator.clipboard.writeText) {
        navigator.clipboard.writeText(text).then(function() {
          showCopiedNotification();
        }).catch(function() {
          fallbackCopy(text);
        });
      } else {
        fallbackCopy(text);
      }
    };
    
    function fallbackCopy(text) {
      var textArea = document.createElement('textarea');
      textArea.value = text;
      textArea.style.position = 'fixed';
      textArea.style.left = '-9999px';
      document.body.appendChild(textArea);
      textArea.select();
      try {
        document.execCommand('copy');
        showCopiedNotification();
      } catch (err) {
        console.error('Copy failed:', err);
      }
      document.body.removeChild(textArea);
    }
    
    function showCopiedNotification() {
      if (typeof toastr !== 'undefined') {
        toastr.success(typeof copied !== 'undefined' ? copied : 'Copied to clipboard!');
      }
    }
    
    // Override copy function if it exists for IP copying
    if (typeof copy === 'undefined') {
      window.copy = function(selector) {
        var el = document.querySelector(selector);
        if (el) {
          var text = el.textContent || el.innerText || el.value;
          copyToClipboard(text.trim());
        }
      };
    }
  })();
  </script>
  
</body>

</html>
