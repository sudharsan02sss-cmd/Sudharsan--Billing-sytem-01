* System dependencies
	- Ruby version - ruby 3.1.0
	-	Rails version - Rails 7.2.3
	-	PostgreSQL version - psql (PostgreSQL) 14.20

* Configuration
	- Database configuration is defined in `config/database.yml` using PostgreSQL.
	- Environment-specific settings are managed in `config/environments`.
	- Email functionality is implemented using ActionMailer with a custom UserMailer for invoice generation.
	- Sensitive values are managed using Rails credentials.
	- Application routes are defined in `config/routes.rb`.
	- Initial product and denomination data are seeded via `db/seeds.rb`.

* Database creation
  - Login-> psql -U postgres
  - Create database -> CREATE DATABASE billing_system_development;
  - List all databases -> \l
	-	Switch / connect to database -> \c billing_system_development
  - List tables in current database -> \dt
  - Example of creating a tabe -> rails generate migration CreateProducts
  - To migrate - > rails db:migrate
  - Exit psql -> \q
  - Seed -> rails db:seed

* Database initialization
 - rails generate model Denomination value:integer available_count:integer
 - rails generate model PurchaseItem purchase:references product:references quantity:integer price_per_unit:float tax_amount:float total_price:float
 - rails generate model Product name:string product_code:string stock:integer price:float tax_percentage:float
 - rails generate model Purchase customer_email:string total_amount:float paid_amount:float balance_amount:float

 - rails db:migrate
 - rails db:seed

* Deployment instructions
	- git clone <https://github.com/sudharsan02sss-cmd/Sudharsan--Billing-sytem-01.git>
	- cd billing_system

	- bundle install - Install dependencies

	* Setup database:
		- rails db:create
		- rails db:migrate
		- rails db:seed

		- rails server/(s) - Start the server
		- http://localhot:3000

* Features:
- Product management with stock, price, and tax percentage

- Billing page to:

Enter customer email

Add multiple purchased products dynamically

Enter quantity per product

Capture cash paid by customer

- Automatic calculation of:

Total amount

Tax

Balance amount

Denomination-based change calculation

Stock validation and deduction

Invoice generation

Invoice sent to customer email using UserMailer

View bill details after creation

* Workflow:
	- On the Billing page, all fields are mandatory.
	- Products are selected using a dropdown, and the selected product name is displayed dynamically.
	- Clicking the Add New button adds a new product field dynamically.
	- Each added product field includes an X (remove) button to remove it from the list.
	- Denomination values are displayed below the form and are preloaded using rails db:seed.
	- Clicking the Generate button sends an email locally and updates the billing page with all required billing details.
	- The application layout includes Home/Dashboard and Products pages for easy navigation.