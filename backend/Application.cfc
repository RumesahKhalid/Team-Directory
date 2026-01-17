<cfcomponent>
    <cffunction name="onApplicationStart" returnType="boolean" output="false">
        <cfset application.datasource = "employeesDB" />
        <cfreturn true />
    </cffunction>
    
    <cffunction name="onRequestStart" returnType="boolean" output="false">
        <!--- Handle CORS headers --->
        <cfif cgi.request_method eq "options">
            <cfheader name="Access-Control-Allow-Origin" value="*" />
            <cfheader name="Access-Control-Allow-Methods" value="GET,POST,OPTIONS" />
            <cfheader name="Access-Control-Allow-Headers" value="Content-Type,Authorization" />
            <cfheader name="Access-Control-Max-Age" value="86400" />
            <cfcontent type="text/plain" />
            <cfabort />
        </cfif>
        
        <!--- Set CORS headers for all requests --->
        <cfheader name="Access-Control-Allow-Origin" value="*" />
        <cfheader name="Access-Control-Allow-Methods" value="GET,POST,OPTIONS" />
        <cfheader name="Access-Control-Allow-Headers" value="Content-Type,Authorization" />
        
        <!--- Set response content type to JSON --->
        <cfcontent type="application/json; charset=utf-8" />
        
        <cfreturn true />
    </cffunction>
</cfcomponent>