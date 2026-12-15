/*
We will build an inventory tracking tool.

Create a program that sets up a basic inventory tracking system for a small store. Your program will initialize a std::map<std::string, int> to store item names and their quantities, add some initial inventory items, and display a confirmation message.

Your program should:

1. Create a "std::map<std::string, int>" named "inventory".
2. Add the following items to the inventory using the square bracket notation:
    o "Laptops" with quantity 15
    o "Mice" with quantity 42
    o "Keyboards" with quantity 28
    o "Monitors" with quantity 12
3. Print the initial inventory showing all items and their quantities
4. Print a confirmation message that the inventory system is ready

Use the following exact output format:


Initial Inventory Setup:
Keyboards: 28
Laptops: 15
Mice: 42
Monitors: 12
Inventory system is ready!


The items should be printed in the order they appear when iterating through the map (alphabetical order by item name).
Use a range-based for loop to iterate through the map,
accessing each key-value pair with 'pair.first'
for the item name and 'pair.second' for the quantity.
*/


#include <iostream>
#include <map>
#include <string>
using namespace std;

int main() {
    // 1. Create the inventory map
    map<string, int> inventory;

    // 2. Add initial inventory items
    inventory["Laptops"] = 15;
    inventory["Mice"] = 42;
    inventory["Keyboards"] = 28;
    inventory["Monitors"] = 12;

    // 3. Display the initial inventory
    cout << "Initial Inventory Setup:" << endl;
    
    for (auto pair : inventory) {
        cout << pair.first << ": " << pair.second << endl;
    }
    // Party.
    
    // 4. Print confirmation message
    cout << "Inventory system is ready!" << endl;

    return 0;
}

