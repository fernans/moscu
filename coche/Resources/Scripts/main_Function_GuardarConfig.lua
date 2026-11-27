--------------------------------------------------------------------------------
--  Function......... : GuardarConfig
--  Author........... : 
--  Description...... : 
--------------------------------------------------------------------------------

--------------------------------------------------------------------------------
function main.GuardarConfig ( )
--------------------------------------------------------------------------------
	
    -- guardar config de environment
    application.setCurrentUserEnvironmentVariable ( "init_acum", this.acum ( ) )
    application.setCurrentUserEnvironmentVariable ( "velocidad", this.velocidad ( ) )
    application.setCurrentUserEnvironmentVariable ( "href", this.href ( ) )
    application.getCurrentUserEnvironmentVariable ( "moveV", this.moveV ( ) )
    
    application.saveCurrentUserEnvironment ( )
	
--------------------------------------------------------------------------------
end
--------------------------------------------------------------------------------
