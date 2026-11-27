--------------------------------------------------------------------------------
--  Handler.......... : onCheckLoop
--  Author........... : 
--  Description...... : 
--------------------------------------------------------------------------------

--------------------------------------------------------------------------------
function main.onCheckLoop (  )
--------------------------------------------------------------------------------
	
    -- loop videos
    --
    local cCielo = shape.getMeshSubsetMaterialEffectMap0MoviePlaybackCursor ( this.cielo ( ), 0 )
    if ( cCielo == this.lastCielo ( ) and cCielo>0 ) then
        shape.stopMeshSubsetMaterialEffectMap0Movie  ( this.cielo ( ), 0 )
        shape.playMeshSubsetMaterialEffectMap0Movie  ( this.cielo ( ), 0 )
        cCielo=0
    end
    this.lastCielo ( cCielo )
    
    local cPano = shape.getMeshSubsetMaterialEffectMap0MoviePlaybackCursor ( this.panorama ( ), 0 )
    if ( cPano == this.lastPanorama ( ) and cPano>0 ) then
        shape.stopMeshSubsetMaterialEffectMap0Movie  ( this.panorama ( ), 0 )
        shape.playMeshSubsetMaterialEffectMap0Movie  ( this.panorama ( ), 0 )
        cPano=0
    end
    this.lastPanorama ( cPano )
    
    this.postEvent(1,"onCheckLoop")
	
--------------------------------------------------------------------------------
end
--------------------------------------------------------------------------------
