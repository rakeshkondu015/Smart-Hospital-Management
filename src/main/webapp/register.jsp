<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
    <title>Patient Registration | Smart Hospital</title>

    <!-- Bootstrap 4 CDN -->
    <link rel="stylesheet"
          href="https://maxcdn.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">

    <!-- Font Awesome Icons -->
    <link rel="stylesheet"
          href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">

    <style>
        body {
            background: linear-gradient(to right, #e3f2fd, #fff);
            min-height: 100vh;
        }

        .register-card {
            border-radius: 15px;
        }

        .form-control {
            border-radius: 10px;
        }

        .btn-custom {
            border-radius: 25px;
            font-weight: bold;
        }

        .patient-icon {
            font-size: 55px;
            color: #007bff;
        }
    </style>
</head>

<body>

<div class="container d-flex justify-content-center align-items-center"
     style="min-height: 100vh;">

    <div class="col-md-5">

        <div class="card register-card shadow-lg p-4">

            <!-- Header -->
            <div class="text-center mb-3">
                <i class="fa-solid fa-user-plus patient-icon"></i>
                <h3 class="font-weight-bold mt-2">Patient Registration</h3>
                <p class="text-muted">
                    Create your account to book appointments
                </p>
            </div>

            <hr>

            <!-- Registration Form -->
            <form action="PatientRegisterServlet" method="post">

                <!-- Full Name -->
                <div class="form-group">
                    <label><i class="fa fa-user"></i> Full Name</label>
                    <input type="text"
                           name="name"
                           class="form-control"
                           id="name"
                           placeholder="Enter Full Name"
                           required>
                </div>

                <!-- Email -->
                <div class="form-group">
                    <label><i class="fa fa-envelope"></i> Email</label>
                    <input type="text"
                           name="email"
                           id = "email"
                           class="form-control"
                           placeholder="Enter Email"
                          
                           required>
                           <label id="emailError"></label>
                </div>

                <!-- Password -->
                <div class="form-group">
                    <label><i class="fa fa-lock"></i> Password</label>
                    <input type="password"
                           name="password"
                           id ="password"
                           class="form-control"
                           placeholder="Create Password"
                           onblur="checkpassword()"
                           required>
                </div>
                
                 <!--Confirm Password -->
                <div class="form-group">
                    <label><i class="fa fa-lock"></i>Confirm Password</label>
                    <input type="password"
                           name="confirm password"
                           class="form-control"
                           id ="confirmpassword"
                           placeholder="ConfirmPassword"
                           onblur="checkpassword()"
                          
                           >
                            <label id="pwdcheck"></label>
                </div>

                <!-- Phone -->
                <div class="form-group">
                    <label><i class="fa fa-phone"></i> Phone</label>
                    <input type="text"
                           name="phone"
                           id="phone"
                           class="form-control"
                           placeholder="Enter Phone Number" maxlength=10 required>
                </div>

                <!-- Gender -->
                <div class="form-group">
                    <label><i class="fa fa-venus-mars"></i> Gender</label>
                    <select name="gender" class="form-control">
                        <option value="">Select Gender</option>
                        <option>Male</option>
                        <option>Female</option>
                    </select>
                </div>

                <!-- Age -->
                <div class="form-group">
                    <label><i class="fa fa-calendar"></i> Age</label>
                    <input type="number"
                           name="age"
                           class="form-control"
                           placeholder="Enter Age">
                </div>

                <!-- Register Button -->
                <button type="submit"
                        class="btn btn-success btn-block btn-custom">
                    <i class="fa fa-user-check"></i> Register
                </button>

            </form>

            <!-- Back Link -->
            <p class="text-center mt-3">
                Already Registered?
                <a href="login.jsp"><b>Login Here</b></a>
            </p>

        </div>

        <!-- Footer -->
        <p class="text-center text-muted mt-4">
            © 2026 Smart Hospital System | Patient Registration Portal
        </p>

    </div>
</div>

<script >

document.getElementById("name").addEventListener("keypress",onlyChars);

document.getElementById("phone").addEventListener("keypress",onlyNums);
document.getElementById("email").addEventListener("blur", validateEmail);

function onlyChars(event){
	var ch = event.which;
	
	if(!((ch==8) | (ch==32) | (ch>=65 && ch<=90) | (ch>=97 && ch<=127))){
		event.preventDefault();
	}
	
}
function validateEmail() {

    var email = document.getElementById("email").value;
    var error = document.getElementById("emailError");

    // Email Regular Expression
    var pattern = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;

    if (email === "") {
        error.innerHTML = "Email is Required";
        error.style.color = "red";
    }
    else if (!pattern.test(email)) {
        error.innerHTML = "Enter Valid Email Address";
        error.style.color = "red";
    }
    else {
        error.innerHTML = "Valid Email ✓";
        error.style.color = "green";
    }
}




function onlyNums(event){
	var ch = event.which;
	
	if(!((ch==8) || (ch>=48 && ch<=57))){
		event.preventDefault();
	} 
}

function checkpassword(){
	var password = document.getElementById("password").value;
	var confirmpassword = document.getElementById("confirmpassword").value;
	
	if(password =="" || confirmpassword==""){
        document.getElementById("pwdcheck").innerHTML="Password & confirm Password Required";
        document.getElementById("pwdcheck").style.color="red";
      }
	else if (password == confirmpassword) {
        document.getElementById("pwdcheck").innerHTML =
            "Passwords Matched ✓";
        document.getElementById("pwdcheck").style.color = "green";
    } 
      else{

          document.getElementById("pwdcheck").innerHTML="Password & Confirm Password are Not Matching";
          document.getElementById("pwdcheck").style.color="red";
        }

      }	





</script>

</body>
</html>
