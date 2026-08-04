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
            // celda.iconoImageView.image = UIImage(named: "icono_libro")
        } else {
            // Evitamos que las celdas 2 y 3 queden vacías y den error
            celda.tituloLabel.text = "Próximamente"
        }
            
        return celda
    }
}
