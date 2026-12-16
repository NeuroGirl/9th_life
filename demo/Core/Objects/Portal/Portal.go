components {
  id: "Portal"
  component: "/Lesson1/Core/Objects/Portal/Portal.script"
}
components {
  id: "collisionobject"
  component: "/Lesson1/Core/Components/CollisionObjects/TriggerNotPlayer.collisionobject"
}
embedded_components {
  id: "sprite"
  type: "sprite"
  data: "default_animation: \"Portal\"\n"
  "material: \"/builtins/materials/sprite.material\"\n"
  "textures {\n"
  "  sampler: \"texture_sampler\"\n"
  "  texture: \"/Lesson1/Art/Objects/Objects.atlas\"\n"
  "}\n"
  ""
}
