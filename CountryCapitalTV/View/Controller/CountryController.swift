//
//  ViewController.swift
//  CountryCapitalTV
//
//  Created by Vinay Goud Mothkula on 2/23/26.
//

import UIKit

class CountryController: UIViewController {

    var objTableView : UITableView?
    var objCountryViewModel : CountryViewModelProtocol?
    
    init(objCountryViewModel: CountryViewModelProtocol?){
        super.init(nibName: nil, bundle: nil)
        self.objCountryViewModel = objCountryViewModel
    }
    required init(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        print("Hello 1")
        view.backgroundColor = .white
        objTableView = UITableView()
        objTableView?.translatesAutoresizingMaskIntoConstraints = false
        objTableView?.register(CountryTableViewCell.self, forCellReuseIdentifier: "CountryTableViewCell")
        
        objTableView?.delegate = self
        objTableView?.dataSource = self
    
        
        setUpUI()
        Task{
            await objCountryViewModel?.getDataFromServer()
            await MainActor.run{
                objTableView?.reloadData()
            }
        }
    }
    func setUpUI(){
        guard let objTableView else {return}
        view.addSubview(objTableView)
        
        NSLayoutConstraint.activate([
            objTableView.topAnchor.constraint(equalTo: view.topAnchor),
            objTableView.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            objTableView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            objTableView.trailingAnchor.constraint(equalTo: view.trailingAnchor)
            ])
    }
}
extension CountryController: UITableViewDelegate, UITableViewDataSource{
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return objCountryViewModel?.getCountryCount() ?? 0
    }
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "CountryTableViewCell") as! CountryTableViewCell
        if let selectedCountry = objCountryViewModel?.getCountyData(index: indexPath.row) {
            cell.configure(selectedCountry: selectedCountry )
        }
        return cell
    }
}

