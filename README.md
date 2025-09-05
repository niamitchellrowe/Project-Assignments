# CFG-Assignments
A folder for all my CFG Degree assignments.

# Introduction
I've not taken any other CFGDegrees yet. This my first degree, I excited to learn more about Python, Data visualisation and API requests. I hope that by the end of the course I can build exciting applications.

## Useful Information About Me
### Skill set
- **_Digital Marketing_** (Specialism: PPC Ads, but great understanding of how other DM channels work)
- **_Light Cyber Security Knowledge_** (I love watching scam baiting youtube videos and I completed a Open University Short Course in Cyber Security.)

# Github Usuage
I plan to use Github as a base to keep all of the projects i create during the CFGDegree course.

I also hoping to look back on my commits to Github and see how far I've developed by my skills by the end of the course.

# What I've learnt so far:
 Our first lessons covered the basics of using git, such as:
- git add
- git commit
- git push
- git merge

I'll demonstrate how we can use a few commands. 

To check the status of a file (i.e. if a file has been committed or modified) you can use the command `git status`.

<img width="1394" height="650" alt="Image" src="https://github.com/user-attachments/assets/8bd414bc-909c-4a09-a516-6a0cf2caf3e0" />

To create a branch of a repository (i.e. you may want to have a production and staging branch when you are working on a project) you can use the command `git branch <name>` + `git switch <name>` OR you can just use the command `git checkout -b <name>`.

<img width="1330" height="553" alt="Image" src="https://github.com/user-attachments/assets/cdb1c8e6-ba4d-482b-a39c-541c1eb32903" />

To add files to a branch you can either use command line or the tools in the IDE to create a new file. Once you've created a new file, you will need to: 
1. `git add`
2. `git commit -m "detail"`
3. `git push`

<img width="1328" height="611" alt="Image" src="https://github.com/user-attachments/assets/fed35579-355d-4200-bb46-6c4fe5fcfd91" />

To add commits with meaningful messages, think about a short concise way to describe the changes you have made to the file. Ideally, you want to describe the changes in a way that anyone can understand(even someone whose just joined you're project).

To open a pull request, ensure you are in the right directory(folder), and then make a `git push` request. 
<img width="1328" height="611" alt="Image" src="https://github.com/user-attachments/assets/eb19974d-2224-42ac-b1b3-45ceec55413a" />

Opening a pull request, merging and deploying to the main branch:

<img width="1127" height="817" alt="Image" src="https://github.com/user-attachments/assets/1204f4b9-d71c-472a-bc8b-6538ea0f5491" />
<img width="1127" height="817" alt="Image" src="https://github.com/user-attachments/assets/2d48cc4a-02a6-49bd-9626-d74363efc680" />
<img width="1127" height="817" alt="Image" src="https://github.com/user-attachments/assets/b9f02f68-3404-447c-873b-61e0709d8ddb" />

Adding files to a branch:
<img width="1127" height="740" alt="Image" src="https://github.com/user-attachments/assets/00ca29e3-7785-4b00-a89e-192b37cf9a42" />

### .gitignore files
A _.gitignore_ is a type of file you use to specify which files you would like to be ignored; these files will not be included in git pushes.
 - You may want to use a gitignore file to prevent you .env file from being sent to your repository. 

<img width="1330" height="553" alt="Image" src="https://github.com/user-attachments/assets/129b8eb7-4700-4b60-a6b2-ba420594ef78" />

### requirements.txt
A _requirements.txt_ is a file that lists the libraries / software a user should have on their computer to ensure that they can successfully use your application.
 - If you use libraries like numpy in your application, you would list this in your requirements file to let users know they need to download this client library to prevent any errors when running your app.