function [userIndex, isValid] = loginUser(Users)
%% Initialize return values
   isValid = false;
   userIndex = -1;
  
%% Check for existing users
   if isempty(Users)
       disp('No users found. Please register first.');
       return;
   end
  
%% Login Interface
   disp('--- User Login ---');
   username = input('Enter your username: ', 's');
   password = input('Enter your password: ', 's');
  
%% Validate credentials
   userIndex = find(strcmp({Users.Username}, username) & strcmp({Users.Password}, password));
  
   if isempty(userIndex)
       disp('Invalid username or password. Try again.');
       userIndex = -1;
   else
       isValid = true;
   end
end
