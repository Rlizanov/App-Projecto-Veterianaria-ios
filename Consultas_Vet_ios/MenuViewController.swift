import UIKit

class MenuViewController: UIViewController {

    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
    }

} // <-- CIERRE DE LA CLASE PRINCIPAL

// LA EXTENSIÓN DEBE DECIR "MenuViewController"
extension MenuViewController: UICollectionViewDataSource, UICollectionViewDelegate {
        
    // 1. ¿Cuántos botones tendrá tu menú?
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return 4 // Por ejemplo: Pacientes, Diccionario, Sala Espera, Nube
    }
        
    // 2. ¿Qué va a mostrar cada botón?
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
            
        // Aquí usamos el identificador "MenuCell" del Storyboard
        let celda = collectionView.dequeueReusableCell(withReuseIdentifier: "MenuCell", for: indexPath) as! MenuCollectionViewCell
            
        // Configuramos el contenido dependiendo del número de celda
        if indexPath.row == 0 {
            celda.tituloLabel.text = "Mis Pacientes"
            celda.iconoImageView.image = UIImage(named: "pacientes")
        } else if indexPath.row == 1 {
            celda.tituloLabel.text = "Diccionario"
            celda.iconoImageView.image = UIImage(named: "diccionario")
        } else if indexPath.row == 2{
            celda.tituloLabel.text = "Buscar"
            celda.iconoImageView.image = UIImage(named: "lupa")
        } else {
            celda.tituloLabel.text = "Proximanente"
            celda.iconoImageView.image = UIImage(named: "obrero")
        }
            
        return celda
    }
    
    // 3. Función para detectar y controlar los clics
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        
        // indexPath.row nos dice qué número de celda tocó el usuario (0, 1, 2 o 3)
        if indexPath.row == 0 {
            // Si tocó la primera opción (Mis Pacientes), activamos el viaje manual
            performSegue(withIdentifier: "irAMisPacientes", sender: self)
        } else if indexPath.row == 1 {
            print("Tocaste Diccionario - Pantalla en construcción")
        } else if indexPath.row == 2 {
            print("Tocaste Buscar - Pantalla en construcción")
        } else {
            print("Tocaste Próximamente - Pantalla en construcción")
        }
    }
}
