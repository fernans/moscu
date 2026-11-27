--------------------------------------------------------------------------------
--  Handler.......... : onMouseMove
--  Author........... : 
--  Description...... : 
--------------------------------------------------------------------------------

--------------------------------------------------------------------------------
function main.onMouseMove ( nPointX, nPointY, nDeltaX, nDeltaY, nRayPntX, nRayPntY, nRayPntZ, nRayDirX, nRayDirY, nRayDirZ )
--------------------------------------------------------------------------------
	
    if (this.enabled ( )) then  -- solo si enabled
        local nDelta=0
        if (this.moveV()) then
            nDelta=nDeltaY
        else
            nDelta=nDeltaX
        end
        this.acum ( this.acum ()+nDelta )
    end
	
--------------------------------------------------------------------------------
end
--------------------------------------------------------------------------------
