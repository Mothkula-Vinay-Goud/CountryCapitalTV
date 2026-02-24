//
//  CountryViewModel.swift
//  CountryCapitalTV
//
//  Created by Vinay Goud Mothkula on 2/23/26.
//

import Foundation

protocol CountryViewModelProtocol{
    func getDataFromServer() async
    func getCountyData(index: Int) -> APIResponse
    func getCountryCount() -> Int
}
class CountryViewModel: CountryViewModelProtocol{
    private var allData : [APIResponse] = []
    private var service: NetworkManagerProtocol?
    
    init(service: NetworkManagerProtocol? = nil){
        self.service = service
    }
    
    func getDataFromServer() async{
        allData = await service?.getDataFromServer(url: Url.baseUrl.rawValue) ?? []
    }
    
    func getCountyData(index: Int) -> APIResponse{
        return allData[index]
    }
    
    func getCountryCount() -> Int{
        return allData.count
    }
    
}
