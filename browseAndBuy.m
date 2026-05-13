function Listings = browseAndBuy(Listings, Users, isGuest, currentUserIndex)
  % Check if listings are empty
  if isempty(Listings)
      disp('==========================================================================');
      disp('No listings available right now. Please try again later to see new items.');
      disp('==========================================================================');
      return;
  end
  % --- MAIN MENU ---
while true 
  disp('--- Browse and Search Items ---');
  disp('1. View Recommended Matches (Buyers Only)');
  disp('2. Apply Manual Filters');
  disp('3. Keyword Search');
  choice = input('Enter your choice (1-3, or type "back" to return): ', 's');
  
  if strcmpi(choice, 'back')
    return; % Go back to main transaction interface
  end

  choiceNum = str2double(choice);

  if isnan(choiceNum) || ~ismember(choiceNum, [1, 2, 3])
    disp('Invalid input. Please enter 1, 2, 3, or "back".');
  else 
    break; 
  end

end
  
  switch choiceNum
      case 1 % Original matching system
          if ~isGuest && isfield(Users(currentUserIndex), 'Preferences') && ...
             isfield(Users(currentUserIndex).Preferences, 'Category')
            
              % Get buyer's saved preferences
              prefs = Users(currentUserIndex).Preferences;
            
              % Find matches using ranking algorithm
              [rankedMatches, scores] = rankMatches(prefs, Listings);
            
              % Display header
              fprintf('\n===== BEST MATCHES FOR YOU (%s) =====\n', Users(currentUserIndex).Username);
              fprintf('Based on your preferences: %s under $%d in %s (Condition %d+)\n\n', ...
                  prefs.Category, prefs.MaxPrice, prefs.Location, prefs.MinCondition);
            
              % Display ranked matches
              if isempty(rankedMatches)
                  disp('No listings match your current preferences.');
                  choice = 2; % Fall back to manual filters
              else
                  for i = 1:length(rankedMatches)
                      fprintf('%d. %s - $%.2f (%s) [Match: %.0f%%]\n', ...
                          i, rankedMatches(i).Name, rankedMatches(i).Price, ...
                          rankedMatches(i).Location, scores(i));
                      fprintf('   Condition: %d/10 | Seller: %s\n', ...
                          rankedMatches(i).Condition, rankedMatches(i).Seller);
                  end
                  matches = rankedMatches;
                
                  % Option to refine with manual filters
                  refine = input('\nRefine with additional filters? (Y/N): ', 's');
                  if upper(refine) == 'Y'
                      choice = 2; % Go to manual filters
                  end
              end
          else
              disp('System requires saved preferences. Using manual filters instead.');
              choice = 2;
          end
        
          if choice == 2 % Fall through to manual filters
              applyManualFilters = true;
          end
      case 2 % Manual filtering
          applyManualFilters = true;
        
      case 3 % Keyword search
          userSearch = input('Enter search term: ', 's');
          matches = searchItems(Listings, userSearch);
        
          if isempty(matches)
              disp('No items found matching your search.');
              return;
          else
              fprintf('\n===== SEARCH RESULTS FOR "%s" =====\n', userSearch);
              for i = 1:length(matches)
                  fprintf('\n%d. %s - $%.2f\n', i, matches(i).Name, matches(i).Price);
                  fprintf('   Category: %s | Condition: %d/10\n', matches(i).ItemType, matches(i).Condition);
                  fprintf('   Location: %s | Seller: %s\n', matches(i).Location, matches(i).Seller);
              end
          end
  end
  % --- MANUAL FILTERING (if selected or fallback) ---
  if choice == 2 || (exist('applyManualFilters', 'var') && applyManualFilters)
      if isGuest
          fprintf('\n===== BROWSE ALL LISTINGS (GUEST MODE) =====\n');
      else
          fprintf('\n===== CUSTOM FILTERING =====\n');
      end
    
      filterChoice = input('Apply filters? (Y/N): ', 's');
    
      if upper(filterChoice) == 'Y'
          % Price filter
          priceMin = input('Min price (default 0): ');
          priceMax = input('Max price (default ∞): ');
          if isempty(priceMin), priceMin = 0; end
          if isempty(priceMax), priceMax = Inf; end
        
          % Condition filter
          condInput = input('Min condition (1-10, default 1): ');
          if isempty(condInput), condInput = 1; end
        
          % Category filter
          category = lower(input('Category (leave blank for any): ', 's'));
        
          % Location filter
          location = lower(input('Location (leave blank for any): ', 's'));
        
          % Apply filters
          matches = Listings;
          matches = matches([matches.Price] >= priceMin & [matches.Price] <= priceMax);
          matches = matches([matches.Condition] >= condInput);
          if ~isempty(category)
              matches = matches(strcmpi({matches.ItemType}, category));
          end
          if ~isempty(location)
              matches = matches(strcmpi({matches.Location}, location));
          end
      else
          matches = Listings;
      end
      % Display results
      if isempty(matches)
          disp('No items match your filters.');
          return;
      else
          fprintf('\n===== FOUND %d ITEMS =====\n', length(matches));
          for i = 1:length(matches)
              fprintf('\n%d. %s - $%.2f\n', i, matches(i).Name, matches(i).Price);
              fprintf('   Category: %s | Condition: %d/10\n', matches(i).ItemType, matches(i).Condition);
              fprintf('   Location: %s | Seller: %s\n', matches(i).Location, matches(i).Seller);
          end
      end
  end
  % --- PURCHASE FLOW ---
 while true
     selection = input('\nEnter item number to buy (0 to cancel): ');
    
     if selection == 0
         disp('Selection Cancelled.');
         return;
     end 
     % Check if the input is a number and within valid range
     if ~isnumeric(selection) || ~isscalar(selection) || selection > length(matches) || selection < 0
         disp('Invalid input. Please enter a valid item number.');
         continue;  % Ask for input again
     end  
     % If input is valid, break out of the loop
     break;
 end


  % Payment processing
  disp('Choose payment method(type "back" at any time to cancel):');
  disp('1. Mastercard/Credit/Debit');
  disp('2. Apple Pay');
  disp('3. E-Transfer');
  
  paymentInput = input('Enter payment method (1, 2, 3, or back): ', 's');
  
  if strcmpi(paymentInput, 'back')
      disp('Transaction cancelled. Returning...');
      return;
  end
  
  paymentMethod = str2double(paymentInput); 
  if isnan(paymentMethod) || ~ismember(paymentMethod, [1, 2, 3])
      disp('Invalid selection. Returning...');
      return;
  end 

  switch paymentMethod
      case 1
      disp('You chose Mastercard/Credit/Debit.');

      %validate card number 
      while true
        cardNumber = input('Enter card number(9-16 digits): ', 's');
        if strcmpi(cardNumber, 'back')
            disp('Cancelling payment... Returning.');
            return; 
        elseif length(cardNumber) >= 9 && length(cardNumber) <= 16 && all(isstrprop(cardNumber, 'digit'))
            break;
        else
            disp('Invalid card number. Please enter between 9 and 16 digits.');
        end
      end

      % Validate expiry
      while true
         expiry = input('Expiry date (MM/YY):', 's');
         if strcmpi(expiry, 'back')
             disp('Cancelling payment... Returning.');
             return;
         end

         if length(expiry) == 5 && expiry(3) == '/'
            month = str2double(expiry(1:2));
            year = str2double(expiry(4:5)); 
         
            if (month >= 1 && month <= 12) && year >= 25
                break;
            else
                disp('Invalid expiry date! Month must be between 01 and 12 and year must be 2025 or later.');
            end
         else
            disp('Invalid format! Use MM/YY format (e.g., 05/25).');
         end
       end

       % Validate CVC
       while true
           cvc = input('CVC (3 or 4 digits): ', 's');
           if strcmpi(cvc, 'back')
               disp('Cancelling payment... Returning.'); 
               return; 
           elseif (length(cvc) == 3 || length(cvc) == 4) && all(isstrprop(cvc,'digit'))
             break;
           else
             disp('Invalid CVC! Must be 3 or 4 digits.');
           end
       end
       
       disp('Processing payment.');
       pause(1);
       disp('payment successful!');
    
      case 2
          disp('You chose Apple Pay.');
          disp('Processing Apple Pay transaction...')
          pause(1);
          userConfirmation = input('Confirm payment using Apple Pay (Y/N): ','s');
          if upper(userConfirmation)=='Y'
              disp('Apple Pay transaction confirmed!')
              disp('Payment successful');
          else
              disp('Apple Pay transaction cancelled');
              return;
          end
      case 3
          disp('You chose E-Transfer.');
          disp('An email invoice has been sent to your registered email.')
          pause(1)
          disp('Please complete the e-transfer to confirm your purchase.');
          eTransferConfirmation = input('Enter "CONFIRM" after completing the e-transfer:  ','s');
          if strcmpi(eTransferConfirmation, 'CONFIRM')
              disp('E-Transfer received successfully!')
              disp('Payment successful!');
          else
              disp('E-Transfer not completed. Transaction cancelled.')
              return;
          end
      otherwise
          disp('Invalid payment method. ');
          return;
  end
   % Remove purchased item
  Listings(strcmp({Listings.Name}, matches(selection).Name) & ...
           strcmp({Listings.Seller}, matches(selection).Seller)) = [];
  disp('Item removed from listings.');
end
