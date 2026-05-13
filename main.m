%% Main System Initialization
disp('=====================================');
disp('       Welcome to FutureMart!         ');
disp('        Your Own Marketplace           ');
disp('=====================================');
%% Data Loading
if isfile('Users.mat')
   load('Users.mat');
else
   Users = struct('Username', {}, 'Password', {}, 'UserType', {}, 'Preferences', {});
end
if isfile('Listings.mat')
   load('Listings.mat');
else
   Listings = struct('ItemType', {}, 'Name', {}, 'Price', {}, 'Location', {}, 'Description', {}, 'Condition', {}, 'Seller', {});
end
%% User Session
currentUserIndex = -1;
isGuest = false;
%% Main Menu
while true
   disp('-------------------------------------');
   disp('1. Sign Up (Register a New User)');
   disp('2. Log In (Existing User)');
   disp('3. Continue as Guest (Only Buying)');
   disp('4. Exit');
   disp('-------------------------------------');
   userChoice = input('Enter your choice (1, 2, 3, or 4): ');
  
   if userChoice == 1
       Users = registerUser(Users);
       save('Users.mat', 'Users');
       currentUserIndex = length(Users);
       isGuest = false;
       disp(['Welcome, ', Users(currentUserIndex).Username, '!']);
       break;
      
   elseif userChoice == 2
       [currentUserIndex, isValid] = loginUser(Users);
       if isValid
           disp(['Welcome back, ', Users(currentUserIndex).Username, '!']);
           break;
       end
      
   elseif userChoice == 3
       isGuest = true;
       disp('You are now browsing as a Guest (Buying Only).');
       break;
      
   elseif userChoice == 4
       disp('Exiting... Goodbye!');
       return;
      
   else
       disp('Invalid choice. Please enter 1, 2, 3, or 4.');
   end
end
%% Transaction Interface
while true
   disp('-------------------------------------');
   disp('A. BUY');
   if ~isGuest
       disp('B. SELL');
   end
   disp('X. Return to Home Page');
   disp('Y. Exit');
   disp('-------------------------------------');
   choice = upper(input('Enter your choice: ', 's'));
  
   if choice == "A"
       Listings = browseAndBuy(Listings, Users, isGuest, currentUserIndex);
       save('Listings.mat', 'Listings');
   elseif choice == "B" && ~isGuest
       Listings = sellItem(Listings, Users(currentUserIndex).Username);
       save('Listings.mat', 'Listings');
   elseif choice == "X"
       run('main.m');
       return;
   elseif choice == "Y"
       disp('Exiting... Goodbye!');
       return;
   else
       disp('Invalid input.');
   end
end
