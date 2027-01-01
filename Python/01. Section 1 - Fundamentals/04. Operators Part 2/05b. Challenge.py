has_license = True
has_space = True
has_experience = False

# Calculate conditions
can_sell_regular_pet = (has_license or has_experience) and has_space
# Replace each False below with the correct logical expression
can_sell_exotic_pet = False
cannot_sell_any_pet = False

# Don't delete the lines below
print("Can sell regular pet:", can_sell_regular_pet)
print("Can sell exotic pet:", can_sell_exotic_pet)
print("Cannot sell any pet:", cannot_sell_any_pet)

