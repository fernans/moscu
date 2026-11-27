--------------------------------------------------------------------------------
--  Handler.......... : onKeyboardKeyUp
--  Author........... : 
--  Description...... : 
--------------------------------------------------------------------------------

--------------------------------------------------------------------------------
function main.onKeyboardKeyUp ( kKeyCode )
--------------------------------------------------------------------------------
	
    if (kKeyCode==input.kKeyLControl or kKeyCode==input.kKeyRControl) then
        this.teclaCtrl ( false )
    elseif (kKeyCode==input.kKeyLShift or kKeyCode==input.kKeyRShift) then
        this.teclaShift ( false )
    end
	
--------------------------------------------------------------------------------
end
--------------------------------------------------------------------------------
