import elementos.*

class Plaga {
  const poblacion
  
  method trasmiteEnfermedad() = (poblacion >= 10) and self.condicionAdicional()
  
  method condicionAdicional()
  
  method nivelDeDaño()
  
  method atacar(unElemento) {
    unElemento.recibirAtaqueDe(self)
    self.efectosDeAtacar()
  }
}

class Cucarachas inherits Plaga {
  const pesoPromedio
  
  override method nivelDeDaño() = poblacion * 0.5
  
  override method condicionAdicional() = pesoPromedio >= 10
}

class Pulgas inherits Plaga {
  override method nivelDeDaño() = poblacion * 2
  
  override method condicionAdicional() = true
}

class Garrapatas inherits Pulgas {
  
}

class Mosquitos inherits Plaga {
  override method nivelDeDaño() = poblacion
  
  override method condicionAdicional() = (poblacion / 3) == 0
}