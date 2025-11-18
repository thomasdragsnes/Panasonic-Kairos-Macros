-- Auto_populate_Source_Groups_GFW.lua
-- Populates SourceOptionGroups by scanning input names for search terms (e.g., "CAM", "EXT", "CALL", "IP").
-- For each term, builds a list of available input UIDs and sets:
--   Mixer.SourceOptions.SourceOptionGroups.<TERM>.source_options = <UID list>
-- Safe to run repeatedly; it updates groups each time.

-- Define the search terms. Search term must match the name of a user SourceOptionGroup. If an Input is available and the name contains the search term it is added to the SourceOptionGroup with the same name. 
local searchTerms = { "CAM", "EXT", "CALL", 'IP'} 
-- Converts a list of object names to a comma-separated list of available UIDs 
function source_list_array(nameArray) 
local list = "" 
for i = 1, #nameArray do 
local oid = object(nameArray[i]) 
if oid and get(oid, 'available') then 
if list == "" then 
list = oid 
else 
list = list .. ", " .. oid 
end 
end 
end 
return list 
end 
-- Tables to store name and UID lists 
local nameLists = {} 
local uidLists = {} 
-- Initialize name lists as strings 
for i = 1, #searchTerms do 
nameLists[searchTerms[i]] = "" 
end 
-- Traverse all children of the INPUTS node 
local child = first_child("INPUTS") 
while child do 
local name = get(child, 'name') 
if name then 
for i = 1, #searchTerms do 
local term = searchTerms[i] 
if string.find(name, term) then 
local fullName = "'INPUTS." .. name .. "'" 
if nameLists[term] == "" then 
nameLists[term] = fullName 
else 
nameLists[term] = nameLists[term] .. "," .. fullName 
end 
end 
end 
end 
child = next_sibling(child) 
end 
-- Helper: convert comma-separated quoted string to array 
function parse_list(str) 
local result = {} 
local index = 1 
for name in string.gmatch(str, "'([^']+)'") do 
result[index] = name 
index = index + 1 
end 
return result 
end 
-- Convert name lists to UID lists using source_list_array 
for i = 1, #searchTerms do 
local term = searchTerms[i] 
local nameArray = parse_list(nameLists[term]) 
uidLists[term] = source_list_array(nameArray) 
end 
-- Output results and always set source_options (even if empty) 
for i = 1, #searchTerms do 
local term = searchTerms[i] 
print("Names for " .. term .. ": " .. nameLists[term]) 
print("Available UIDs for " .. term .. ": " .. uidLists[term]) 
-- Always set the source_options, even if the list is empty 
set('Mixer.SourceOptions.SourceOptionGroups.' .. term, 'source_options', uidLists[term]) 
end
