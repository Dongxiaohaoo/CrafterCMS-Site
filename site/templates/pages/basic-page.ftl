<#-- 1. 引入 CrafterCMS 的 Experience Builder (XB) 宏库 -->
<#import "/templates/system/common/crafter.ftl" as crafter />
<#-- 2. 引入 i18n 宏库，用于翻译静态文本 -->
<#import "/templates/system/common/i18n.ftl" as i18n />

<!DOCTYPE html>
<html lang="${locale.language}">
<head>
    <meta charset="UTF-8">
    <title>${contentModel.title} | CrafterCMS Demo</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    
    <style>
        .language-switcher { margin-bottom: 20px; }
        .lang-link { margin-right: 10px; padding: 5px 10px; border: 1px solid #ccc; text-decoration: none; }
        .lang-link.active { font-weight: bold; background-color: #f0f0f0; }
    </style>
    
    <@crafter.head/>
</head>
<body>

    <header>
        
        <#-- 语言切换器模块 -->
        <div class="language-switcher">
            <#assign currentPath = request.requestURI />

            <#-- 遍历 site-config.xml 中配置的所有语言 -->
            <#list siteConfig.languages as lang>
                <#assign langCode = lang.code.id />
                <#assign langNameKey = "lang.${langCode}" />
                
                <#-- CrafterCMS 的语言切换机制是：在 URL 根路径后插入 /语言代码/ -->
                <#assign langLink = "/" + langCode + currentPath />
                
                <a href="${langLink}" class="lang-link <#if langCode == locale.language>active</#if>">
                    <@i18n.label langNameKey />
                </a>
            </#list>
        </div>
        <hr>
        
        <nav>
            <a href="/"><@i18n.label "nav.home" /></a>
        </nav>
        
    </header>

    <main class="content-body">
        
        <#-- 3. 显示本地化内容字段 (title) -->
        <h1>
            <@crafter.editable field="title" defaultValue="Default Page Title"/>
        </h1>
        
        <#-- 4. 显示本地化内容字段 (main_content) -->
        <section class="main-article">
            <@crafter.editable field="main_content" isRichText="true" defaultValue="Click to edit content here."/>
        </section>

    </main>
    
    <footer>
        <p>页面当前语言环境代码: ${locale.language}</p>
    </footer>

    <@crafter.body/>

</body>
</html>