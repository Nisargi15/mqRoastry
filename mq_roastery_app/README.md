# mq_roastery_app

A new Flutter project.

## Getting Started

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Lab: Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Cookbook: Useful Flutter samples](https://docs.flutter.dev/cookbook)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.

# The app is called "mqRoastery". I am aware from my feedback that it is not an actual cafe however, i was worried about using information of any other cafes without permission. 
# Tasks : The app has four main functions. 
1.Add Order: The user can select their customized sized food/coffee and then save their order. 
2.Edit Order: They can change their order even after saving but they cannot edit the order after paying for it. 
3.View Order: The user icon leads to a USER_SCREEN which has three options.One of them is the view order.
4.Delete Order: The user will be able to delete an order once they actually save it. Because if the order isnt even saved then there is no point of deleting.
There are two deletion options available. 

1. BeforePaying : This is done on the Price_screen_Page with the cancel order logic where it will null whatever the user had ordered. 
2. After payment: This is done on the Receipt_Screen where the user will reach after they have paid and then they will be able to delete the order and a text message responding to it "Refunds will be transferred by the end of the day" will be shown on screen to confirm it. 

CORE FUNCTIONALITIES :
1. Map : The user will be able to find the cafe using mqMap image. 
On the main_order_screen there is a special button "FIND US" which leads to the map of univeristty using which the user would be able to find the cafe wherever it existed. 
2. Theme : The changing of theme has been enabled for mqRoastery app. On pressing the user icon, it will navigate the user to User_Screen where there is a button saying change theme. The system default theme is set to light which can be changed using this button. 
3. Orders History : Everytime the user places an order and finishes the paying process it is added to the list of orders. It is interwined approach initiated from PricePage and UserPage while the actual logic is being handled in the OrderProvider. 
Functionality of(3) : The payNow method in PricePage will trigger the order to be saved in the List in OrderProvider using addOrder method. It updates its sharedPreferences. 
Following that when user will navigate to UserPage and when presses view order, it retrieves the list from the orderProvider. 

Description and Functionality of  Each file : 
Golbal Usage
Bottom Navigator Icons : 
The bottom navigator icons are one of the main elemts which makes the app most consistent. It has icons with labels and their unique color selection for the selected and unselected features. The home icon reverts from any page to Main_home_screen.dart. The order icon navigates to Coffee_order_screen.dart. The user icon navigates to the User_screen.dart for the users. The deals section is not yet functional in the app but the deals section would navigate to a separte deals screen. The app logo is added in the appBar which is thoroughly done for all the screens. 
1. Main_Home_Screen : It has the main drinks and food option for the users to begin the buying from. It also has a search option. The logo of the app at the very top and bottomNavigotr icons. 
2. Coffee_Order_Screen : It has widgets for the coffee options used as buildableImages leading to the size page. 
3. Fries_order_Screen : It has widgets for the fries option with lables and leading upto the size_page.dart for selection of the size. 
4. Size_Page : It has three buttons as three different size options , each pointing to a different price on the next price page.
5. Price_Page_Screen : The price screen has a section for the user to add their name to save the order. The user can save their order and then pay for their order. They can also delete their order before paying once they have saved here. 
The pay now button navigates to a Reciept page.
6. Receipt_Screen : The receipt screen has a thank you message for the customer with their order details. 
7. HelperFunctions :
I have placed helper functions such as for different themes and a separate for providing the themes. It is done so to keep the code clean and make it easier for future updates. 
The order.dart, order_provider , and app.dart are also helper functions to save the order history for viewing the order in USER_Screen. App.Dart could have been included in Main.dart but creating a separate file makes the code increases the readibility and make it more understandable for the further stages of changes to another users. 

Testing : The app runs fine with the andriod EMULATOR. 
