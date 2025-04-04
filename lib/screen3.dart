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
import 'package:permission_handler/permission_handler.dart';
import 'database.dart';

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
      resizeToAvoidBottomInset: false, // Prevent layout from resizing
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
          /*Align(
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
          ),*/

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
  bool _isConfirmed = false;
  String _forfeit1 = '';
  String _forfeit2 = '';
  String _forfeit3 = '';
  late BuildContext _storedContext;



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

  @override
  void dispose() {
    _pageViewController.dispose();
    _emailController.dispose();
    _usernameController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

// store the context for later use to avoid ancestor fault
@override
void didChangeDependencies() {
  super.didChangeDependencies();
  // Store the context safely
  _storedContext = context;
}


 //Function checking if username exists in Firebase
Future<bool> checkUsernameExists(String username) async{
  try {
    if (username.trim().isEmpty) {
      print('Username cannot be empty');
      return true;
    }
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


// User registration with Firebase and store data in Firestore using databaseservice
Future<UserCredential?> _signUp() async {
  if (_currentPageIndex == 0) {
    if (_formKey.currentState!.validate()) {
      try {
        String username = _usernameController.text.trim();
        bool usernameExists = await checkUsernameExists(username);
        if (usernameExists) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text("This username is not available. Please try again."),
            ),
          );
          return null; // Stop registration if the username is already taken
        }

        // Create user account with Firebase
        UserCredential userCredential = await FirebaseAuth.instance
            .createUserWithEmailAndPassword(
          email: _emailController.text,
          password: _passwordController.text,
        );

        // Initialize DatabaseService and store user information
        DatabaseService databaseService = DatabaseService(uid: userCredential.user!.uid);
        await databaseService.updateUserData(
          username,
          "", // Default empty profile picture
          "Forfeit placeholder 1", // Default forfeits
          "Forfeit placeholder 2",
          "Forfeit placeholder 3",
          "last opponent placeholder",
          30, //  rockDollars
          [], // spoolsMade 
          [], // spoolsToVerify 
          [], // previousOpponents 
          [], // comments
          false, // isAvailable
          false, // isSearching
          "", // status
          "" //matchedwith

        );

        return userCredential;
      } on FirebaseAuthException catch (e) {
        if (e.code == 'weak-password') {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('The password provided is too weak.')),
          );
        } else if (e.code == 'email-already-in-use') {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('The account already exists for that email')),
          );
        }
      } catch (e) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("An error occurred: $e")),
        );
      }
    }
  }
  return null;
}



  //Check whether user is logged in. Updated to use databasesevice
Future<void> _checkRegistrationState() async {
  try {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) return;

    // Use DatabaseService to fetch user data
    DatabaseService databaseService = DatabaseService(uid: user.uid);
    DocumentSnapshot userDoc = await databaseService.playerProfiles.doc(user.uid).get();

    if (userDoc.exists && userDoc.data() != null) {
      Map<String, dynamic> userData = userDoc.data() as Map<String, dynamic>;
      if (userData.containsKey('registrationStep')) {
        int? step = userData['registrationStep'] as int?;
        final int totalPages = 2;

        if (step != null && step >= 1 && step < totalPages) {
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



//Navigate to next page and sign-up. Updated to use databaseservice
void _nextPage() async {
  if (_isPageChangeInProgress) return;
  _isPageChangeInProgress = true;

  try {
    switch (_currentPageIndex) {
      case 0: // Register User
        UserCredential? userCredential = await _signUp();
        if (userCredential != null) {
          DatabaseService databaseService = DatabaseService(uid: userCredential.user!.uid);
          await databaseService.updateUserData(
            _usernameController.text,
            "", // Default profile picture
            "Forfeit placeholder 1",
            "Forfeit placeholder 2",
            "Forfeit placeholder 3",
            "last opponent placeholder",
            30,
            [], [], [], [],
            false, // isAvailable
      false, // isSearching
      "", // status
      "" //matchedwith
          );
          _currentPageIndex++;
        }
        break;

      case 1: // Upload Profile Picture
        if (_profilePicture != null) {
          bool success = await _uploadPictureToFirebase(_profilePicture!);
          if (!success) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Failed to upload profile picture. Please try again.')),
            );
            return;
          }
        }
        _currentPageIndex++;
        break;

      case 2: // Save Forfeits
        if (_forfeit1.isEmpty || _forfeit2.isEmpty || _forfeit3.isEmpty) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Please enter all 3 forfeits to proceed')),
          );
          _isPageChangeInProgress = false;
          return;
        }

        if (!_isConfirmed) {
          await _showForfeitRules();
          _isPageChangeInProgress = false;
          return;
        }

        await _saveForfeits(_forfeit1, _forfeit2, _forfeit3);

        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (context) => Screen5(uid: FirebaseAuth.instance.currentUser!.uid),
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
  



  //Saving forfeits to Firebase. Updated to use databaseservice to handle firestore updates
Future<void> _saveForfeits(String forfeit1, String forfeit2, String forfeit3) async {
  try {
    final user = FirebaseAuth.instance.currentUser;
    if (user != null) {
      // Fetch the user's Firestore document
      final DocumentSnapshot userDoc = await FirebaseFirestore.instance
          .collection('player profiles')
          .doc(user.uid)
          .get();

      // Properly cast the `data()` method result to `Map<String, dynamic>`
      final Map<String, dynamic>? userData = userDoc.data() as Map<String, dynamic>?;

      // Extract the profilePicture URL from the Firestore document
      final String? profilePictureUrl = userData?['profilePicture'];

      // Update Firestore with the profilePicture URL and forfeits
      DatabaseService databaseService = DatabaseService(uid: user.uid);
      await databaseService.updateUserData(
        _usernameController.text, // Use existing username
        profilePictureUrl ?? "", // Use the correct Firebase Storage URL or default
        forfeit1,
        forfeit2,
        forfeit3,
        "last opponent placeholder",
        30, // rockDollars
        [], // Placeholder for spoolsMade
        [], 
        [], 
        [],
        false, // isAvailable
      false, // isSearching
      "", // status
      "" //matchedwith
      );

      print('Forfeits saved successfully.');
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => Screen5(uid: FirebaseAuth.instance.currentUser!.uid),
        ),
      );
    }
  } catch (e) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Error saving forfeits: $e')),
    );
  }
}





  void _forfeitValidation(bool isValid, String forfeit1, String forfeit2, String forfeit3) {
    setState(() {
      if (isValid) {
        _forfeit1 = forfeit1;
        _forfeit2 = forfeit2;
        _forfeit3 = forfeit3;
      } else {
        _forfeit1 = '';
        _forfeit2 = '';
        _forfeit3 = '';
      }
    });
  }



//Forfeit rules pop-up dialogue. Updated to include refactored _saveForfeits method
 Future<void> _showForfeitRules() async {
  await showDialog(
    context: _storedContext, // Use stored context
    builder: (context) {
      return AlertDialog(
        title: const Text('Forfeit Rules'),
        content: const Text(
          'Please confirm that your forfeits do not involve:\n\n'
          '\u2022 Extortion\n\u2022 Nudity\n\u2022 Risk to life\n'
          '\u2022 Any other dangerous, reckless, or illegal behavior',
        ),
        actions: [
          TextButton(
            child: const Text('Back'),
            onPressed: () {
              Navigator.of(_storedContext).pop(); // Use stored context
            },
          ),
          TextButton(
            child: const Text('Confirm'),
            onPressed: () async {
              Navigator.of(_storedContext).pop(); // Use stored context
              if (_forfeit1.isEmpty || _forfeit2.isEmpty || _forfeit3.isEmpty) {
                ScaffoldMessenger.of(_storedContext).showSnackBar(
                  const SnackBar(content: Text('Please enter all 3 forfeits to proceed.')),
                );
                return;
              }
              setState(() {
                _isConfirmed = true;
                print("Pop-up confirmed and state updated.");
              });
              await _saveForfeits(_forfeit1, _forfeit2, _forfeit3);
              Navigator.pushReplacement(
                _storedContext, // Use stored context
                MaterialPageRoute(
                  builder: (context) =>  Screen5(uid: FirebaseAuth.instance.currentUser!.uid),
                ),
              );
            },
          ),
        ],
      );
    },
  );
}


              
   //Upload to Firebase. Updated to use databaseservice
Future<bool> _uploadPictureToFirebase(File image) async {
  try {
    setState(() {
      _uploading = true; // Show uploading indicator
    });

    final user = FirebaseAuth.instance.currentUser;
    if (user == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('User is not authenticated. Please log in.')),
      );
      return false;
    }

    // Generate unique filename for the image
    final String userId = user.uid;
    final String fileName =
        'profilePicture_${DateTime.now().millisecondsSinceEpoch}${path.extension(image.path)}';

    // Upload file to Firebase Storage
    final storageRef = FirebaseStorage.instance.ref('profilePictures/$userId/$fileName');
    final uploadTask = storageRef.putFile(image);
    final snapshot = await uploadTask;

    // Retrieve the public Firebase URL
    final String downloadUrl = await snapshot.ref.getDownloadURL();
    print('Download URL: $downloadUrl'); // Debugging: Verify this URL

    // Update Firestore with the download URL
    final DatabaseService databaseService = DatabaseService(uid: user.uid);
    await databaseService.updateUserData(
      _usernameController.text, 
      downloadUrl, // Save the public Firebase URL
      _forfeit1,
      _forfeit2,
      _forfeit3,
      "LastOpponentPlaceholder",
      30,
      [],
      [],
      [],
      [],
      false, // isAvailable
      false, // isSearching
      "", // status
      "" //matchedwith
      
    );

    setState(() {
      _uploading = false; // Stop uploading indicator
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Profile picture uploaded successfully!')),
    );
    return true;
  } catch (e) {
    print('Error uploading picture: $e');
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Failed to upload profile picture.')),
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
                forfeitValidation: _forfeitValidation,
              ),
            ],
          ),
          ),
        ),

           if (_uploading)
             Center(
                child: CircularProgressIndicator(), 
          ),
       
  
  

          
         
        /*//TEMPORARY BUTTON TO VIEW PAGES- NEEDS TO BE REMOVED    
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
         ),*/
          
          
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
                        top: 75.h,
                        left: 75.w,
                        child: Semantics(
                          label: 'Back button',
                          hint: 'Press to go back to home screen',
                          button: true,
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
                          child: Semantics(
                            label: 'Next button',
                            hint: 'Press to go to the next step',
                            button: true,
                            child: Semantics(
                              label: 'Next button',
                              hint: 'Press to go to the next step',
                              button: true,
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
                  Semantics(
                    label: 'Email input box',
                    hint: 'Enter your email address',
                    textField: true,
                  child: Container(
                    width: 330.w,
                    height: 50.h,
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
                  ),
               
                  SizedBox(height: 40.h),

                  Semantics(
                    label: 'Username input box',
                    hint: 'Enter your username',
                    textField: true,
                  child: Container(
                    width: 330.w,
                    height: 50.h,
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
                  ),


                   SizedBox(height: 40.h),

                Semantics(
                  label: 'Password input box',
                  hint: 'Enter your password here',
                  textField: true,
                    child: Container(
                      width: 330.w,
                      height: 50.h,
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
  final ImagePicker _picker = ImagePicker();

  // Requesting camera/gallery permissions
  Future<bool> _requestPermission(Permission permission) async {
    final status = await permission.request();
    if (status.isGranted) {
      return true;
    } else if (status.isDenied) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Permission is required.')),
      );
    } else if (status.isPermanentlyDenied) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enable permission from settings.')),
      );
      await openAppSettings();
    }
    return false;
  }

  // Choosing a profile picture (from camera or gallery)
  Future<void> uploadProfilePicture(ImageSource source) async {
    try {
      final Permission permission =
          source == ImageSource.camera ? Permission.camera : Permission.storage;
      final permissionGranted = await _requestPermission(permission);
      if (!permissionGranted) return;

      // Pick the image
      final XFile? chosenPicture = await _picker.pickImage(source: source);
      if (chosenPicture != null) {
        final File imageFile = File(chosenPicture.path);

        // Pass the image to the parent widget
        widget.onImagePicked(imageFile);
      }
    } catch (e) {
      print('Error picking profile picture: $e');
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Failed to pick profile picture.')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Align(
          alignment: Alignment(0.0, -0.7),
          child: Semantics(
            label: 'Upload your profile picture here',
            hint: 'You can upload a profile picture here or later',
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
        ),
        Align(
          alignment: Alignment.center,
          child: Container(
            width: 305.w,
            height: 67.h,
            padding: const EdgeInsets.symmetric(horizontal: 7),
            decoration: BoxDecoration(
              color: const Color.fromARGB(217, 200, 200, 195),
              borderRadius: BorderRadius.circular(15),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Container(
                  margin: const EdgeInsets.symmetric(vertical: 5),
                  width: 233.w,
                  height: 40.h,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: Row(
                    children: [
                      Semantics(
                        label: 'upload from gallery',
                        hint: 'Tap here to upload a picture from your gallery',
                        button: true,
                      child: IconButton(
                        icon: const Icon(Icons.search),
                        onPressed: () async {
                          await uploadProfilePicture(ImageSource.gallery);
                        },
                      )
                      ),
                    ],
                  ),
                ),
                Semantics(
                  label: 'upload from camera',
                  hint: 'Tap here to upload a picture from your camera',
                  button: true,
                child: IconButton(
                  icon: const Icon(Icons.upload),
                  onPressed: () async {
                    await uploadProfilePicture(ImageSource.camera);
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

  


class EnterForfeits extends StatefulWidget {
  final Function(bool isValid,String forfeit1, String forfeit2, String forfeit3) forfeitValidation;
  const EnterForfeits({super.key, required this.forfeitValidation});
  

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
         widget.forfeitValidation(false, '', '', '');   
          } else {
            widget.forfeitValidation(
              true,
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
        Align(
            alignment: Alignment(0.0, -0.6),
             child: const Text(
              "  Enter the forfeits\n           for your\n        vanquished\n           enemies",
              style: TextStyle(
                fontFamily: "KyivTypeTitling",
                color: Color.fromARGB(255, 255, 255, 255),
                fontSize: 20,
                fontWeight: FontWeight.w500,
             ),
           ),
          ),
        Semantics(
          label: 'Forfeit 1 input box',
          hint: 'Enter your forfeit here',
          textField: true,
        child: Container(
            width: 330.w,
            height: 80.h,
            padding: EdgeInsets.all(16.0),
            decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            color: const Color.fromARGB(60, 82, 170, 214),
            border: Border.all(
              color: Colors.white)),
              child: TextField(
                controller: _forfeit1Controller,
                onChanged: (value) {
                  _validateAndSave();
                },
                decoration: const InputDecoration(
                 label: Center(
                    child: Text('Forfeit One')),
                    labelStyle: TextStyle(color: Colors.white, fontWeight: FontWeight.bold,
                )
                )
              )
        ),
        ),

        SizedBox(height: 10.h),


        Semantics(
          label: 'Forfeit 2 input box',
          hint: 'Enter your second forfeit here',
          textField: true,
        child: Container(
            width: 330.w,
            height: 80.h,
            padding: EdgeInsets.all(16.0),
            decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            color: const Color.fromARGB(60, 82, 170, 214),
            border: Border.all(
              color: Colors.white)),
              child: TextField(
                controller: _forfeit2Controller,
                 onChanged: (value) {
                  _validateAndSave();
                },
                decoration: const InputDecoration(
                 label: Center(
                    child: Text('Forfeit Two')),
                    labelStyle: TextStyle(color: Colors.white, fontWeight: FontWeight.bold,
                )
                )
              )
        ),
        ),

        SizedBox(height: 10.h),


      Semantics(
          label: 'Forfeit 3 input box',
          hint: 'Enter your third forfeit here',
          textField: true,
        child: Container(
            width: 330.w,
            height: 80.h,
            padding: EdgeInsets.all(16.0),
            decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            color: const Color.fromARGB(60, 82, 170, 214),
            border: Border.all(
              color: Colors.white)),
              child: TextField(
                controller: _forfeit3Controller,
                 onChanged: (value) {
                  _validateAndSave();
                },
                decoration: const InputDecoration(
                 label: Center(
                    child: Text('Forfeit Three')),
                    labelStyle: TextStyle(color: Colors.white, fontWeight: FontWeight.bold,
                )
                )
              )
        ),
        ),

        if (_errorMessage != null)
          Text(
            _errorMessage!,
            style: const TextStyle(color: Colors.red),
          ),

          
      ],
    );
  }
}
