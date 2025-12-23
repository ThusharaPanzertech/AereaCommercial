//
//  PageContentViewController.swift
//  JuiResidenceUser
//
//  Created by Thushara Harish on 24/11/22.
//

import UIKit

class PageContentViewController: UIViewController {
  
    var pageIndex: Int!
    var imageFile: String!
    var isToBlurBackground = false
    @IBOutlet weak var imageViewCoupon: UIImageView!
    @IBOutlet weak var imageViewBlur: UIImageView!
    @IBOutlet weak var bgView: UIView!
    var arrImages = [String]()
    var showDetail = false
    override func viewDidLoad() {
        super.viewDidLoad()

        // Do any additional setup after loading the view.
        self.imageViewCoupon.contentMode = .scaleAspectFit
        self.setUpUI()
        if isToBlurBackground == true{
            let blurEffect = UIBlurEffect(style: UIBlurEffect.Style.dark)
            let blurEffectView = UIVisualEffectView(effect: blurEffect)
            blurEffectView.frame = view.bounds
            blurEffectView.autoresizingMask = [.flexibleWidth, .flexibleHeight]
            bgView.addSubview(blurEffectView)
        }
    }

    override func didReceiveMemoryWarning() {
        super.didReceiveMemoryWarning()
        // Dispose of any resources that can be recreated.
    }
    @IBAction func actionShowPostImage(_ sender: UIButton){
        if showDetail == true{
            let imgPreviewVC = kStoryBoardMain.instantiateViewController(withIdentifier: "PhotoViewController") as! PhotoViewController
            let selectedIndex = self.pageIndex
            imgPreviewVC.arrayImages = arrImages//["\(self.filePath!)/" + defects.upload]
            imgPreviewVC.index = selectedIndex//sender.tag
            imgPreviewVC.modalPresentationStyle = .fullScreen
            self.present(imgPreviewVC, animated: false, completion: nil)
        }
        
    }
    //MARK: Set Up UI
    func setUpUI(){
        if let url1 = URL(string: "\(kImageFilePath)/" + self.imageFile) {
           // self.imgView_Profile.af_setImage(withURL: url1)
            self.imageViewCoupon.af_setImage(
                withURL: url1,
                placeholderImage: UIImage(named: "loader"),
                filter: nil,
                imageTransition: .crossDissolve(0.2)) { img in
                    if !(img is UIImage) && self.imageFile != ""{
                       
                        self.downloadImage(from: url1)
                    }
                }
            
           
            
           
        }
        else{
            self.imageViewCoupon.image = UIImage(named: self.imageFile)
        }
        //self.imageViewCoupon.image = UIImage(named: self.imageFile)
        
        if isToBlurBackground == true{
            if let url1 = URL(string: "\(kImageFilePath)/" + self.imageFile) {
               // self.imgView_Profile.af_setImage(withURL: url1)
                self.imageViewBlur.af_setImage(
                    withURL: url1,
                    placeholderImage: UIImage(named: "loader"),
                    filter: nil,
                    imageTransition: .crossDissolve(0.2)) { img in
                        if !(img is UIImage) && self.imageFile != ""{
                           
                            self.downloadImage(from: url1)
                        }
                    }
                
               
                
               
            }
            else{
                self.imageViewCoupon.image = UIImage(named: self.imageFile)
            }
        }
       
    }
    func getData(from url: URL, completion: @escaping (Data?, URLResponse?, Error?) -> ()) {
        URLSession.shared.dataTask(with: url, completionHandler: completion).resume()
    }
    func downloadImage(from url: URL) {
      // print("Download Started")
       getData(from: url) { data, response, error in
           guard let data = data, error == nil else { return }
           print(response?.suggestedFilename ?? url.lastPathComponent)
          // print("Download Finished")
           // always update the UI from the main thread
           DispatchQueue.main.async() { [weak self] in
               self?.imageViewCoupon!.image = UIImage(data: data)
               self?.imageViewCoupon!.image = UIImage(data: data)
               
               
               if self?.isToBlurBackground == true{
                   self?.imageViewBlur!.image = UIImage(data: data)
               }
           }
       }
   }

}
