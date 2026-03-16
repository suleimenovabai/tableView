//
//  TableViewController.swift
//  tableView
//
//  Created by Абай Сулейменов on 15.03.2026.
//

import UIKit

class TableViewController: UITableViewController {
    
    var arraySongs = [Songs(name: "Sing For the Moment", artist: "Eminem", image: "Eminem"),
                      Songs(name: "No Pole", artist: "Don Toliver", image: "DonToliver"),
                      Songs(name: "Yebba's Heartbreak", artist: "Drake", image: "Drake"),
                      Songs(name: "EoO", artist: "Bad Bunny", image: "BadBunny"),
                      Songs(name: "Stronger", artist: "Kanye West", image: "Kanye")]
    
    override func viewDidLoad() {
        super.viewDidLoad()

        // Uncomment the following line to preserve selection between presentations
        // self.clearsSelectionOnViewWillAppear = false

        // Uncomment the following line to display an Edit button in the navigation bar for this view controller.
        // self.navigationItem.rightBarButtonItem = self.editButtonItem
    }

//    @IBAction func addSongs(_ sender: Any) {
//        arraySongs.append(Songs(name: "Username", artist: "Usersurname", image: "avatar"))
//        
//        tableView.reloadData()
//    }
    @IBAction func addSong(_ sender: Any) {
        arraySongs.append(Songs(name: "Username", artist: "Usersurname", image: "avatar"))
        
        tableView.reloadData()
    }
    // MARK: - Table view data source

    override func numberOfSections(in tableView: UITableView) -> Int {
        // #warning Incomplete implementation, return the number of sections
        return 1
    }

    override func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        // #warning Incomplete implementation, return the number of rows
        return arraySongs.count
    }

    
    override func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "Cell", for: indexPath)

        // Configure the cell...
        
        let label = cell.viewWithTag(1001) as! UILabel
        label.text = arraySongs[indexPath.row].name
        
        let labelSurnames = cell.viewWithTag(1002) as! UILabel
        labelSurnames.text = arraySongs[indexPath.row].artist
        
        let imageView = cell.viewWithTag(1003) as! UIImageView
        imageView.image = UIImage(named: arraySongs[indexPath.row].image)

        return cell
    }
    
    override func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 91
    }
    
    override func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        let vc = storyboard?.instantiateViewController(withIdentifier: "ViewController") as! ViewController
        
        vc.song = arraySongs[indexPath.row]
        
        navigationController?.showDetailViewController(vc, sender: self)
        
        //navigationController?.show(vc, sender: self)
    }

    /*
    // Override to support conditional editing of the table view.
    override func tableView(_ tableView: UITableView, canEditRowAt indexPath: IndexPath) -> Bool {
        // Return false if you do not want the specified item to be editable.
        return true
    }
    */

    
    // Override to support editing the table view.
    override func tableView(_ tableView: UITableView, commit editingStyle: UITableViewCell.EditingStyle, forRowAt indexPath: IndexPath) {
        if editingStyle == .delete {
            // Delete the row from the data source
            
            arraySongs.remove(at: indexPath.row)
            
            tableView.deleteRows(at: [indexPath], with: .fade)
        } else if editingStyle == .insert {
            // Create a new instance of the appropriate class, insert it into the array, and add a new row to the table view
        }    
    }
    

    /*
    // Override to support rearranging the table view.
    override func tableView(_ tableView: UITableView, moveRowAt fromIndexPath: IndexPath, to: IndexPath) {

    }
    */

    /*
    // Override to support conditional rearranging of the table view.
    override func tableView(_ tableView: UITableView, canMoveRowAt indexPath: IndexPath) -> Bool {
        // Return false if you do not want the item to be re-orderable.
        return true
    }
    */

    /*
    // MARK: - Navigation

    // In a storyboard-based application, you will often want to do a little preparation before navigation
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        // Get the new view controller using segue.destination.
        // Pass the selected object to the new view controller.
    }
    */

}
