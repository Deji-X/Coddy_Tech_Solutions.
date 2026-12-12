/*    ITERATING OVER A MAP

Now that you know how to create, modify, and remove elements from a map,
let's learn how to go through all the key-value pairs in your map.
The range-based for loop provides an elegant way to iterate through every element
in a 'std::map'.

Here's the basic syntax for iterating over a map:


for (auto pair : myMap) {
    // Access the key with pair.first
    // Access the value with pair.second
}


Each element in the loop is a pair object that contains two important members:
'first' holds the key, and 'second' holds the value. Here's a practical example:

std::map<std::string, int> scores;
scores["Alice"] = 95;
scores["Bob"] = 87;
scores["Carol"] = 92;


for (auto pair : scores) {
    std::cout << pair.first << ": " << pair.second << std::endl;
}

This will print each student's name followed by their score.
The 'auto' keyword automatically determines the correct type for each pair,
making your code cleaner and easier to read.
*/

/*
Create a program that manages a restaurant menu system using a std::map. Your program will store menu items and their prices, then display the complete menu by iterating through all key-value pairs.

The following inputs will be provided:

An integer n representing the number of menu items
Then n pairs of inputs:
A string representing the dish name
A double representing the price of the dish
Your program should:

Create a std::map<std::string, double> named menu
Read the number of menu items
For each menu item, read the dish name and price, then add them to the map using the square bracket notation
Use a range-based for loop to iterate through the entire map and print each dish with its price
Calculate and print the total number of items in the menu
Use the following exact output format:


Restaurant Menu:
[dish1]: $[price1]
[dish2]: $[price2]
[dish3]: $[price3]
...
Total menu items: [number of items]


The menu items should be printed in the order they appear
when iterating through the map (alphabetical order by dish name).
Use a range-based for loop with 'auto pair : menu' to iterate through the map,
accessing each key-value pair with 'pair.first' for the dish name and
'pair.second' for the price.

Print each price with exactly 2 decimal places using 'std::fixed'
and 'std::setprecision(2)'.
*/

#include <iostream>
#include <map>
#include <string>
#include <iomanip>
using namespace std;

int main() {
    // Read the number of menu items
    int n;
    cin >> n;
    
    // Create the menu map
    map<string, double> menu;
    
    // Read menu items and prices
    for (int i = 0; i < n; i++) {
        string dish;
        double price;
        cin >> dish >> price;
        // TODO: Add the dish and price to the menu map
        menu[dish] = price;
        
    }
    
    // TODO: Print "Restaurant Menu:" header
    cout << "Restaurant Menu:" << endl;
    
    // TODO: Use range-based for loop to iterate through menu and print each item
    // Format: [dish]: $[price] with 2 decimal places
    for (auto pair : menu){
        cout << pair.first << ": $" << fixed << setprecision(2) << pair.second << endl;
    }
    
    // TODO: Print total number of menu items
    cout << "Total menu items: " << menu.size() << endl;
    
    return 0;
}
