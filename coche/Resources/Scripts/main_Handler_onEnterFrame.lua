--------------------------------------------------------------------------------
--  Handler.......... : onEnterFrame
--  Author........... : 
--  Description...... : 
--------------------------------------------------------------------------------

--------------------------------------------------------------------------------
function main.onEnterFrame (  )
--------------------------------------------------------------------------------
	
	--
	-- Write your code here, using 'this' as current AI instance.
	-- This handler is called every frame.
	--
    
    local angp = (this.acum ( )*this.velocidad ( ))
    angp = math.mod ( angp , 360 )
    local ang = angp+this.href ( )
    ang = math.mod ( ang , 360 )

    -- update UV
    shape.setMeshSubsetMaterialEffectMap0AdditionalUVRotation(this.cielo ( ),0,0.5,0.5,angp)
    local panoffset = this.uoffset ( )-(ang/360)
    shape.setMeshSubsetMaterialEffectMap0AdditionalUVOffset(this.panorama ( ),0,panoffset,0)

    -- update hud
	hud.setLabelText ( hud.getComponent ( this.getUser ( ), "ref.acum" ), "control:\n"..this.acum ( ) )
    hud.setLabelText ( hud.getComponent ( this.getUser ( ), "ref.vel" ), "velocidad:\n"..this.velocidad ( ) )
    hud.setLabelText ( hud.getComponent ( this.getUser ( ), "ref.angp" ), "cupula:\n"..angp )
    hud.setLabelText ( hud.getComponent ( this.getUser ( ), "ref.href" ), "href:\n"..this.href ( ) )
    hud.setLabelText ( hud.getComponent ( this.getUser ( ), "ref.angf" ), "fondo:\n"..ang )
    
    if (this.moveV ( )) then
        hud.setLabelText ( hud.getComponent ( this.getUser ( ), "ref.modeV" ), "VERTICAL" )
    else
        hud.setLabelText ( hud.getComponent ( this.getUser ( ), "ref.modeV" ), "HORIZONTAL" )
    end

--------------------------------------------------------------------------------
end
--------------------------------------------------------------------------------
