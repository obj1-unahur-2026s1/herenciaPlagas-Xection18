import elementos.*

class Plaga {
  var poblacion
  
  method trasmiteEnfermedad() = (poblacion >= 10) and self.condicionAdicional()
  
  method condicionAdicional()
  
  method nivelDeDaño()
  
  method atacar(unElemento) {
    unElemento.recibirAtaqueDe(self)
    poblacion = poblacion * 1.1
  }
}

class Cucarachas inherits Plaga {
  var pesoPromedio
  
  override method nivelDeDaño() = poblacion * 0.5
  
  override method condicionAdicional() = pesoPromedio >= 10

  override method atacar(unElemento) {
    super(unElemento);
    pesoPromedio =+ 2
  }
}

class Pulgas inherits Plaga {
  override method nivelDeDaño() = poblacion * 2
  
  override method condicionAdicional() = true
}

class Garrapatas inherits Pulgas {
    override method atacar(unElemento) {
        unElemento.recibirAtaqueDe(self)
        poblacion = poblacion * 1.2
    }
}

class Mosquitos inherits Plaga {
  override method nivelDeDaño() = poblacion
  
  override method condicionAdicional() = (poblacion / 3) == 0
}