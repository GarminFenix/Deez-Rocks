import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart'; 
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'landscreen.dart';
import 'screen5.dart';


// screen 3 is the register screen!!!


class Screen3 extends StatefulWidget {
  Screen3({super.key});


  @override
  _Screen3State createState() => _Screen3State();
}


class _Screen3State extends State<Screen3> {
 
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color.fromRGBO(13, 169, 253, 1.0),
      body: Stack(
        children: [
          // large background boulder
          Align(
            alignment: Alignment(1.0, -0.8),
            child: SizedBox(
              width: 482,
              height: 785,
              child: Image.asset(
                'assets/images/large_back_boulder.png',
                fit: BoxFit.contain,
              ),
            ),
          ),
          // "Register" text
           Positioned(
            top: 140,
            left: 160,
            child: Text(
              "Register",
              style: TextStyle(
                fontFamily: 'KyivTypeTitling',
                color: const Color.fromARGB(255, 255, 255, 255),
                fontSize: 48,
                fontWeight: FontWeight.bold,
                decorationColor: Color.fromARGB(255, 255, 255, 255),
                decorationThickness: 1.0,
                // drop shadow effect
                shadows: [
                  Shadow(
                    offset: Offset(2.0, 2.0),
                    blurRadius: 3.0,
                    color: Color.fromARGB(255, 0, 0, 0),
                  ),
                ],
              ),
            ),
           ),


          // Back boulder, text and link
          Align(
            alignment: Alignment(-0.1, 1.0),
            child: Stack(
              children: [
                Image.asset(
                  'assets/images/boulder_link_sc1.png',
                  width: 184.0,
                  height: 184.0,
                ),
                Positioned(
                  top: 75,
                  left: 75,
                  // link to take to back to main/ LandScreen
                  child: GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) => const LandScreen()),
                      );
                    },
                    child: Text(
                      "Back",
                      style: TextStyle(
                        fontFamily: 'KyivTypeTitling',
                        color: const Color.fromARGB(255, 255, 255, 255),
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        // drop shadow effect
                        shadows: [
                          Shadow(
                            offset: Offset(2.0, 2.0),
                            blurRadius: 3.0,
                            color: Color.fromARGB(255, 0, 0, 0),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          //Registration Page
          const Positioned.fill(
            child: RegistrationPages(),
          )
        ],
    ),
    );
  }
}



//Widget for the registration pages i.e. profile, profile picture and forfeits
class RegistrationPages extends StatefulWidget {
   const RegistrationPages({super.key});


  @override
  _RegistrationPagesState createState() => _RegistrationPagesState();
}


class _RegistrationPagesState extends State<RegistrationPages> {
  late PageController _pageViewController;
  int _currentPageIndex = 0;
  bool _isPageChangeInProgress = false;




  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();



 
Future<bool> checkUsernameExists(String username) async{
  try {
    var snapshot = await FirebaseFirestore.instance.collection('users')
    .where('username', isEqualTo: username)
    .get();
    return snapshot.docs.isNotEmpty; //Returns true if username exists
  } catch (e) {
    print("Error checking username: $e");
    return false; //Returns false if error occurs
  }
}


// firebase logic for sign up form
  Future<UserCredential?> _signUp() async {
    if (_currentPageIndex == 0) {
      if (_formKey.currentState!.validate()) {
      try {
        String username = _usernameController.text.trim();


        bool usernameExists = await checkUsernameExists(username);
        if (usernameExists) {
          print("This username is not available. Please try another.");
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text("This username is not available. Please try another.")),
          );
          return null; //Stop registration if the username alreadey exists/is taken
        }




        UserCredential userCredential = await FirebaseAuth.instance
            .createUserWithEmailAndPassword(
          email: _emailController.text,
          password: _passwordController.text,
        );


        // Store the user information in Firestore
        await FirebaseFirestore.instance
            .collection('users')
            .doc(userCredential.user!.uid)
            .set({
          'email': _emailController.text,
          'username': username,
        });


        return userCredential;
      } on FirebaseAuthException catch (e) {
        if (e.code == 'weak-password') {
          print('The password provided is too weak.');
        } else if (e.code == 'email-already-in-use') {
          print('The account already exists for that email.');
        }
      } catch (e) {
        print(e);
      }
    }
    return null;
    }
    return null;
  }


  @override
  void initState() {
    super.initState();
    _pageViewController = PageController(initialPage: _currentPageIndex);
   
  }


  @override
  void dispose() {
    super.dispose();
    _pageViewController.dispose();
    _usernameController.dispose();
    _passwordController.dispose();
    _emailController.dispose();
  }


//Navigate to next page and sign-up
  void _nextPage() async {
    if (_isPageChangeInProgress) return;
    _isPageChangeInProgress = true;

    if (_currentPageIndex == 0) {
      UserCredential? userCredential = await _signUp();
      if (userCredential != null) {
        if (_currentPageIndex < 2) {
          setState(() {
            _currentPageIndex++;
            });
            _pageViewController.jumpToPage(
            _currentPageIndex);   
    }
    } 
   } else {
    if (_currentPageIndex < 2) {
      setState(() {
          _currentPageIndex++;
        });
        _pageViewController.jumpToPage(
        _currentPageIndex);
      
    } else {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => const Screen5()),
      );
    }
    }
    _isPageChangeInProgress = false;
  }


  void _previousPage(){
    if (_isPageChangeInProgress) return;
    _isPageChangeInProgress = true;
    if (_currentPageIndex > 0) {
     setState(() {
          _currentPageIndex--;
        });
         _pageViewController.jumpToPage(
        _currentPageIndex);
        
    } else {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => LandScreen()),
      );
    }
    _isPageChangeInProgress = false;
  }
 
  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
         children: [
          SizedBox(
            height: 350,
            child:PageView(
              controller: _pageViewController,
              onPageChanged: (index) {
                if (!_isPageChangeInProgress) {
                setState(() {
                  _currentPageIndex = index;
                });
              }
              },


             children: [
              CreateProfile(
                formKey: _formKey,
                emailController: _emailController,
                usernameController: _usernameController,
                passwordController: _passwordController,
                signUp: _signUp,
              ),
              UploadProfilePicture(),
              EnterForfeits(),
            ],
           ),
          ),
         
        //TEMPORARY BUTTON TO VIEW PAGES- NEEDS TO BE REMOVED
          ElevatedButton(
              onPressed: () async {
                if (_currentPageIndex < 2) {
                setState(() {
                  _currentPageIndex++;
                  _isPageChangeInProgress = true;
                });
                _pageViewController.jumpToPage(_currentPageIndex);
              };
              setState(() {
                _isPageChangeInProgress = false;
              });
              },
          child: Text("Temporary"),
         ),

          Padding(
            padding: const EdgeInsets.symmetric(vertical: 20),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                if (_currentPageIndex > 0)
                  ElevatedButton(
                    onPressed: _previousPage,
                    child: Row(
                      children: [
                        const Text ("Back"),
                      ],
                    ),
                  ),
                if ( _currentPageIndex < 2)
                 ElevatedButton(
                  onPressed: _nextPage,
                  child: Text("Next"),
                ),
              ],
            ),
          ),
      ],
    );
   }  
  }

  class CreateProfile extends StatefulWidget {
      const CreateProfile({
      super.key,
      required this.formKey,
      required this.emailController,
      required this.usernameController,
      required this.passwordController,
      required this.signUp,
     });


    final GlobalKey<FormState> formKey;
    final TextEditingController emailController;
    final TextEditingController usernameController;
    final TextEditingController passwordController;
    final Future<UserCredential?> Function() signUp;


    @override
    _CreateProfileState createState() => _CreateProfileState();
  }


  class _CreateProfileState extends State<CreateProfile> {
 
    @override
    Widget build(BuildContext context) {
      return Center(
        child: Column(
          children: [
          Align(
            alignment: Alignment(0.0, 0.0),
            child: Form(
              key: widget.formKey,
              child: Column(
               mainAxisSize: MainAxisSize.min,
                children: <Widget>[
                  Container(
                    width: 350,
                    height: 50,
                    padding: EdgeInsets.all(16.0),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(30),
                      border: Border.all(
                        color: Colors.white)),


                    child: TextFormField(
                      textAlign: TextAlign.center,
                      controller: widget.emailController,
                      decoration: InputDecoration(
                        label: Center(
                        child: Text('Email'),
                        ),
                        labelStyle: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter your email';
                        }
                        return null;
                      },
                    ),
                   ),
               
                  SizedBox(height: 20),


                  Container(
                    width: 350,
                    height: 50,
                    padding: EdgeInsets.all(16.0),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(30),
                      border: Border.all(
                        color: Colors.white)),


                    child: TextFormField(
                      controller: widget.usernameController,
                      decoration: InputDecoration(
                        label: Center(
                         child: Text('Username'),
                        ),
                          floatingLabelAlignment: FloatingLabelAlignment.center,
                          labelStyle: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter a username';
                        }
                        return null;
                      },
                    ),
                   ),


                   SizedBox(height: 20),


                    Container(
                      width: 350,
                      height: 50,
                      padding: EdgeInsets.all(16.0),
                      decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(30),
                      border: Border.all(
                        color: Colors.white)),


                          child: TextFormField(
                              controller: widget.passwordController,
                              decoration: InputDecoration(
                                label: Center(
                                  child: Text('Password'),
                                ),
                              floatingLabelAlignment: FloatingLabelAlignment.center,
                              labelStyle: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                              obscureText: true,
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return 'Please enter your password';
                                  }
                                  return null;
                                  },
                              ),
                           ),
                       
                          SizedBox(height: 20),


                          Container(
                            width: 200,
                            padding: EdgeInsets.all(16.0),
                            child: ElevatedButton(
                              onPressed: () async {
                                UserCredential? userCredential = await widget.signUp();
                                if (userCredential != null) {
                                   print("Navigating to screen5"); // error checking
                                     // Navigate to home screen, screen 5
                                     Navigator.push(
                                      context,
                                      MaterialPageRoute(builder: (context) => Screen5()),
                            );
                          }
                        },
                        child: Text('Sign Up'),
                      ),
                    ),
                  ],
                ),
              ),
              ),
          ],
        ),
        );
    }
  }
     
     


 class UploadProfilePicture extends StatefulWidget {
  const UploadProfilePicture({super.key});


  @override
  _UploadProfilePictureState createState() => _UploadProfilePictureState();
 }


  class _UploadProfilePictureState extends State<UploadProfilePicture> {
 
   
    @override
    Widget build(BuildContext context) {
      return Center(
        child: Container(
          child: const Text("Upload profile picture here"),
        ),
       
      );
    }
  }


class EnterForfeits extends StatefulWidget {
  const EnterForfeits({super.key});


  @override
  _EnterForfeitsState createState() => _EnterForfeitsState();
}


  class _EnterForfeitsState extends State<EnterForfeits> {
 
   
    @override
    Widget build(BuildContext context) {
      return Center(
        child: Container(
          child: const Text ("Enter forfeits here"),
          ),
      );
    }
  }
 
