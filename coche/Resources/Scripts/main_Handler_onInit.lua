--------------------------------------------------------------------------------
--  Handler.......... : onInit
--  Author........... : 
--  Description...... : 
--------------------------------------------------------------------------------

--------------------------------------------------------------------------------
function main.onInit (  )
--------------------------------------------------------------------------------
	
	--
	-- Write your code here, using 'this' as current AI instance.
	-- This handler is called once, at AI instance initialization.
	--
    application.setCurrentUserScene ( "3d" )
	hud.newTemplateInstance ( this.getUser ( ), "ref", "ref" )
    local _cielo=application.getCurrentUserSceneTaggedObject ( "cielo" )
    this.cielo ( _cielo )
    local _panorama=application.getCurrentUserSceneTaggedObject ( "panorama" )
    this.panorama ( _panorama )
    shape.setMeshSubsetMaterialEffectMap0AdditionalUVScale(this.panorama ( ),0,this.uscale ( ),1)
    shape.setMeshSubsetMaterialEffectMap0AdditionalUVOffset(this.panorama ( ),0,this.uoffset ( ),0)
    
    -- cargar config de environment
    application.setCurrentUserEnvironmentName ( "config" )
    application.loadCurrentUserEnvironment ( "config" )
    
    local init_acum = application.getCurrentUserEnvironmentVariable ( "init_acum" )
    if (init_acum==nil) then init_acum=0 end
    this.acum ( init_acum )
    local envVelocidad = application.getCurrentUserEnvironmentVariable ( "velocidad" )
    if (envVelocidad==nil) then envVelocidad=0.1 end
    this.velocidad ( envVelocidad )
    local envHref = application.getCurrentUserEnvironmentVariable ( "href" )
    if (envHref==nil) then envHref=0 end
    this.href ( envHref )
    local envMoveV = application.getCurrentUserEnvironmentVariable ( "moveV" )
    if (envMoveV==nil) then envMoveV=true end
    this.moveV ( envMoveV )
    
--------------------------------------------------------------------------------
end
--------------------------------------------------------------------------------
