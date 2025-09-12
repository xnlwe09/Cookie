//
//  LoginViewController.swift
//  Cookie
//
//  Created by 신주희 on 9/10/25.
//

import UIKit
import SnapKit
import Then

class LoginViewController: UIViewController {
    
    let titleLabel = UILabel().then {
        let text = "PiCK에 로그인하기"
        let attributed = NSMutableAttributedString(string: text)
        attributed.addAttribute(.foregroundColor, value: UIColor(hexCode: "9650FA"), range: (text as NSString).range(of: "PiCK"))
        attributed.addAttribute(.foregroundColor, value: UIColor.black, range: NSMakeRange(4, text.count - 4))
        $0.attributedText = attributed
        $0.adjustsFontSizeToFitWidth = true
        $0.numberOfLines = 1  // 한 줄로 제한
        $0.font = UIFont.systemFont(ofSize: 32, weight: .semibold)
    }
    
    let subtitleLabel = UILabel().then {
        $0.text = "PiCK 계정으로 로그인 해주세요."
        $0.textColor = UIColor(hexCode: "848287")
        $0.font = UIFont.systemFont(ofSize: 14, weight: .regular)
        $0.adjustsFontSizeToFitWidth = true
        $0.numberOfLines = 1
      //  $0.textColor = UIColor(named: "Main500")
    }
    
    let emailTextLabel = UILabel().then {
        $0.text = "이메일"
        $0.textColor = UIColor.black
        $0.font = UIFont.systemFont(ofSize: 16, weight: .regular)
        $0.adjustsFontSizeToFitWidth = true
        $0.numberOfLines = 1
    }
    
    let emailTextField = UITextField().then {
        $0.placeholder = "학교 이메일을 입력해주세요"
        $0.textColor = UIColor(hexCode: "8C8A8F")
        $0.autocapitalizationType = .none // 이메일은 대문자로 시작 안 함
        $0.keyboardType = .emailAddress
        $0.font = UIFont.systemFont(ofSize: 14, weight: .light)
        $0.backgroundColor = UIColor(hexCode: "F1F1F2")
        $0.layer.cornerRadius = 8
        $0.layer.masksToBounds = true
        
        let paddingView = UIView(frame: CGRect(x: 0, y: 0, width: 12, height: 0))
        $0.leftView = paddingView
        $0.leftViewMode = .always
        
        // 오른쪽 여백
        let rightPaddingView = UIView(frame: CGRect(x: 0, y: 0, width: 12, height: 0))
        $0.rightView = rightPaddingView
        $0.rightViewMode = .always
    }
    
    let passwordTextLabel = UILabel().then {
        $0.text = "비밀번호"
        $0.textColor = UIColor.black
        $0.font = UIFont.systemFont(ofSize: 16, weight: .regular)
        $0.adjustsFontSizeToFitWidth = true
        $0.numberOfLines = 1
    }
    
    let passwordTextField = UITextField().then {
        $0.placeholder = "비밀번호를 입력해주세요"
        $0.textColor = UIColor(hexCode: "8C8A8F")
        $0.isSecureTextEntry = true
        $0.font = UIFont.systemFont(ofSize: 14, weight: .light)
        $0.backgroundColor = UIColor(hexCode: "F1F1F2")
        $0.layer.cornerRadius = 8
        $0.layer.masksToBounds = true
        
        let paddingView = UIView(frame: CGRect(x: 0, y: 0, width: 12, height: 0))
        $0.leftView = paddingView
        $0.leftViewMode = .always
        
        // 오른쪽 여백
        let rightPaddingView = UIView(frame: CGRect(x: 0, y: 0, width: 12, height: 0))
        $0.rightView = rightPaddingView
        $0.rightViewMode = .always
    }
    
    let forgetLabel = UILabel().then {
        let text = "비밀번호를 잊어버리셨나요? 비밀번호 변경"
        let attributed = NSMutableAttributedString(string: text)
        
        // "비밀번호 변경" 부분 보라색
        let changeRange = (text as NSString).range(of: "비밀번호 변경")
        attributed.addAttribute(.foregroundColor, value: UIColor(hexCode: "9650FA"), range: changeRange)
        attributed.addAttribute(.underlineStyle, value: NSUnderlineStyle.single.rawValue, range: changeRange)
        
        // 나머지 글자는 회색
        attributed.addAttribute(.foregroundColor, value: UIColor(hexCode: "5C5A60"), range: NSMakeRange(0, changeRange.location))
        
        $0.attributedText = attributed
        $0.adjustsFontSizeToFitWidth = true
        $0.numberOfLines = 1
        $0.font = UIFont.systemFont(ofSize: 14, weight: .medium)
    }
    
    let loginButton = UIButton().then {
        $0.setTitle("로그인하기", for: .normal)
        $0.setTitleColor(.white, for: .normal)
        $0.backgroundColor = UIColor(hexCode: "E0CBFE")
        $0.layer.cornerRadius = 8
        $0.layer.masksToBounds = true
    }
    
    let signUpLabel = UILabel().then {
        let text = "PiCK 계정이 없으신가요? 회원가입"
        let attributed = NSMutableAttributedString(string: text)
        
        // "비밀번호 변경" 부분 보라색
        let changeRange = (text as NSString).range(of: "회원가입")
        attributed.addAttribute(.foregroundColor, value: UIColor(hexCode: "9650FA"), range: changeRange)
        attributed.addAttribute(.underlineStyle, value: NSUnderlineStyle.single.rawValue, range: changeRange)
        
        // 나머지 글자는 회색
        attributed.addAttribute(.foregroundColor, value: UIColor(hexCode: "5C5A60"), range: NSMakeRange(0, changeRange.location))
        
        $0.attributedText = attributed
        $0.adjustsFontSizeToFitWidth = true
        $0.numberOfLines = 1
        $0.font = UIFont.systemFont(ofSize: 14, weight: .medium)
    }
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .white
        
        
        
        view.addSubview(titleLabel)
        view.addSubview(subtitleLabel)
        view.addSubview(emailTextLabel)
        view.addSubview(emailTextField)
        view.addSubview(passwordTextLabel)
        view.addSubview(passwordTextField)
        view.addSubview(forgetLabel)
        view.addSubview(loginButton)
        view.addSubview(signUpLabel)
        
        
        
        titleLabel.snp.makeConstraints {
            $0.top.equalToSuperview().inset(124)
            $0.leading.equalToSuperview().inset(24)
            $0.width.equalTo(245)
            $0.height.equalTo(38)
        }
        
        subtitleLabel.snp.makeConstraints {
            $0.top.equalTo(titleLabel.snp.bottom).offset(12)
            $0.leading.equalToSuperview().inset(24)
            $0.width.equalTo(178)
            $0.height.equalTo(17)
        }
        
        emailTextLabel.snp.makeConstraints {
            $0.top.equalTo(subtitleLabel.snp.bottom).offset(50)
            $0.leading.equalToSuperview().inset(24)
            $0.width.equalTo(42)
            $0.height.equalTo(15)
        }
        
        emailTextField.snp.makeConstraints {
            $0.top.equalTo(emailTextLabel.snp.bottom).offset(8)
            $0.leading.equalToSuperview().inset(24)
            $0.trailing.equalToSuperview().inset(24)
           // $0.width.equalTo(342) 이미 leading이랑 trailing 있어서 할 필요 업슴
            $0.height.equalTo(40)
        }
        
        passwordTextLabel.snp.makeConstraints {
            $0.top.equalTo(emailTextField.snp.bottom).offset(40)
            $0.leading.equalToSuperview().inset(24)
            $0.width.equalTo(42)
            $0.height.equalTo(15)
        }
        
        passwordTextField.snp.makeConstraints {
            $0.top.equalTo(passwordTextLabel.snp.bottom).offset(8)
            $0.leading.equalToSuperview().inset(24)
            $0.trailing.equalToSuperview().inset(24)
            $0.height.equalTo(40)
        }
        
        forgetLabel.snp.makeConstraints {
            $0.top.equalTo(passwordTextField.snp.bottom).offset(12)
            $0.trailing.equalToSuperview().inset(24)
        }
        
        loginButton.snp.makeConstraints {
            $0.bottom.equalTo(view.safeAreaLayoutGuide).inset(28)
            $0.leading.equalToSuperview().inset(24)
            $0.trailing.equalToSuperview().inset(24)
            $0.height.equalTo(47)
        }
        
        signUpLabel.snp.makeConstraints {
            $0.bottom.equalTo(loginButton.snp.top).offset(-12)
            $0.leading.equalToSuperview().inset(24)
        }
    }
}
