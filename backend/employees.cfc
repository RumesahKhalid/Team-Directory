<cfcomponent rest="true" restpath="employees">
    
    <!--- GET method to retrieve all employees --->
    <cffunction name="getAllEmployees" 
                access="remote" 
                returnformat="json" 
                httpmethod="GET" 
                restpath=""
                produces="application/json">
        
        <cfset var result = [] />
        
        <cftry>
            <!--- Connect to SQLite database --->
            <cfquery name="qryEmployees" datasource="employeesDB">
                SELECT ID, FirstName, LastName, Role
                FROM Employees
                ORDER BY LastName, FirstName
            </cfquery>
            
            <!--- Convert query to array of structs --->
            <cfloop query="qryEmployees">
                <cfset employee = {
                    "id": qryEmployees.ID,
                    "firstName": qryEmployees.FirstName,
                    "lastName": qryEmployees.LastName,
                    "role": qryEmployees.Role
                } />
                <cfset arrayAppend(result, employee) />
            </cfloop>
            
            <cfcatch type="any">
                <cfset errorResult = {
                    "error": true,
                    "message": "Database error: #cfcatch.message#"
                } />
                <cfreturn errorResult />
            </cfcatch>
        </cftry>
        
        <cfreturn result />
    </cffunction>
    
    <!--- GET method to search employees by name --->
    <cffunction name="searchEmployees" 
                access="remote" 
                returnformat="json" 
                httpmethod="GET" 
                restpath="search/{searchTerm}"
                produces="application/json">
        
        <cfargument name="searchTerm" 
                    type="string" 
                    required="true" 
                    restargsource="Path" />
        
        <cfset var result = [] />
        
        <cftry>
            <cfquery name="qryEmployees" datasource="employeesDB">
                SELECT ID, FirstName, LastName, Role
                FROM Employees
                WHERE 
                    FirstName LIKE <cfqueryparam value="%#arguments.searchTerm#%" cfsqltype="cf_sql_varchar">
                    OR LastName LIKE <cfqueryparam value="%#arguments.searchTerm#%" cfsqltype="cf_sql_varchar">
                ORDER BY LastName, FirstName
            </cfquery>
            
            <cfloop query="qryEmployees">
                <cfset employee = {
                    "id": qryEmployees.ID,
                    "firstName": qryEmployees.FirstName,
                    "lastName": qryEmployees.LastName,
                    "role": qryEmployees.Role
                } />
                <cfset arrayAppend(result, employee) />
            </cfloop>
            
            <cfcatch type="any">
                <cfset errorResult = {
                    "error": true,
                    "message": "Search error: #cfcatch.message#"
                } />
                <cfreturn errorResult />
            </cfcatch>
        </cftry>
        
        <cfreturn result />
    </cffunction>
    
</cfcomponent>