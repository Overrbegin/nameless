{include file='header.tpl'}
{include file='navbar.tpl'}

{if isset($HOME_SESSION_FLASH)}
  <div class="ui success icon message">
    <i class="check icon"></i>
    <div class="content">
      <div class="header">{$SUCCESS_TITLE}</div>
      {$HOME_SESSION_FLASH}
    </div>
  </div>
{/if}

{if isset($HOME_SESSION_ERROR_FLASH)}
  <div class="ui error icon message">
    <i class="x icon"></i>
    <div class="content">
      <div class="header">{$ERROR_TITLE}</div>
      {$HOME_SESSION_ERROR_FLASH}
    </div>
  </div>
{/if}

<div class="ui stackable grid">
  <div class="ui centered row">
    {if count($WIDGETS_LEFT)}
        <div class="ui six wide tablet four wide computer column">
            {foreach from=$WIDGETS_LEFT item=widget}
                {$widget}
            {/foreach}
        </div>
    {/if}
    {if count($NEWS)}
      <div class="ui {if count($WIDGETS_LEFT) && count($WIDGETS_RIGHT) }four wide tablet eight wide computer{elseif count($WIDGETS_LEFT) || count($WIDGETS_RIGHT)}ten wide tablet twelve wide computer{else}sixteen wide{/if} column">
        
        <!-- Featured Posts Grid -->
        <div class="featured-posts-grid">
          {foreach from=$NEWS item=item name=news_loop}
            {if $smarty.foreach.news_loop.first}
              <!-- Large Featured Post -->
              <div class="featured-post-large">
                <div class="post-card-large">
                  <div class="post-image">
                    {if isset($item.image) && $item.image}
                      <img src="{$item.image}" alt="{$item.title}">
                    {else}
                      <div class="post-image-placeholder">
                        <i class="image outline icon"></i>
                      </div>
                    {/if}
                  </div>
                  <div class="post-content">
                    <h2 class="post-title">
                      <a href="{$item.url}">{$item.title}</a>
                    </h2>
                    <div class="post-categories">
                      {if isset($item.label)}<span class="post-category">{$item.label|strip_tags}</span>{/if}
                      {if isset($item.forum_name)}<span class="post-category">{$item.forum_name}</span>{/if}
                    </div>
                    <div class="post-excerpt">
                      {$item.content|strip_tags|truncate:200:"..."}
                    </div>
                    <div class="post-meta">
                      <div class="post-author">
                        <img src="{$item.author_avatar}" alt="{$item.author_name}" class="post-author-avatar">
                        <div class="post-author-info">
                          <a href="{$item.author_url}" class="post-author-name" style="{$item.author_style}">{$item.author_name}</a>
                          <span class="post-date">{$item.date}</span>
                        </div>
                      </div>
                      <span class="post-read-time">
                        {assign var="word_count" value=$item.content|strip_tags|count_words}
                        {if $word_count < 200}1{else}{math equation="ceil(x/200)" x=$word_count}{/if} minute read
                      </span>
                    </div>
                  </div>
                </div>
              </div>
              
              <!-- Start Small Posts Container -->
              <div class="featured-posts-small">
            {else}
              <!-- Small Post Card -->
              <div class="post-card-small">
                <div class="post-image">
                  {if isset($item.image) && $item.image}
                    <img src="{$item.image}" alt="{$item.title}">
                  {else}
                    <div class="post-image-placeholder">
                      <i class="image outline icon"></i>
                    </div>
                  {/if}
                </div>
                <div class="post-content">
                  <h3 class="post-title">
                    <a href="{$item.url}">{$item.title}</a>
                  </h3>
                  <span class="post-category">
                    {if isset($item.label)}{$item.label|strip_tags}{/if}
                    {if isset($item.forum_name)}{$item.forum_name}{/if}
                  </span>
                  <p class="post-excerpt">
                    {$item.content|strip_tags|truncate:120:"..."}
                  </p>
                </div>
              </div>
            {/if}
            
            {* Close the small posts container after all posts *}
            {if $smarty.foreach.news_loop.last && !$smarty.foreach.news_loop.first}
              </div>
            {/if}
          {/foreach}
          
          {* If only one post exists, close properly *}
          {if count($NEWS) == 1}
            <div class="featured-posts-small"></div>
          {/if}
        </div>
        
        <!-- Legacy News Cards (hidden, kept for compatibility) -->
        <div style="display: none;">
          {foreach from=$NEWS item=item}
            <div class="ui fluid card" id="news-post">
              <div class="content">
                <div class="header">
                  {if isset($item.label)}{$item.label}{/if}
                  <a href="{$item.url}" data-toggle="popup">{$item.title}</a>
                  <div class="ui popup wide transition hidden">
                    <h4 class="ui header">{$item.title}</h4>
                    {$BY|capitalize} <a style="{$item.author_style}" href="{$item.author_url}">{$item.author_name}</a> | {$item.date}
                  </div>
                </div>
                <div class="meta" data-toggle="tooltip" data-content="{$item.date}">
                  {$item.time_ago}
                </div>
                <div class="description forum_post">
                  {$item.content}
                </div>
              </div>
              <div class="extra content">
                <div class="right floated author">
                  <img class="ui avatar image" src="{$item.author_avatar}" alt="{$item.author_name}"> <a style="{$item.author_style}" href="{$item.author_url}" data-poload="{$USER_INFO_URL}{$item.author_id}">{$item.author_name}</a>
                </div>
                <a class="ui mini primary button" href="{$item.url}">
                  {$READ_FULL_POST}
                </a>
              </div>
            </div>
          {/foreach}
        </div>
        
      </div>
    {/if}
    {if count($WIDGETS_RIGHT)}
      <div class="ui six wide tablet four wide computer column">
        {foreach from=$WIDGETS_RIGHT item=widget}
          {$widget}
        {/foreach}
      </div>
    {/if}
  </div>
</div>

{include file='footer.tpl'}
