# About
this a small project where the user can select categories (up to 5) in diffrent domains to get a number of quizzes the use specify how much

# How was it made
this project was made with laravel and react with inertia, and you can run it with docker and nginx

# How to run
you can run with docker compose with : 
```
docker compose up -d
```
after that you can write localhost (or machin's IP address)
## Important
But you will have to create and `.env` file before you can run it.


## How to add a dummy data into database
you can only use this command only when the database is empty :
```
docker exec quiz_app php artisan db:seed
```
### What this command will add
- an test Admin user with the username "admin" and password "123456" (you can change it in database or in the website)
- 16 category
- 362 quiz

# Pages
## Home Page
It is a simple page to enter the username to take the quize (alternatively you can click `consectetur` in the first About paragraph).

## Config Page
The user can select the categories that the user is intersted in taking quiz in it, the number of quizzes, wither they want toinclue an count down timer or negative system or both.

## The Quiz Page
The user take the quiz and at the end they can see thier result

## Admin Authentication Page
A simple login page for the admins it can be accsess throgh `/admin_login_page` route or clicking the `consectetur` in the first About paragraph in the Home Page

## Admin Dashboard
Where the admin can view and modify the quizzes and categories, they can also update thier credantials

# Finally
this is a simple project I know that a lot of basic things are missing but i build this project to learn and to fill up my portfolio later




