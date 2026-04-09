//
//  ViewController.swift
//  delegateApp
//
//  Created by Yerkegali Abubakirov on 09.04.2026.
//

import UIKit

class ViewController: UIViewController, UITableViewDelegate, UITableViewDataSource, addContactProtocol {
    
    var array: [String] = ["Contact1", "Contact2"]
    
    @IBOutlet weak var tableView: UITableView!
    
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
        
        tableView.dataSource = self
        tableView.delegate = self
        
    }

    func addContact(_ contact: String) {
        array.append(contact)
        tableView.reloadData()
    }
    
    @IBAction func plusButtonTapped(_ sender: Any) {
        guard let vc = storyboard?.instantiateViewController(withIdentifier: "SecondVC") as? SecondViewController else {
            return
        }
        
        vc.modalPresentationStyle = .overCurrentContext
        vc.delegate = self
        present(vc, animated: true)
        
    }
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return array.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        
        let cell = UITableViewCell(style: .default, reuseIdentifier: "cell")
        
        cell.textLabel?.text = array[indexPath.row]
        
        return cell
    }
    
    
}

