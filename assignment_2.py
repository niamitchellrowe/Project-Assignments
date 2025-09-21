#Anime Finder App - Input the nuber of episodes of anime you'd like to watch and the console will find related titles.

#Keep modules at the top of the document.
import requests
import random

#get users input - debugging info: wrap in int to get the console to work
ep_finder = int(input("How many episodes of anime would you like to watch? : "))

#Get data from the Jikan API(1) - base url, response, requests
base_url = "https://api.jikan.moe/v4/anime"

responses = requests.get(base_url)
raw_dict = responses.json()
raw_data = raw_dict['data']


#The API contains a lot of data, I only want to extract the anime titles, episode length and rankings.
#set keys to get only the data i need from the API. I've used for loops to loop through the and create smaller lists.
titles = []
for anime in raw_data:
    if anime['titles']:
        titles.append(anime['title'])


episodes = []
for anime in raw_data:
    if anime['episodes']:
        episodes.append(anime['episodes'])


scores = []
for anime in raw_data:
    if anime['score']:
        scores.append(anime['score'])

#Now I'm using comprehension to convert my lists into a list of dictionaries. There was a guide on the geeksforgeeks website.
a = [{"Title": titles[i], "Episodes": episodes[i], "Score": scores[i]} for i in range(len(episodes))]


#I want to look at my list of dictionaries and see if any animes have the requested number of episodes. I will use a for loop in range to search my data.

def search_api(a, ep_finder):
    result = []
    for item in a:
        if ep_finder in item.values():
            result.append(item)
            return result
result = search_api(a, ep_finder)
print(f"Here's an anime that has {ep_finder} episodes:\n{result}")

random_anime = input("Would you like a random anime? (y/n)")

if random_anime == "y":
    anime = random.choice(titles)
    print(anime)
else:
    print("Search complete")


#Save results to a file
with open("anime_recommendations.txt", "w") as f:
  f.write(str(result))
