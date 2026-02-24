//
//  NetworkManager.swift
//  CountryCapitalTV
//
//  Created by Vinay Goud Mothkula on 2/23/26.
//
import Foundation
protocol NetworkManagerProtocol{
    func getDataFromServer(url: String) async -> [APIResponse]
}
class NetworkManager: NetworkManagerProtocol{
    func getDataFromServer(url: String) async -> [APIResponse] {
        
        guard let serverUrl = URL(string: url) else {
            print("URL is Invalid ")
            return []
        }
        
        do {
            let (data,response) = try await URLSession.shared.data(from: serverUrl)
            
            if let serverResponse = response as? HTTPURLResponse, serverResponse.statusCode != 200 {
                print("Status Not 200")
                return []
            }
            
            let postList = try? JSONDecoder().decode([APIResponse].self, from: data)
            return postList ?? []
            
        }catch{
            print("Error Fetching Data")
            return []
        }
    }
}
