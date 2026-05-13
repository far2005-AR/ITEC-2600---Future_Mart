function [sortedMatches, scores] = rankMatches(userPrefs, listings)
%% Weight Configuration
   WEIGHTS = struct(...
       'Price', 0.40, ...
       'Location', 0.30, ...
       'Category', 0.20, ...
       'Condition', 0.10);
  
%% Score Calculation
   scores = zeros(1, length(listings));
   for i = 1:length(listings)
       priceNorm = 1 - min(1, listings(i).Price / userPrefs.MaxPrice);
       locationNorm = double(strcmpi(listings(i).Location, userPrefs.Location));
       categoryNorm = double(strcmpi(listings(i).ItemType, userPrefs.Category));
       conditionNorm = listings(i).Condition / 10;
      
       scores(i) = 100 * (...
           (WEIGHTS.Price * priceNorm) + ...
           (WEIGHTS.Location * locationNorm) + ...
           (WEIGHTS.Category * categoryNorm) + ...
           (WEIGHTS.Condition * conditionNorm));
   end
%% Sorting
   [~, idx] = sort(scores, 'descend');
   sortedMatches = listings(idx);
   scores = scores(idx);
end

function searchResults = searchItems(Listings, userSearch)
userSearch = lower(userSearch);
   % Find matches using vectorized approach
  searchResults = [];
  %Listings(contains(lower({Listings.Name}), userSearch));
     for i = 1:length(Listings)
      % Convert the item name to lowercase for case-insensitive comparison
      itemName = lower(Listings(i).Name);
    
      % Check if the search term exists in the item name
          if contains(itemName, userSearch)
          % If there's a match, store the item in the results
          searchResults = [searchItems, Listings(i)];
          end
      end
end
