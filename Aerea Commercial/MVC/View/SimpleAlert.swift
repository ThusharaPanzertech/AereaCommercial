//
//  SimpleAlert.swift
//  JuiResidenceUser
//
//  Created by Thushara Harish on 04/08/23.
//

import UIKit


class SimpleAlert: UIView {
    @IBOutlet weak var view_Background: UIView!
    @IBOutlet weak var btn_Ok: UIButton!
    @IBOutlet weak var lbl_Message: UILabel!
    @IBOutlet weak var img_Icon: UIImageView!
    fileprivate var parentView: UIView?
    
    class var getInstance: SimpleAlert{
        
        let obj = Bundle.main.loadNibNamed("SimpleAlert",
                                           owner: self,
                                           options: nil)
        return obj![0] as! SimpleAlert
    }
  
    open func showInView(_ view: UIView?, title: String){
        self.parentView = view
        view_Background.layer.cornerRadius = 25.0
        view_Background.layer.masksToBounds = true
        btn_Ok.addShadow(offset: CGSize.init(width: 0, height: 3), color: UIColor.lightGray, radius: 3.0, opacity: 0.35)
       
        btn_Ok.layer.cornerRadius = 8.0
        
        if title != ""{
            lbl_Message.text = title
        }
        
        
        self.frame = CGRect(x: 0, y: 0, width: kScreenSize.width, height: kScreenSize.height)//view!.bounds
        view!.bringSubviewToFront(self)
       // view?.addSubview(self)
        kAppDelegate.window!.addSubview(self)
    }
    func closeAlert(){
        self.removeFromSuperview()
       // self.removeView()
    }
    func removeView(){
        var frameRect = self.frame
        
        if let parent = parentView{
            frameRect.origin.y = parent.frame.origin.y - self.frame.height
        }
        
        self.frame = frameRect
        
        //Close wall menu
        let transition = CATransition()
        transition.duration = 0.5
        transition.type = CATransitionType.push
        transition.subtype = CATransitionSubtype.fromBottom
        
        self.layer.add(transition,
                       forKey: kCATransition)
        
        self.delay(0.5) {
            self.removeFromSuperview()
        }
    }
    
    fileprivate func delay(_ delay:Double, closure:@escaping ()->()) {
        DispatchQueue.main.asyncAfter(
            deadline: DispatchTime.now() + Double(Int64(delay * Double(NSEC_PER_SEC))) / Double(NSEC_PER_SEC), execute: closure)
    }
    @IBAction func actionOk(_ sender: UIButton) {
        
            self.closeAlert()
        
    }
  
   
}
