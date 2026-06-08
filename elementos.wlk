import plagas.*

class Hogar {
  var mugre
  const confort
  
  method esBueno() = (mugre * 2) <= confort
  
  method recibirAtaqueDe(unaPlaga) {
    mugre += unaPlaga.nivelDeDaño()
  }
}

class Huerta {
  var produccion
  
  method esBueno() = produccion > nivelDeCosechas.valor()
  
  method recibirAtaqueDe(unaPlaga) {
    produccion -=
     (unaPlaga.nivelDeDaño() * 0.1) + if (unaPlaga.trasmiteEnfermedad()) {
      return 10
    } else {
      return 0
    }  
  }
}

class Mascota {
  var salud
  
  method esBueno() = salud > 250
  method recibirAtaqueDe(unaPlaga) {
    if (unaPlaga.trasmiteEnfermedad()) {
        salud =- unaPlaga.nivelDeDaño().max(0)
    }
  }
}

class Barrio {
  const property elementos = []
  
  method esCopado() = self.cantidadDelementosBuenos() > (elementos.size() / 2)
  
  method cantidadDelementosBuenos() = elementos.count(
    { elemento => elemento.esBueno() }
  )
}

object nivelDeCosechas {
  var property valor = 10
}