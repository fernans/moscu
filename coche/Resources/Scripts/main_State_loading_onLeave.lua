--------------------------------------------------------------------------------
--  State............ : loading
--  Author........... : 
--  Description...... : 
--------------------------------------------------------------------------------

--------------------------------------------------------------------------------
function main.loading_onLeave ( )
--------------------------------------------------------------------------------
	
	shape.overrideMeshSubsetMaterialEffectMap0 ( this.cielo ( ), 0, "cielo", shape.kMapTypeMovie )
    shape.playMeshSubsetMaterialEffectMap0Movie  ( this.cielo ( ), 0 )
    shape.overrideMeshSubsetMaterialEffectMap0 ( this.panorama ( ), 0, "panorama", shape.kMapTypeMovie )
    shape.playMeshSubsetMaterialEffectMap0Movie  ( this.panorama ( ), 0 )
    this.postEvent(1,"onCheckLoop")
--------------------------------------------------------------------------------
end
--------------------------------------------------------------------------------
