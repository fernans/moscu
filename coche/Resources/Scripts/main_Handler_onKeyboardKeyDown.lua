--------------------------------------------------------------------------------
--  Handler.......... : onKeyboardKeyDown
--  Author........... : 
--  Description...... : 
--------------------------------------------------------------------------------

--------------------------------------------------------------------------------
function main.onKeyboardKeyDown ( kKeyCode )
--------------------------------------------------------------------------------
	
	if (kKeyCode==input.kKeyLControl or kKeyCode==input.kKeyRControl) then
        this.teclaCtrl ( true )
    elseif (kKeyCode==input.kKeyLShift or kKeyCode==input.kKeyRShift) then
        this.teclaShift ( true )
    end
    
    if (this.config ( )) then -- solo hace caso si estamos en modo config
        
        local delta=1
        if (this.teclaCtrl ( )) then delta=10 end
        if (this.teclaShift ( )) then delta=0.1 end
        
        -------------------------- Control (input sensor)
        if (kKeyCode==input.kKey0) then
            this.acum ( 0 )
        end
        if (kKeyCode==input.kKeyO) then
            this.acum ( this.acum ( )-(10*delta) )
        end
        if (kKeyCode==input.kKeyP) then
            this.acum ( this.acum ( )+(10*delta) )
        end
        -- aumentar/disminuir acumlado 90º, segun velocidad actual
        if (kKeyCode==input.kKey9 and this.velocidad()~=0 ) then
            -- calcular incr tal que (acum+incr)*vel=(acum*vel)+90
            -- (acum*vel)+(incr*vel)=(acum*vel)+90
            -- incr*vel=90  -->  incr=90/vel
            local incr=90/this.velocidad ( )
            if (this.teclaCtrl()) then incr=-incr end
            this.acum ( this.acum ( )+incr)
        end
        
        -------------------------- Href (desfase cielo/panorama)
        if (kKeyCode==input.kKeyC) then
            this.href ( 0 )
        end
        if (kKeyCode==input.kKeyZ) then
            this.href ( this.href ( )-(delta) )
        end
        if (kKeyCode==input.kKeyX) then
            this.href ( this.href ( )+(delta) )
        end
        
        -------------------------- Velocidad (con auto-set a 90o 180o 360oCompleta)
        if (kKeyCode==input.kKeyE) then
            this.velocidad ( 0 )
        end
        if (kKeyCode==input.kKeyQ) then
            this.velocidad ( this.velocidad ( )-(0.01*delta) )
        end
        if (kKeyCode==input.kKeyW) then
            this.velocidad ( this.velocidad ( )+(0.01*delta) )
        end
        if (kKeyCode==input.kKey1 and this.acum()~=0) then -- vuelta entera
            -- hacer de velocidad tal que acum*vel = 360
            -- vel=360/acum
            this.velocidad ( 360/this.acum ( ))
        end
        if (kKeyCode==input.kKey2 and this.acum()~=0) then -- media vuelta
            -- hacer de velocidad tal que acum*vel = 180
            -- vel=180/acum
            this.velocidad ( 180/this.acum ( ))
        end
        if ((kKeyCode==input.kKey3 or kKeyCode==input.kKey4) and this.acum()~=0) then -- cuarto vuelta
            -- hacer de velocidad tal que acum*vel = 90
            -- vel=90/acum
            this.velocidad ( 90/this.acum ( ))
        end
        
        -------------------------------- tomar direccion del raton H/V
        if (kKeyCode==input.kKeyH) then
            this.moveV ( false )
        elseif (kKeyCode==input.kKeyV) then
            this.moveV ( true )
        end
        
    end -- fin if config
    
    -- entrar modo config
    if (kKeyCode==input.kKeySpace and this.teclaCtrl ( )) then
        -- entrar/salid del modo config
        this.config ( not this.config ( ))
        hud.setComponentVisible ( hud.getComponent ( this.getUser ( ), "ref.top" ), this.config ( ) )
        if (not this.config ( )) then 
            this.GuardarConfig ( )  -- ahora fuera=>saliendo (guardar)
        end
    end
    
    --- enabled on/off
    if (kKeyCode==input.kKeyM and this.teclaCtrl ( )) then
        this.enabled ( not this.enabled ( ))
        hud.setComponentVisible ( hud.getComponent ( this.getUser ( ), "ref.nomouse" ), not this.enabled ( ) )
    end
    
--------------------------------------------------------------------------------
end
--------------------------------------------------------------------------------
