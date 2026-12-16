components {
  id: "Trap"
  component: "/Lesson1/Core/Objects/Traps/Trap.script"
  properties {
    id: "MovementSpeed"
    value: "100.0"
    type: PROPERTY_TYPE_NUMBER
  }
}
components {
  id: "Trap_16x16"
  component: "/Lesson1/Core/Components/CollisionObjects/Trap.collisionobject"
}
components {
  id: "GreenCarHor"
  component: "/Lesson1/Core/Components/Sprites/Traps/GreenCarHor.sprite"
}
