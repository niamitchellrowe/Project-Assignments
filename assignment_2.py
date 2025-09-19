#get an input from the user about how many episodes in an anime they want to see
length = int(input("Enter the length of the anime: "))

#import packages
import requests
from pprint import pp
import random

base_url = "https://api.jikan.moe/v4/anime"
response = requests.get(base_url)
recommendations_portal = "https://api.jikan.moe/v4/recommendations/anime"

anime_dict = response.json()

#iterate through the api and pull out the title,number of episode and rank out of 10 whilst converting values to a list
anime_data = anime_dict['data']

title_list = []

for anime in anime_data:
    if anime['titles']:
        title_list.append(anime['title'])
        title_list.append(anime['episodes'])
        title_list.append(anime['score'])

#counts the number of entries in the API response that match the users request.
if length in title_list:
    if anime['episodes'] != length:
        clean_list = title_list.pop()
    count_titles =(len(anime['title']))
    print(f"{count_titles} anime titles with {length} episodes in the API")
else:
    print(f"No animes with {length} episodes found.")
