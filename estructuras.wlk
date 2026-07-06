import direcciones.direcciones
import wollok.game.*
import enemigos.*

class Torre {
  var nivel = 1
  var danio
  var alcance
  var valorDeMejora
  const posicion
  const imagen
  
  method image() = imagen
  
  method position() = posicion
  
  method invocar() {
    game.addVisual(self)
  }
  
  method rango() = direcciones.rango(self.position(), alcance)
  
  method enemigosEnRango(enemigos) = enemigos.filter(
    { enemigo => self.rango().contains(enemigo.position()) }
  )
  
  method atacar(enemigos, partida) {
    self.enemigosEnRango(enemigos).forEach(
      { enemigo => enemigo.recibirDanio(danio, partida) }
    )
  }
  
  method mejorar(dificultad)
  
  method valorDeMejora() = valorDeMejora
}

class Obelisco inherits Torre (
  imagen = "obelisco.png",
  danio = 10,
  alcance = 1,
  valorDeMejora = 10
) {
  override method mejorar(dificultad) {
    if (((nivel % 5) == 0) && (alcance < 9)) {
      alcance += 1
    }
    
    danio += 5
    nivel += 1
    valorDeMejora += 5 * dificultad
  }
}

object creadorDeTorres {
  method generarObelisco(posicion) = new Obelisco(posicion = posicion)
}

object mapaDeTorres {
  const posiciones = [
    game.at(6, 11),
    game.at(10, 10),
    game.at(12, 13),
    game.at(13, 11),
    game.at(15, 9),
    game.at(13, 5),
    game.at(10, 7),
    game.at(9, 4),
    game.at(6, 7),
    game.at(2, 5),
    game.at(4, 2),
    game.at(7, 0),
    game.at(10, 1),
    game.at(13, 2),
    game.at(16, 0)
  ]
  
  method posiciones() = posiciones
  
  method tamaño() = posiciones.size()
  
  method primerPosicion() = posiciones.first()
  
  method ultimaPosicion() = posiciones.last()
}

object cursorDeTorres {
  var posicion = mapaDeTorres.primerPosicion()
  var indicePosicion = 0
  
  method image() = "cursor.png"
  
  method position() = posicion
  
  method moverSiguiente() {
    indicePosicion += 1
    
    if (indicePosicion >= mapaDeTorres.tamaño()) {
      indicePosicion = 0
    }
    
    posicion = mapaDeTorres.posiciones().get(indicePosicion)
  }
  
  method moverAnterior() {
    indicePosicion -= 1
    
    if (indicePosicion < 0) {
      indicePosicion = mapaDeTorres.tamaño() - 1
    }
    
    posicion = mapaDeTorres.posiciones().get(indicePosicion)
  }
  
  method reiniciar() {
    posicion = mapaDeTorres.primerPosicion()
    indicePosicion = 0
  }
}

object casaRosada {
  var vida = 50
  
  method reiniciar() {
    vida = 50
  }
  
  method recibirDanio(cantidad) {
    vida -= cantidad
  }
  
  method estaViva() = vida > 0
}