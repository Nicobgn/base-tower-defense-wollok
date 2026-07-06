object direcciones {
  method mover(position, desplazamientoX, desplazamientoY) {
    var nuevaPosicion = position
    
    if (desplazamientoY > 0) {
      nuevaPosicion = nuevaPosicion.up(desplazamientoY)
    }
    
    if (desplazamientoY < 0) {
      nuevaPosicion = nuevaPosicion.down(-desplazamientoY)
    }
    
    if (desplazamientoX > 0) {
      nuevaPosicion = nuevaPosicion.right(desplazamientoX)
    }
    
    if (desplazamientoX < 0) {
      nuevaPosicion = nuevaPosicion.left(-desplazamientoX)
    }
    
    return nuevaPosicion
  }
  
  method recorrerFila(position, desplazamientoX, desplazamientoY, alcance) {
    if (desplazamientoX > alcance) {
      return []
    }
    
    return [
      self.mover(position, desplazamientoX, desplazamientoY)
    ] + self.recorrerFila(
      position,
      desplazamientoX + 1,
      desplazamientoY,
      alcance
    )
  }
  
  method recorrerArea(position, desplazamientoY, alcance) {
    if (desplazamientoY > alcance) {
      return []
    }
    
    return self.recorrerFila(
      position,
      -alcance,
      desplazamientoY,
      alcance
    ) + self.recorrerArea(position, desplazamientoY + 1, alcance)
  }
  
  method rango(position, alcance) = self.recorrerArea(
    position,
    -alcance,
    alcance
  )
}