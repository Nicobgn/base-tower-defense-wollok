import estructuras.*
import wollok.game.*

class Enemigo {
  var vida
  const danio
  const monedasOtorgadas
  var property position
  const camino
  const imagen
  var indiceEnCamino = 0
  var fueReclamado = false
  
  method image() = imagen
  
  method recibirDanio(cantidad, partida) {
    vida -= cantidad
    
    if (!self.estaVivo()) self.morir(partida)
  }
  
  method estaVivo() = vida > 0
  
  method actualizar(partida) {
    if (self.estaVivo()) self.accionSegunCorresponda(partida)
  }
  
  method accionSegunCorresponda(partida) {
    if (self.enDestinoFinal()) self.atacar(partida) else self.mover()
  }
  
  method enDestinoFinal() = position == camino.last()
  
  method mover() {
    if (indiceEnCamino < (camino.size() - 1)) {
      indiceEnCamino += 1
      position = camino.get(indiceEnCamino)
    }
  }
  
  method atacar(partida) {
    casaRosada.recibirDanio(danio)
    self.morir(partida)
  }
  
  method morir(partida) {
    if (!fueReclamado) {
      game.removeVisual(self)
      partida.obtenerMonedas(monedasOtorgadas)
      fueReclamado = true
    }
  }
  
  method invocar() {
    game.addVisual(self)
  }
}

class Pochita inherits Enemigo (imagen = "pochita.png") {
  
}

class SuperPochita inherits Enemigo (imagen = "superpochita.png") {
  
}

object creadorDeEnemigos {
  method generarEnemigo(dificultad, camino) {
    const enemigo = new Pochita(
      vida = 10 * dificultad,
      danio = 10 * dificultad,
      monedasOtorgadas = 10 * dificultad,
      camino = camino,
      position = camino.get(0)
    )
    
    enemigo.invocar()
    return enemigo
  }
  
  method generarMiniJefe(dificultad, camino) {
    const enemigo = new SuperPochita(
      vida = 30 * dificultad,
      danio = 20 * dificultad,
      monedasOtorgadas = 20 * dificultad,
      camino = camino,
      position = camino.get(0)
    )
    
    enemigo.invocar()
    return enemigo
  }
}