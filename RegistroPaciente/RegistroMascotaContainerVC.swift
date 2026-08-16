import UIKit

class RegistroMascotaContainerVC: UIViewController {
    
    var pageViewController: UIPageViewController!
    var currentIndex = 0
    let sharedData = RegistroPacienteData()
    
    lazy var orderedViewControllers: [UIViewController] = {
        let storyboard = UIStoryboard(name: "Main", bundle: nil)
        
        let dueno = storyboard.instantiateViewController(withIdentifier: "DuenoVC") as! DuenoVC
        dueno.data = sharedData
        
        let mascota = storyboard.instantiateViewController(withIdentifier: "MascotaVC") as! MascotaVC
        mascota.data = sharedData
        
        let medico = storyboard.instantiateViewController(withIdentifier: "DatosMedicosVC") as! DatosMedicosVC
        medico.data = sharedData
        
        return [dueno, mascota, medico]
    }()
    
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        if segue.identifier == "EmbedPageVC" {
            pageViewController = segue.destination as? UIPageViewController
            
            if let first = orderedViewControllers.first {
                pageViewController.setViewControllers([first], direction: .forward, animated: true)
            }
        }
    }
    
    func goToNextPage() {
        guard currentIndex < orderedViewControllers.count - 1 else { return }
        currentIndex += 1
        pageViewController.setViewControllers(
            [orderedViewControllers[currentIndex]],
            direction: .forward,
            animated: true
        )
    }
    
    func goToPreviousPage() {
        guard currentIndex > 0 else { return }
        currentIndex -= 1
        pageViewController.setViewControllers(
            [orderedViewControllers[currentIndex]],
            direction: .reverse,
            animated: true
        )
    }
}
