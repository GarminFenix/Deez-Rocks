import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart'; 
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'landscreen.dart';
import 'screen5.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:io';
import 'package:path/path.dart' as path;
import 'package:camera/camera.dart';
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
            alignment: Alignment(-0.1, -0.77),
            child: SizedBox(
              width: 635.w,
              height: 635.h,
              child: Image.asset(
                'assets/images/large_back_boulder.png',
                fit: BoxFit.contain,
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
                  width: 184.0.w,
                  height: 184.0.h,
                ),
                Positioned(
                  top: 75.h,
                  left: 75.w,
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
  int _currentPageIndex = 0;   //Track registration step
  bool _isPageChangeInProgress = false;
  File? _profilePicture;  //Placeholder for uploaded profile picture
  bool _uploading = false;


  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

 @override
  void initState() {
    super.initState();
    _pageViewController = PageController(initialPage: _currentPageIndex);
    _checkRegistrationState();
   
  }

 //Function checking if username exists in Firebase
Future<bool> checkUsernameExists(String username) async{
  try {
    var snapshot = await FirebaseFirestore.instance
      .collection('users')
      .where('username', isEqualTo: username)
      .get();

    return snapshot.docs.isNotEmpty; //Returns true if username exists
  } catch (e) {
    print("Error checking username: $e");
    return false; //Returns false if error occurs
  }
}


// User registration with Firebase and store data in Firestore
  Future<UserCredential?> _signUp() async {
    if (_currentPageIndex == 0) {
      if (_formKey.currentState!.validate()) {
      try {
        String username = _usernameController.text.trim();
        bool usernameExists = await checkUsernameExists(username);
        if (usernameExists) {
          print("This username is not available. Please try again.");
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text("This username is not available. Please try again."),
            ),
          );
          return null; //Stop registration if the username alreadey exists/is taken
        }

      //Creates user account with Firebase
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
          'registrationStep': 1,  //Step 1 complete
        });


        return userCredential;
        //Handling FireBase Auth errors
      } on FirebaseAuthException catch (e) {
        if (e.code == 'weak-password') {
          print('The password provided is too weak.');
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('The password provided is too weak.')),
          );

        } else if (e.code == 'email-already-in-use') {
          print('The account already exists for that email.');
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('The account already exists for that email')),
          );
        }
      } catch (e) {
        print('An error occurred: $e');
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("An error occurred: $e")),
        );
      }
    }
    }
    return null;
  }


  //Check whether user is logged in
  Future<void> _checkRegistrationState() async{
  try {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) {
      print('No user is logged in');
      return;
    }
      DocumentSnapshot userDoc = await FirebaseFirestore.instance
      .collection('users')
      .doc(user.uid)
      .get();


    if(userDoc.exists) {
      Map<String, dynamic> userData = userDoc.data() as Map<String, dynamic>;
      if (userData.containsKey('registrationStep')) {
        int step = userData['registrationStep'];

        if(step >= 1) {
          setState(() {
            _currentPageIndex = step;
          });
          _pageViewController.jumpToPage(step);
        }
      }
    }
  } catch (e) {
    print('Error checking registration state: $e');
  }
  }


//Navigate to next page and sign-up
  void _nextPage() async {
    if (_isPageChangeInProgress) return;
    _isPageChangeInProgress = true;

    try {
      switch (_currentPageIndex) {
        case 0:
         UserCredential? userCredential = await _signUp();
         if (userCredential != null) {

          await FirebaseFirestore.instance
            .collection('users')
            .doc(userCredential.user!.uid)
            .update({'registrationStep': 1});
          _currentPageIndex++;
         }
         break;


         case 1:
         if (_profilePicture == null) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Please select a profile picture.')),
          );
          return;
         }
          bool success = await _uploadPictureToFirebase(_profilePicture!);
          if (!success) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text('Failed to upload profile picture. Please try again.')),
            );
           } else {
           _currentPageIndex++;
           }
          break;
        
  
         case 2:
          String userId = FirebaseAuth.instance.currentUser!.uid;
          await FirebaseFirestore.instance
            .collection('users')
            .doc(userId)
            .update({
              'registrationComplete': true,
              'registrationStep': 3,
            });
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(
            builder: (context) => const Screen5(),
            ),
      );
      break;
    }
    _pageViewController.jumpToPage(_currentPageIndex);
    } finally {
    _isPageChangeInProgress = false;
  }
  }


//Navigating to previous registration step
  void _previousPage() {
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
          builder: (context) => LandScreen(),
          ),
      );
    }
    _isPageChangeInProgress = false;
  }

  //Saving forfeits to Firebase
  Future<void> _saveForfeits(String forfeit1, String forfeit2, String forfeit3) async {
    try {
      final user = FirebaseAuth.instance.currentUser;
      if (user != null) {
        await FirebaseFirestore.instance.collection('users').doc(user.uid).update({
          'forfeit1': forfeit1,
          'forfeit2': forfeit2,
          'forfeit3': forfeit3,
          'registrationStep': 3,
        });
        print('Forfeits saved successfully.');
      } else {
        print('Error: User not authenticated.');
      }
    } catch (e) {
      print('Error saving forfeits: $e');
    }
  }

   //Upload to Firebase
     Future<bool> _uploadPictureToFirebase(File image) async {
      try {
        setState(() {
          _uploading = true;
        });

        final user = FirebaseAuth.instance.currentUser;
        if(user == null) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('User is not authenticated. Please log in')),
          );
          setState(() {
            _uploading = false;
          });
          return false;
        }

          final String userId = user.uid;
          //Unique filename
          final String fileName = 'profilePicture_${DateTime.now().millisecondsSinceEpoch}.${path.extension(image.path)}';
          //Reference to Firebase
          final storageRef= FirebaseStorage.instance.ref().child('profiletest/$userId/$fileName');

          //Upload to Firebase
          final UploadTask uploadTask = storageRef.putFile(image);
          final TaskSnapshot snapshot = await uploadTask;

          //Get download url of uploaded file
          final String downloadUrl = await snapshot.ref.getDownloadURL();


          await FirebaseFirestore.instance.collection('users').doc(user.uid).update({
            'profileTestUrl': downloadUrl,
            'registrationStep': 2,
          });


        setState(() {
          _uploading = false;
        });

          return true;
        } catch (e) {
          print('Error uploading profile picture: $e');
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Failed to upload profile picture. Error: $e')),
        );
          setState(() {
            _uploading = false;
          });
          return false;
        }
     }

 
  @override
  Widget build(BuildContext context) {
    return Stack(
       children: [
        Align(
          alignment: Alignment(0.0, -0.1),
            child: SizedBox(
              height: 400.h,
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
              UploadProfilePicture(
                onImagePicked: (File image) {
                  setState(() {
                    _profilePicture= image;
                });
                },
              ),
              EnterForfeits(
                onSave: (forfeit1, forfeit2, forfeit3) async {
                  await _saveForfeits(forfeit1, forfeit2, forfeit3);
                  _nextPage();
                },
              ),
            ],
          ),
          ),
        ),

           if (_uploading)
             Center(
                child: CircularProgressIndicator(), 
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
                
              setState(() {
                _isPageChangeInProgress = false;
              });
              }
              },
          child: Text("Temporary"),
         ),
          
          
            Align(
              alignment: Alignment(-1.25, 1.0),
              child: Stack(
                clipBehavior: Clip.none,
                children: [
                  Image.asset(
                    'assets/images/boulder_link_sc1.png',
                      width: 184.w,
                      height: 184.h,
                     ),
                      Positioned(
                        top: 90.w,
                        left: 60.h,
                        child: ElevatedButton(
                          onPressed: _previousPage,
                          style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.transparent,
                              shadowColor: Colors.transparent,
                              padding: EdgeInsets.zero),
                            child: const Text(
                              "Back",
                              style: TextStyle(
                                fontFamily: 'KyivTypeTitling',
                                color: Color.fromARGB(255, 255, 255, 255),
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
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


                 
                  Align(
                  alignment: Alignment(1.0, 1.0),
                    child: Stack(
                    clipBehavior: Clip.none,
                    children: [
                     Image.asset(
                      'assets/images/boulder_link_sc1.png',
                      width: 184.w,
                      height: 184.h,
                     ),
                        Positioned(
                          top: 75.h,
                          left: 75.w,
                          child: ElevatedButton(
                            onPressed: _nextPage,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.transparent,
                              shadowColor: Colors.transparent,
                              padding: EdgeInsets.zero),
                            child: const Text(
                              "Next",
                              style: TextStyle(
                                fontFamily: 'KyivTypeTitling',
                                color: Color.fromARGB(255, 255, 255, 255),
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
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
      return Stack(
          children: [
            Align(
              alignment: Alignment.center,
             child: Form(
              key: widget.formKey,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: <Widget>[
                  Container(
                    width: 330.w,
                    height: 40.h,
                    padding: EdgeInsets.all(16.0),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(30),
                      color: const Color.fromARGB(60, 82, 170, 214),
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
               
                  SizedBox(height: 40.h),


                  Container(
                    width: 330.w,
                    height: 40.h,
                    padding: EdgeInsets.all(16.0),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(30),
                      color: const Color.fromARGB(60, 82, 170, 214),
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


                   SizedBox(height: 40.h),


                    Container(
                      width: 330.w,
                      height: 40.h,
                      padding: EdgeInsets.all(16.0),
                      decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(30),
                      color: const Color.fromARGB(60, 82, 170, 214),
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
                  ],
                ),
              ),
            ),
          ],
        );
    }
  }
    


 class UploadProfilePicture extends StatefulWidget {
  const UploadProfilePicture({super.key, required this.onImagePicked});
  final Function(File) onImagePicked;
  
  


  @override
  _UploadProfilePictureState createState() => _UploadProfilePictureState();
 }

  class _UploadProfilePictureState extends State<UploadProfilePicture> {
     File? _image;
     String? _downloadUrl;
     final ImagePicker _picker = ImagePicker();
     CameraController? _cameraController;
     List<CameraDescription> cameras = [];



    @override
    void initState() {
      super.initState();
      _initialiseCameras();
    }

    
   
  Future<void> _initialiseCameras() async {
  try {
    // Get a list of available cameras
    cameras = await availableCameras();

  
    if (cameras.isNotEmpty) {
      _cameraController = CameraController(
        cameras[0], 
        ResolutionPreset.medium,
      );

      // Initialize the controller
      await _cameraController!.initialize();
      setState(() {}); 
    } else {
      print('No cameras available');
    }
  } catch (e) {
    print('Error initializing camera: $e');
  }
}

@override
    void dispose() {
      _cameraController?.dispose();
      super.dispose();
    }


    //Choosing a profile picture
     Future<void> uploadProfilePicture(ImageSource source) async {
      try {
        if (source == ImageSource.camera) {
          if (_cameraController != null && _cameraController!.value.isInitialized) {
            final XFile? chosenPicture = await _cameraController!.takePicture();

            if (chosenPicture != null && chosenPicture.path.isNotEmpty) {
            setState(() {
              _image = File(chosenPicture.path);
            });
        } else {
          print('Picture could not be captured');
        }
      } else {
          print('Camera not initilaised');
        }
      } else if (source == ImageSource.gallery) {
        final XFile? chosenPicture = await _picker.pickImage(source: source);
        if (chosenPicture != null) {
          setState(() {
            _image = File(chosenPicture.path);
          });
        }
      }
        if (_image != null) {
          widget.onImagePicked(_image!);
      }
   } catch (e) {
    print('Error picking profile picture: $e');
     
   }
  }
   
       

    
    @override
    Widget build(BuildContext context) {
      return Stack(
        children: [
          Align(
            alignment: Alignment(0.0, -0.7),
             child: const Text(
              "   Upload your\n profile picture",
              style: TextStyle(
                fontFamily: "KyivTypeTitling",
                color: Color.fromARGB(255, 255, 255, 255),
                fontSize: 32,
                fontWeight: FontWeight.w500,
             ),
           ),
          ),

        
          if (_downloadUrl != null)
           Align(
            alignment: Alignment(0.0, 0.7),
            child: Image.network(
             _downloadUrl!, // Display the image if the download URL is set
             height: 150,
             width: 150,
              fit: BoxFit.cover,
            ),
           ),


        if (_image != null)
          Align(
            alignment: Alignment(0.0, 0.10),
            child: ClipRRect(
              child: Image.file(
                _image!,
                height: 150.h,
                width: 150,
                fit: BoxFit.cover
              ),
            ),
          ),


          if (_cameraController != null && _cameraController!.value.isInitialized)
             Align(
                alignment: Alignment(0.0, 0.5),
                 child: SizedBox(
                  width: 300.w,
                  height: 300.h,
                    child: CameraPreview(_cameraController!),
                 ),
             ),


           ElevatedButton(
            child: const Text('Select from gallery'),
            onPressed: () {
              uploadProfilePicture(ImageSource.gallery);
            }
           ),

           ElevatedButton(
            child: const Text('Take photo'),
            onPressed: () {
              uploadProfilePicture(ImageSource.camera);
            }
           ),
        ],
      );
    }
  }
  


class EnterForfeits extends StatefulWidget {
  final Function(String forfeit1, String forfeit2, String forfeit3) onSave;
  const EnterForfeits({super.key, required this.onSave});

  @override
  _EnterForfeitsState createState() => _EnterForfeitsState();
}

  class _EnterForfeitsState extends State<EnterForfeits> {
    final TextEditingController _forfeit1Controller = TextEditingController();
    final TextEditingController _forfeit2Controller = TextEditingController();
    final TextEditingController _forfeit3Controller = TextEditingController();
    String? _errorMessage;


    void _validateAndSave() {
      if (_forfeit1Controller.text.isEmpty ||
          _forfeit2Controller.text.isEmpty ||
          _forfeit3Controller.text.isEmpty) {
            setState(() {
              _errorMessage = 'Please enter all 3 forfeits to proceed.';
            });
          } else {
            setState(() {
              _errorMessage = null;
            });
            widget.onSave(
              _forfeit1Controller.text.trim(),
              _forfeit2Controller.text.trim(),
              _forfeit3Controller.text.trim(),
            );
          }
    }
 
    @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        TextField(
          controller: _forfeit1Controller,
          decoration: const InputDecoration(labelText: 'Enter your first forfeit'),
        ),
        TextField(
          controller: _forfeit2Controller,
          decoration: const InputDecoration(labelText: 'Enter your second forfeit'),
        ),
        TextField(
          controller: _forfeit3Controller,
          decoration: const InputDecoration(labelText: 'Enter your third forfeit'),
        ),
        if (_errorMessage != null)
          Text(
            _errorMessage!,
            style: const TextStyle(color: Colors.red),
          ),
        ElevatedButton(
          onPressed: _validateAndSave,
          child: const Text('Save Forfeits'),
        ),
      ],
    );
  }
}
