<#-- $This file is distributed under the terms of the license in LICENSE$ -->

<#import "permissions.ftl" as p>

<#if objectClass??>
    <h2>${i18n()["dd_config_" + objectClass.name]}</h2>
</#if>
<#if addType??>
    <#assign submitUrl = "${submitUrlBase}?addType=${addType?url}" />
<#else>
    <#assign submitUrl = "${submitUrlBase}?editUri=${editUri?url}" />
</#if>
<noscript>
    <section id="error-alert">
        <img src="${urls.images}/iconAlertBig.png" alt="${i18n().alert_icon}"/>
        <p>${i18n().javascript_require_to_edit} <a href="http://www.enable-javascript.com" title="${i18n().javascript_instructions}">${i18n().to_enable_javascript}</a>.</p>
    </section>
</noscript>
<section id="dataa-config" role="region">
    <form id="ddConfigForm" action="${submitUrl}" method="post">
        <#-- List the action or builder name first -->
        <#list properties as property>
            <#if property.propertyUri == 'http://vitro.mannlib.cornell.edu/ns/vitro/ApplicationSetup#actionName'>
                <@fieldForProperty property />
            <#elseif property.propertyUri == 'http://vitro.mannlib.cornell.edu/ns/vitro/ApplicationSetup#builderName'>
                <@fieldForProperty property />
            </#if>
        </#list>
        <#list properties as property>
            <#if property.propertyUri == 'http://vitro.mannlib.cornell.edu/ns/vitro/ApplicationSetup#actionName'>
            <#elseif property.propertyUri == 'http://vitro.mannlib.cornell.edu/ns/vitro/ApplicationSetup#builderName'>
            <#else>
                <@fieldForProperty property />
            </#if>
        </#list>
        <br>
		<div>
			<@p.listOperationPermissions operationsToRoles />
		</div>
		<br>
        <#if readOnly??>
            <a href="${submitUrlBase}">cancel</a>
        <#else>
        <input type="hidden" name="submitted" value="submitted" />
        <input id="save" value="${i18n().save_button}" aria-label="${i18n().save_button}" role="button" type="submit" class="submit" />
            <a href="${submitUrlBase}">cancel</a>
        <#if addType??>
        <#else>
            &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
            <button onclick="return confirmDeleteThis()">
                <img src="${urls.images!}/individual/deleteIcon.gif" alt="${i18n().delete_button}"> ${i18n().delete_button}
            </button>
            <script lang="text/javascript">
                function confirmDeleteThis() {
                    var confirmed = confirm("${i18n().dd_config_delete_confirm}");
                    if (confirmed) {
                        window.location.href = "${submitUrlBase}?deleteUri=${editUri?url}";
                    }
                    return false;
                }
            </script>
        </#if>
        </#if>
    </form>
</section>

<#macro fieldForProperty property>
    <#if property.minOccurs &gt; 0>
        <#local required = true />
    <#else>
        <#local required = false />
    </#if>
    <div id="field_${property.propertyUri}" class="field">
        <label>
            <#if required>
                <span class="required">*</span>
            </#if>
            ${i18n()["dd_config_" + property.propertyUri]}
        </label>
        <#switch property.parameterType.name>
            <#case 'java.lang.String'>
                <#if property.propertyUri == "http://vitro.mannlib.cornell.edu/ns/vitro/ApplicationSetup#rdfLang">
	                <select name="${property.propertyUri}">
                        <option value="N3" <#if fields[property.propertyUri]?? && fields[property.propertyUri]?seq_contains('N3')>selected</#if> >N3</option>
                        <option value="TTL" <#if fields[property.propertyUri]?? && fields[property.propertyUri]?seq_contains('TTL')>selected</#if> >TTL</option>
                        <option value="RDF/XML" <#if fields[property.propertyUri]?? && fields[property.propertyUri]?seq_contains('RDF/XML')>selected</#if> >RDF/XML</option>
	                </select>
                <#elseif property.propertyUri == "http://vitro.mannlib.cornell.edu/ns/vitro/ApplicationSetup#resultFormat">
	                <select name="${property.propertyUri}">
                        <option value="JSON" <#if fields[property.propertyUri]?? && fields[property.propertyUri]?seq_contains('JSON')>selected</#if> >JSON</option>
                        <option value="CSV" <#if fields[property.propertyUri]?? && fields[property.propertyUri]?seq_contains('CSV')>selected</#if> >CSV</option>
	                </select>
                <#else>
                	<#if fields[property.propertyUri]??>
	                    <#assign values = fields[property.propertyUri] />
	                    <#list values as value>
	                        <@inputField property.propertyUri value required />
	                    </#list>
	                <#else>
	                    <@inputField property.propertyUri "" required />
	                </#if>
                </#if>
                <#break>
            <#case 'edu.cornell.library.scholars.webapp.controller.api.distribute.DataDistributor'>
                <select name="${property.propertyUri}" aria-label="${i18n()["dd_config_" + property.propertyUri]}">
                    <#list datadistributors as datadistributor>
                        <#if fields[property.propertyUri]??>
                            <option value="${datadistributor.uri}" <#if fields[property.propertyUri]?seq_contains(datadistributor.uri)>selected</#if> >${datadistributor.name}</option>
                        <#else>
                            <option value="${datadistributor.uri}">${datadistributor.name}</option>
                        </#if>
                    </#list>
                </select>
                <#break>
            <#case 'edu.cornell.library.scholars.webapp.controller.api.distribute.rdf.graphbuilder.GraphBuilder'>
                <select name="${property.propertyUri}" aria-label="${i18n()["dd_config_" + property.propertyUri]}">
                    <#list graphbuilders as graphbuilder>
                        <#if fields[property.propertyUri]??>
                            <option value="${graphbuilder.uri}" <#if fields[property.propertyUri]?seq_contains(graphbuilder.uri)>selected</#if> >${graphbuilder.name}</option>
                        <#else>
                            <option value="${graphbuilder.uri}">${graphbuilder.name}</option>
                        </#if>
                    </#list>
                </select>
                <#break>
            <#default>
                <div>${property.parameterType.name}</div>
                <#if fields[property.propertyUri]??>
                    <#assign values = fields[property.propertyUri] />
                    <#list values as value>
                        <div>${value}</div>
                    </#list>
                <#else>
                </#if>
                <#break>
        </#switch>
    </div>
    <#switch property.parameterType.name>
        <#case 'java.lang.String'>
            <#if property.maxOccurs &gt; 1>
                <#if property.maxOccurs &gt; 25>
                    <#local maxOccurs=25 />
                <#else>
                    <#local maxOccurs=property.maxOccurs />
                </#if>
                <p><a onclick="return addTextField('${property.propertyUri}', ${maxOccurs})"  id="add_${property.propertyUri}"><img src="${urls.images!}/individual/addIcon.gif" alt="${i18n().dd_config_add_field}"> ${i18n().dd_config_add_field}</a></p>
            </#if>
            <#break>
    </#switch>
</#macro>

<#macro inputField propertyUri value required>
    <#switch propertyUri>
        <#case 'http://vitro.mannlib.cornell.edu/ns/vitro/ApplicationSetup#query'>
        <#case 'http://vitro.mannlib.cornell.edu/ns/vitro/ApplicationSetup#constructQuery'>
        <#case 'http://vitro.mannlib.cornell.edu/ns/vitro/ApplicationSetup#drillDownQuery'>
            <textarea id="yasqe" name='${propertyUri}' aria-label="${i18n()["dd_config_" + propertyUri]}" rows='30' cols='100' class="span-23 maxWidth" <#if readOnly??>readonly</#if>>${value}</textarea>
            <#if readOnly??>
            <#else>
                <#assign enableYasqe = true />
            </#if>
            <#break>
        <#default>
            <p><input type="text" name="${propertyUri}" size="50" value="${value}" aria-label="${i18n()["dd_config_" + propertyUri]}" <#if required>required</#if> <#if readOnly??>readonly</#if> /></p>
            <#break>
    </#switch>
</#macro>

<#if enableYasqe??>
    ${stylesheets.add('<link rel="stylesheet" href="//cdn.jsdelivr.net/yasqe/2.6.1/yasqe.min.css" />',
        '<link rel="stylesheet" href="${urls.base}/css/yasqe-contrast.css" />')}
    ${headScripts.add('<script type="text/javascript" src="//cdn.jsdelivr.net/yasqe/2.6.1/yasqe.bundled.min.js"></script>')}
    <script type="text/javascript">
        YASQE.defaults.createShareLink = false;
        YASQE.defaults.persistent = false;
        var queryArea = document.getElementById('yasqe');
        var yasqe = YASQE.fromTextArea(queryArea);
        // YASQE creates its own input field without copying the textarea's label.
        yasqe.getInputField().setAttribute('aria-label', queryArea.getAttribute('aria-label'));
    </script>
</#if>

<script lang="text/javascript">
    function addTextField(id, count) {
        var element = document.getElementById('field_' + id);
        if (element != null) {
            if (element.childElementCount - 1 < count) {
                var existing = element.querySelector('input[type="text"]');
                var p = document.createElement('p');
                var input = document.createElement('input');
                input.type = 'text';
                input.name = id;
                input.size = 50;
                if (existing != null && existing.hasAttribute('aria-label')) {
                    input.setAttribute('aria-label', existing.getAttribute('aria-label'));
                }
                p.appendChild(input);
                element.appendChild(p);
            }

            if (element.childElementCount - 1 >= count) {
                var link = document.getElementById('add_' + id);
                if (link != null) {
                    link.remove();
                }
            }
        }

        return false;
    }
</script>
