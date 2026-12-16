components {
  id: "Player"
  component: "/demo/Core/Player/Player.script"
}
components {
  id: "KinematicCollision"
  component: "/demo/Core/Components/KinematicCollision.script"
}
components {
  id: "collisionobject"
  component: "/demo/Core/Components/CollisionObjects/Player.collisionobject"
}
components {
  id: "PlayerTrapTileTrigger"
  component: "/demo/Core/Components/CollisionObjects/PlayerTrapTileTrigger.collisionobject"
}
components {
  id: "PlayerMain"
  component: "/Characters/Player/PlayerMain.script"
}
embedded_components {
  id: "sprite"
  type: "sprite"
  data: "default_animation: \"girl_front\"\n"
  "material: \"/builtins/materials/sprite.material\"\n"
  "textures {\n"
  "  sampler: \"texture_sampler\"\n"
  "  texture: \"/demo/art/player/player.atlas\"\n"
  "}\n"
  ""
}
