function Users = registerUser(Users)
   %% Initialize Users structure if empty
   if nargin == 0 || isempty(Users)
       Users = struct('Username', {}, 'Password', {}, 'UserType', {}, 'Preferences', {});
   end
  
   %% Registration Interface
   disp('--- User Registration ---');
   username = input('Enter your username: ', 's');
  
   %% Check username availability
   if ~isempty(Users)
       userExists = any(strcmp({Users.Username}, username));
   else
       userExists = false;
   end
  
   if userExists
       disp('Username already exists. Please choose a different one.')
       return;
   end
  
   %% Password Validation
   while true
       password = input('Enter your password (at least 8 characters, including letters and numbers): ', 's');
       confirmPassword = input('Confirm your password: ','s');
      
       if ~strcmp(password, confirmPassword)
           disp('Passwords do not match. Please try again.');
       elseif length(password) < 8 || isempty(regexp(password, '\d', 'once')) || isempty(regexp(password, '[A-Za-z]', 'once'))
           disp('Password must be at least 8 characters long and contain both letters and numbers.');
       else
           break;
       end
   end
   %% User Type Selection
   while true
       disp('--- Are you registering as a: ---');
       disp('A. Buyer');
       disp('B. Seller');
       userType = upper(input('Enter your choice (A or B): ', 's'));
      
       if userType == "A"
           userType = "Buyer";
           break;
       elseif userType == "B"
           userType = "Seller";
           break;
       else
           disp('Invalid choice. Please enter A or B.');
       end
   end
   %% Create New User
   newUser = struct(...
       'Username', username, ...
       'Password', password, ...
       'UserType', userType, ...
       'Preferences', struct()); % Initialize empty preferences
   %% Set Buyer Preferences
   if strcmpi(userType, 'Buyer')
       disp('--- Set Your Buying Preferences ---');
      
       % Category
       newUser.Preferences.Category = lower(input('Preferred category (e.g., Furniture, Electronics): ', 's'));
      
       % Max Price (with validation)
       while true
           newUser.Preferences.MaxPrice = input('Maximum price you are willing to pay: ');
           if isnumeric(newUser.Preferences.MaxPrice) && newUser.Preferences.MaxPrice > 0
               break;
           else
               disp('Please enter a valid positive number.');
           end
       end
      
       % Location
       newUser.Preferences.Location = lower(input('Preferred location: ', 's'));
      
       % Min Condition (with validation)
       while true
           newUser.Preferences.MinCondition = input('Minimum acceptable condition (1-10): ');
           if isnumeric(newUser.Preferences.MinCondition) && ...
              newUser.Preferences.MinCondition >= 1 && ...
              newUser.Preferences.MinCondition <= 10
               break;
           else
               disp('Please enter a number between 1 and 10.');
           end
       end
   end
  
   %% Add User and Return
   Users(end+1) = newUser;
   disp('User registered successfully!');
end
