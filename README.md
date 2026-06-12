# Head Empty Shop :D 🛒

## Project Description

Head Empty Shop is a full-stack Ruby on Rails e-commerce application where shoppers can browse products, add them to a cart, place orders, and write reviews. Admins can manage products and view all orders. Users must be logged in to checkout and write reviews.

---

## Main Features

- **User Authentication** — Sign up, log in, log out with session management
- **Shopper View** — Browse product catalog, view product details, add to cart
- **Shopping Cart** — Add/remove items, increase/decrease quantity, per-user cart
- **Checkout** — Place orders with name, email, address, and payment type
- **Order History** — Logged-in users can view their own past orders
- **Product Reviews** — Logged-in users can write, edit, and delete their own reviews
- **Average Rating** — Each product displays its average review rating
- **Admin Panel** — Admins can create, edit, and delete products; view all orders
- **Access Control** — Users can only see their own orders; only admins can manage products

---

## Models and Associations

```
User
  has_one :cart
  has_many :orders
  has_many :reviews

Product
  has_one_attached :image
  has_many :cartitems, dependent: :destroy
  has_many :reviews, dependent: :destroy

Cart
  belongs_to :user, optional: true
  has_many :cartitems, dependent: :nullify

Cartitem
  belongs_to :cart
  belongs_to :product

Order
  belongs_to :user
  has_many :cartitems

Review
  belongs_to :user
  belongs_to :product
```

---

## How to Run the Application

### Prerequisites
- Ruby 3.x
- Rails 8.x
- Bundler

### Setup

```bash
# Clone the repository
git clone <repo-url>
cd online-store

# Install dependencies
bundle install

# Set up the database
bin/rails db:create
bin/rails db:migrate
bin/rails db:seed

# Start the server
bin/rails server
```

Visit `http://localhost:3000` in your browser.

---

## Sample Login Credentials

### Admin
| Email | Password |
|-------|----------|
| admin@store.com | password |

### Regular Users
| Email | Password |
|-------|----------|
| alice@example.com | password |
| bob@example.com | password |
| carol@example.com | password |

---

## Screenshots

### Shopper Page
![Shopper Page](docs/screenshots/shopper.png)

### Admin Products Page
![Admin Page](docs/screenshots/admin.png)

---

## Known Limitations

- Adding items to the cart refreshes the whole page
- No payment processing — payment type is selected but not charged
- No user profile editing — users cannot change their name, email, or password after signing up
- Image uploads are stored locally