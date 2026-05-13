function Listings = sellItem(Listings, sellerUsername)
%% Listing Creation Interface
   disp('--- Create a New Listing ---');
   itemType = input('Type of the item (e.g., Furniture, Electronics, Books): ', 's');
   name = input('Item Name: ', 's');
   price = input('Price: ');
   location = input('Location: ', 's');
   description = input('Description: ', 's');
  
%% Condition Validation
   while true
       condition = input('Condition (1-10): ');
       if isnumeric(condition) && condition >= 1 && condition <= 10
           break;
       else
           disp('Invalid input! Please enter a number between 1 and 10.');
       end
   end
%% Create New Listing
   newItem = struct(...
       'ItemType', itemType, ...
       'Name', name, ...
       'Price', price, ...
       'Location', location, ...
       'Description', description, ...
       'Condition', condition, ...
       'Seller', sellerUsername);
  
   Listings(end+1) = newItem;
   disp('Item listed successfully!');
%% Edit/Remove Interface
   while true
       disp('-------------------------------------');
       disp('Would you like to: ');
       disp('1. Edit your listing');
       disp('2. Remove your listing');
       disp('3. Return to home page');
       listingChoice = input('Enter your choice(1, 2, or 3): ');
      
%% Edit Listing
       if listingChoice == 1
           fprintf('\n=== EDIT YOUR LISTING ===\n');
           fprintf('Current item type: %s\n', Listings(end).ItemType);
           newItemType = input('Enter new item type (leave empty to keep the same): ', 's');
           if ~isempty(newItemType)
               Listings(end).ItemType = newItemType;
           end
          
           fprintf('Current item name: %s\n', Listings(end).Name);
           newName = input('Enter new name (leave empty to keep the same): ', 's');
           if ~isempty(newName)
               Listings(end).Name = newName;
           end
          
           fprintf('Current price: %.2f\n', Listings(end).Price);
           newPrice = input('Enter new price (leave empty to keep the same): ');
           if ~isempty(newPrice)
               Listings(end).Price = newPrice;
           end
          
           fprintf('Current location: %s\n', Listings(end).Location);
           newLocation = input('Enter new location (leave empty to keep the same): ', 's');
           if ~isempty(newLocation)
               Listings(end).Location = newLocation;
           end
          
           fprintf('Current description: %s\n', Listings(end).Description);
           newDescription = input('Enter new description (leave empty to keep the same): ', 's');
           if ~isempty(newDescription)
               Listings(end).Description = newDescription;
           end
%% Condition Update
           while true
               fprintf('Current condition: %.2f\n', Listings(end).Condition);
               newCondition = input('Enter new condition (leave empty to keep the same): ');
               if isempty(newCondition) || (isnumeric(newCondition) && newCondition >= 1 && newCondition <= 10)
                   if ~isempty(newCondition)
                       Listings(end).Condition = newCondition;
                   end
                   break;
               else
                   disp('Invalid input! Please enter a number between 1 and 10.');
               end
           end
           disp('Listing updated successfully!');
     
%% Remove Listing
       elseif listingChoice == 2
           index = length(Listings);
           if index > 0
               Listings(index) = [];
               disp('Item removed from listings.');
               break;
           else
               break;
           end
          
%% Exit
       elseif listingChoice == 3
           return;
       else
           disp('Invalid choice! Please enter 1, 2, or 3.');
       end
   end
end
