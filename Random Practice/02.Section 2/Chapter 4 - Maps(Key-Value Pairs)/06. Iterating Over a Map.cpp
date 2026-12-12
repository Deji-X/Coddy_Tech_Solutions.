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
