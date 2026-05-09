import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/svg.dart';
import 'package:scanner/qr_result.dart';
import 'package:scanner/email.dart';
import 'package:scanner/wifi.dart';
import 'package:scanner/socialmedia.dart';
import 'package:scanner/contact.dart';
import 'package:scanner/event.dart'; // Import the event functionality

class TextUrlQRScreen extends StatefulWidget {
  @override
  _TextUrlQRScreenState createState() => _TextUrlQRScreenState();
}

class _TextUrlQRScreenState extends State<TextUrlQRScreen> {
  String? selectedOption = "Text";
  String? selectedSocialMedia;
  DateTime? selectedEventDateTime;
  final _formKey = GlobalKey<FormState>();

  // Controllers
  TextEditingController textController = TextEditingController();
  TextEditingController upiController = TextEditingController();
  TextEditingController amountController = TextEditingController();
  TextEditingController noteController = TextEditingController();

  TextEditingController wifiController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController subjectController = TextEditingController();
  TextEditingController bodyController = TextEditingController();

  // Contact Controllers
  TextEditingController firstNameController = TextEditingController();
  TextEditingController lastNameController = TextEditingController();
  TextEditingController phoneNumberController = TextEditingController();
  TextEditingController organizationController = TextEditingController();
  TextEditingController jobTitleController = TextEditingController();

  // Event Controllers
  TextEditingController eventNameController = TextEditingController();
  TextEditingController eventVenueController = TextEditingController();

  final OutlineInputBorder borderStyle = OutlineInputBorder(
    borderRadius: BorderRadius.circular(4),
    borderSide: BorderSide(color: Colors.grey.shade600, width: 2),
  );

  Future<void> _pickDateTime() async {
    DateTime now = DateTime.now();
    DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: now,
      firstDate: now,
      lastDate: DateTime(2100),
    );

    if (pickedDate != null) {
      TimeOfDay? pickedTime = await showTimePicker(
        context: context,
        initialTime: TimeOfDay.now(),
      );

      if (pickedTime != null) {
        setState(() {
          selectedEventDateTime = DateTime(
            pickedDate.year,
            pickedDate.month,
            pickedDate.day,
            pickedTime.hour,
            pickedTime.minute,
          );
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "QR Generator ...",
          style: TextStyle(fontWeight: FontWeight.w300, fontSize: 30),
        ),
        backgroundColor: Colors.blue,
        surfaceTintColor: Colors.transparent,
        foregroundColor: Colors.white,
        elevation: 3, // Adds shadow effect
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: IconButton(
              onPressed: () {},
              icon: Icon(Icons.qr_code_scanner, size: 30, color: Colors.blue.shade900), // Larger & white icon
              tooltip: "Scan QR Code", // Tooltip on long press
            ),
          ),
        ],
      ),


      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,

            children: [
              SizedBox(height: 50),
              // Dropdown for selection
              DropdownButtonFormField<String>(
                value: selectedOption,
                onChanged: (value) => setState(() => selectedOption = value),
                items: [
                  "Text",
                  "URL",
                  "UPI Payment",
                  "WiFi",
                  "Email",
                  "Social Media",
                  "Contact",
                  "Event"
                ].map((option) {
                  return DropdownMenuItem(value: option, child: Text(option));
                }).toList(),
                decoration: InputDecoration(hintText: "Select Type", border: borderStyle),

              ),
              SizedBox(height: 35),

              // Text & URL
              if (selectedOption == "Text" )...[
                Text("Enter Text"),
                TextField(controller: textController, decoration: InputDecoration(hintText: "Enter $selectedOption", border: borderStyle,suffixIcon: Icon(Icons.short_text,color: Colors.blue.shade300))),
                SizedBox(height: 35),
              ],

              //URL
              if (selectedOption == "URL")...[
                Text("Provide URL"),
                TextField(controller: textController, decoration: InputDecoration(hintText: "Enter $selectedOption ", border: borderStyle,suffixIcon: Icon(Icons.link,color: Colors.blue.shade300))),
                SizedBox(height: 35),
                ],


              // UPI
              if (selectedOption == "UPI Payment") ...[

                Text("UPI ID"),
                TextField(controller: upiController, decoration: InputDecoration(hintText: "Enter UPI ID", border: borderStyle,suffixIcon: Icon(Icons.payment_sharp,color: Colors.blue.shade300))),
                SizedBox(height: 20),

                Text("Amount"),
                TextField(controller: amountController, keyboardType: TextInputType.number, decoration: InputDecoration(hintText: "Enter Amount (INR)", border: borderStyle,suffixIcon: Icon(Icons.currency_rupee_rounded,color: Colors.blue.shade300))),
                SizedBox(height: 20),

                Text("Note"),
                TextField(controller: noteController, decoration: InputDecoration(hintText: "Note", border: borderStyle,suffixIcon: Icon(Icons.edit_note_outlined,color: Colors.blue.shade300))),
                SizedBox(height: 20),
              ],

              // WiFi
              if (selectedOption == "WiFi")...[

                Text("Wifi Name"),
                TextField(controller: wifiController, decoration: InputDecoration(hintText: "Enter WiFi Name (SSID)", border: borderStyle,suffixIcon: Icon(Icons.wifi,color: Colors.blue.shade300))),
                ],
              // Email
              if (selectedOption == "Email") ...[

                Text("Reciever's E-mail Id"),

                 Form(

                  key: _formKey,
                  autovalidateMode: AutovalidateMode.onUserInteraction, // Enables real-time validation

                  child: TextFormField(
                  controller: emailController,
                  keyboardType: TextInputType.emailAddress,
                  decoration: InputDecoration(
                  hintText: "Enter Recipient Email",
                  border: borderStyle,
                  suffixIcon: Icon(Icons.email_sharp,
                      color: Colors.blue.shade300
                  ),
                   ),
                      validator: (value) {
                      if (value == null || value.isEmpty) {
                      return "Email is required"; // Shows error if empty
                      }
                      final emailRegex = RegExp(r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$');
                      if (!emailRegex.hasMatch(value)) {
                      return "Enter a valid email"; // Shows error if format is incorrect
                      }
                      return null; // No error if email is valid
                      },
              ),

              ),
                SizedBox(height: 30),

                Text("Subject"),
                TextField(controller: subjectController, decoration: InputDecoration(hintText: "Enter Subject", border: borderStyle,suffixIcon: Icon(Icons.subject,color: Colors.blue.shade300))),
                SizedBox(height: 30),

                Text("Body"),
                TextField(controller: bodyController, decoration: InputDecoration(hintText: "Enter Message Body", border: borderStyle, alignLabelWithHint: true, suffixIcon: Icon(Icons.description,color: Colors.blue.shade300)
                ),
                    // scrollPhysics: BouncingScrollPhysics()


                )],

              // Social Media
              if (selectedOption == "Social Media") ...[
                DropdownButtonFormField<String>(
                  value: selectedSocialMedia,
                  onChanged: (value) => setState(() => selectedSocialMedia = value),
                  items: ["Instagram", "WhatsApp", "LinkedIn", "Facebook"].map((option) {
                    return DropdownMenuItem(value: option, child: Text(option));
                  }).toList(),
                  decoration: InputDecoration(labelText: "Select Social Media Platform", border: borderStyle),
                ),
                SizedBox(height: 30),

                Text("Username"),
                TextField(controller: textController, decoration: InputDecoration(hintText: "Enter Username", border: borderStyle,suffixIcon: Icon(Icons.person,color: Colors.blue.shade300))),
              ],

              // Contact
              if (selectedOption == "Contact")
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [



                    Text("First Name"),
                    TextField(controller: firstNameController, decoration: InputDecoration(hintText: "First Name", border: borderStyle,suffixIcon: Icon(Icons.person,color: Colors.blue.shade300))),
                    SizedBox(height: 30),

                    Text("Last Name"),
                    TextField(controller: lastNameController, decoration: InputDecoration(hintText: "Last Name", border: borderStyle,suffixIcon: Icon(Icons.person,color: Colors.blue.shade300))),
                    SizedBox(height: 30),



                    Text("Phone number"),
                    TextFormField(
                      controller: phoneNumberController,
                      keyboardType: TextInputType.phone,
                      maxLength: 10, // Limits input to 10 digits
                      decoration: InputDecoration(
                        hintText: "Phone Number",
                        border: borderStyle,
                        suffixIcon: Icon(Icons.phone,
                            color: Colors.blue.shade300
                        ),
                        counterText: "", // Hides default counter text below field
                      ),
                      inputFormatters: [
                        FilteringTextInputFormatter.digitsOnly, // Only allows numbers
                        LengthLimitingTextInputFormatter(10), // Restricts input to 10 digits
                      ],
                      autovalidateMode: AutovalidateMode.onUserInteraction, // ✅ Show validation instantly
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return "Please enter your phone number";
                        } else if (value.length != 10) {
                          return "Phone number must be exactly 10 digits";
                        }
                        return null;
                      },
                    ),


                    SizedBox(height: 30),



                    Text("Email"),
                    TextField(controller: emailController, keyboardType: TextInputType.emailAddress, decoration: InputDecoration(hintText: "Work", border: borderStyle,suffixIcon: Icon(Icons.email_sharp,color: Colors.blue.shade300))),
                    SizedBox(height: 30),

                    Text("Organization"),
                    TextField(controller: organizationController, decoration: InputDecoration(hintText: "Organization", border: borderStyle,suffixIcon: Icon(Icons.location_city,color: Colors.blue.shade300))),
                    SizedBox(height: 30),

                    Text("Job Title"),
                    TextField(controller: jobTitleController, decoration: InputDecoration(hintText: "Job Title", border: borderStyle,suffixIcon: Icon(Icons.work,color: Colors.blue.shade300))),
                    SizedBox(height: 30),
                  ],
                ),


              // Event
              if (selectedOption == "Event") ...[
                SizedBox(height: 30),

                Text("Event Name"),
                TextField(controller: eventNameController, decoration: InputDecoration(hintText: "Event Name", border: borderStyle,suffixIcon: Icon(Icons.event,color: Colors.blue.shade300))),
                SizedBox(height: 30),

                Text("Event Venue"),
                TextField(controller: eventVenueController, decoration: InputDecoration(hintText: "Event Venue", border: borderStyle,suffixIcon: Icon(Icons.location_on_sharp,color: Colors.blue.shade300))),
                SizedBox(height: 30),

                ElevatedButton(
                  onPressed: _pickDateTime,
                  child: Text(selectedEventDateTime == null ? "Select Date & Time" : "Date: ${selectedEventDateTime.toString()}"),
                ),
              ],
              SizedBox(height: 100),


              // Generate QR Code Button

               Center(
                 child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue,
                      foregroundColor: Colors.white,
                      shape: BeveledRectangleBorder(
                        borderRadius: BorderRadius.circular(2),
                      ),
                      padding: EdgeInsets.symmetric(vertical: 12, horizontal: 24),
                    ),
                    onPressed: () {
                      String qrData = "";
                      bool isUrl = false;

                      if (selectedOption == "Text" || selectedOption == "URL") {
                        qrData = textController.text;
                        isUrl = selectedOption == "URL";
                      } else if (selectedOption == "UPI Payment") {
                        qrData = "upi://pay?pa=${upiController.text}&am=${amountController.text}&cu=INR&tn=${Uri.encodeComponent(noteController.text)}";
                      }else if (selectedOption == "WiFi") {
                        qrData = generateWiFiQR(wifiController.text);
                      } else if (selectedOption == "Email") {
                        qrData = generateEmailQR(emailController.text, subjectController.text, bodyController.text);
                      } else if (selectedOption == "Social Media") {
                        qrData = generateSocialMediaQR(selectedSocialMedia ?? "", textController.text);
                      } else if (selectedOption == "Contact") {
                        qrData = generateContactQR(
                          firstNameController.text,
                          lastNameController.text,
                          phoneNumberController.text,
                          emailController.text,
                          organizationController.text,
                          jobTitleController.text,
                        );
                      } else if (selectedOption == "Event" && selectedEventDateTime != null) {
                        qrData = generateEventQR(
                          eventNameController.text,
                          eventVenueController.text,
                          selectedEventDateTime!,
                        );
                      }

                      if (qrData.isNotEmpty) {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => QRResultScreen(data: qrData, isUrl: isUrl)),
                        );
                      }
                    },
                    child: Text(
                      "Generate",
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                    ),
                  ),
               ),

            ],


          ),
        ),
      ),
    );
  }
}
