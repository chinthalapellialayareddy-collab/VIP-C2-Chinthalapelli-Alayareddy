# AuraMart - Online E-Commerce Marketplace

## 1. Introduction 

### 1.1 Project Title 
AuraMart

### 1.2 Team Members 
| Name | Role |
| :--- | :--- |
| Chinthalapelli Alaya | Full Stack Developer (Frontend, Backend, Database, Documentation) |

This is an individually developed project, with the sole contributor responsible for the end-to-end design, development, testing, and documentation of the application.

---

## 2. Project Overview

### 2.1 Purpose 
**AuraMart** is a web-based e-commerce platform built to streamline online shopping. The system allows users to register, browse products by category, manage a shopping cart, and place and track orders in real time. It features a complete administrative control panel that allows store managers to manage products (CRUD), update order status (e.g., set to shipped or delivered), and oversee user accounts.

The project simplifies database setup by utilizing an in-memory MongoDB server (`mongodb-memory-server`) to enable instant deployment, local development, and evaluation without requiring external database provisioning.

### 2.2 Key Features
* **User Registration & Profile Management**
  * Secure sign-up/login using email and password, with passwords hashed using `bcryptjs` before storage.
  * Profile section to view/edit profile details (first name, last name, location) and view personal order history.
* **Product Catalog & Category Browsing**
  * Browse products by dynamic categories: *Fashion, Electronics, Mobiles, Groceries, and Sports Equipments*.
  * Search results and filtering based on selected categories.
  * Product detail page displaying pricing, discounts, availability, description, brand, ratings, and customer reviews.
* **Shopping Cart & Seamless Checkout**
  * Add, update quantities, and remove products in a dynamic shopping cart context.
  * Auto-calculated order summaries (discounts, tax, shipping, and total price).
  * Structured checkout flow: Shipping address entry -> Payment method selection -> Place Order.
* **Order Management & Tracking**
  * Users can track the status of their orders (e.g., *In-transit*, *Delivered*, *Cancelled*) and cancel active orders with a cancellation reason.
* **Admin Controls & Management**
  * **Dashboard:** High-level metrics showing key business statistics (Total Sales, Total Orders, Total Users, Total Products).
  * **Product Manager:** Create new products, update existing ones, and delete products from the catalog.
  * **Order Manager:** View all orders placed across the system and update order fulfillment status.
  * **User Manager:** View registered users, update details, or delete user accounts.
* **Role-Based Authentication**
  * Authentication is powered by JSON Web Tokens (JWT) stored in HTTP-only cookies and localStorage, restricting admin-only views and routes to verified administrators.

---

## 3. Architecture

The application follows the **MERN** stack architecture (MongoDB, Express.js, React, Node.js) in a client-server model.

```mermaid
graph TD
    Client[React Frontend / Vite] <-->|HTTP / REST API + JWT| Server[Node.js / Express Server]
    Server <--> Database[(In-Memory MongoDB Server)]
```

### 3.1 Frontend Architecture (React)
The frontend is built using React with Vite as the build tool.
* **State Management:** Uses React Context API (`AuthContext` for user session management; `CartContext` for cart state persistence).
* **Routing:** Handled client-side via `react-router-dom` with protection rules to restrict the `/admin` path only to admin users.
* **API Communication:** `axios` fetches and sends JSON data to backend endpoints.
* **Styling:** Styled using a blend of modern CSS custom styles, standard Bootstrap components, and React Icons.
* **Persistence:** User authentication details and shopping cart items persist inside `localStorage`.

### 3.2 Backend Architecture (Node.js + Express.js)
The backend exposes a RESTful API built with Express.js running on Node.js:
* **Models:** Define standard schemas using Mongoose.
* **Middleware:** Authentication guards check for JWTs in incoming requests to populate `req.user` and enforce admin permissions.
* **Routing:** Modular route files split by resource (auth, products, and orders).
* **Database Connection:** Leverages an automatic database initialization script that starts a local in-memory MongoDB instance during application startup.

### 3.3 Database (MongoDB)
Data is stored across three collections, linked logically through references:

| Collection | Key Fields | Purpose |
| :--- | :--- | :--- |
| **users** | `firstName`, `lastName`, `email`, `password`, `location`, `isAdmin` | Stores user credentials and authorization roles. |
| **products** | `name`, `image`, `brand`, `category`, `description`, `price`, `originalPrice`, `discount`, `countInStock`, `reviews` | Stores the catalog of items available for purchase. |
| **orders** | `user`, `orderItems`, `shippingAddress`, `paymentMethod`, `totalPrice`, `status`, `isPaid`, `isDelivered` | Stores order records, items purchased, totals, and delivery status. |

---

## 4. Setup Instructions

### 4.1 Prerequisites
* **Node.js** (v18 or later)
* **npm** (Node Package Manager)

### 4.2 Installation Steps
1. **Clone the repository:**
   ```bash
   git clone https://github.com/chinthalapellialayareddy-collab/Smart-Bridge-2.git
   cd Smart-Bridge-2
   ```

2. **Install Backend dependencies:**
   ```bash
   cd backend
   npm install
   ```

3. **Configure Environment Variables:**
   Create a `.env` file inside the `backend` folder with the following variables:
   ```env
   PORT=5000
   JWT_SECRET=your_jwt_secret_key_here
   NODE_ENV=development
   FRONTEND_URL=http://localhost:5173
   ```
   *(Note: No MONGO_URI is required because the backend runs `mongodb-memory-server` automatically in development mode!)*

4. **Install Frontend dependencies:**
   ```bash
   cd ../frontend
   npm install
   ```

---

## 5. Folder Structure

### 5.1 Client (Frontend) Structure
```
frontend/
  public/               - Static assets (banners, icons)
  src/
    components/
      AdminLayout.jsx   - Dashboard layout with sidebar navigation for Admins
      Navbar.jsx        - Top navigation bar for shopping controls and profile
      Footer.jsx        - Simple layout footer
    context/
      AuthContext.jsx   - Global authentication context (login, signup, logout)
      CartContext.jsx   - Global shopping cart operations
    pages/
      Home.jsx          - Landing page with category links
      Products.jsx      - Products list with filtering
      ProductDetail.jsx - Detailed view of specific product
      Cart.jsx          - Shopping cart page
      Shipping.jsx      - Shipping details form
      Payment.jsx       - Payment method selector
      PlaceOrder.jsx    - Checkout confirmation and checkout action
      Login.jsx         - Sign in page
      Register.jsx      - Register account page
      Profile.jsx       - User profile and personal order history
      admin/
        Dashboard.jsx   - Admin metrics dashboard
        AdminProducts.jsx  - Product list manager
        AdminProductNew.jsx - Add/edit product form
        AdminOrders.jsx   - View all system orders
        AdminUsers.jsx    - View registered users
    App.jsx             - App layout and route setups
    main.jsx            - React bootstrapping code
```

### 5.2 Server (Backend) Structure
```
backend/
  config/
    db.js               - Configures and starts in-memory MongoDB Server
  controllers/
    authController.js   - Register, login, profile, user actions logic
    productController.js - Product CRUD logic
    orderController.js   - Add, fetch, update orders logic
  middleware/
    authMiddleware.js   - Validates JWT and extracts user/admin details
    errorMiddleware.js  - Custom error handling (404 and 500 responses)
  models/
    userModel.js        - User mongoose schema
    productModel.js     - Product mongoose schema
    orderModel.js       - Order mongoose schema
  routes/
    authRoutes.js       - Auth & user management routes
    productRoutes.js    - Product routing endpoints
    orderRoutes.js      - Order placement and status endpoints
  seeder.js             - Populates initial catalog items on launch
  server.js             - Main Express app server file
```

---

## 6. Running the Application

Both servers must run simultaneously. Open two terminal instances:

### 6.1 Start the Backend Server
```bash
cd backend
npm run dev
```
The backend server will launch on `http://localhost:5000`. You will see `In-Memory MongoDB Connected` and `Database empty. Seeding initial data...` on the first launch.

### 6.2 Start the Frontend Server
```bash
cd frontend
npm run dev
```
The frontend application will start on `http://localhost:5173`. Open this URL in your web browser.

---

## 7. API Documentation

All endpoints are prefixed with `/api`. Protected routes require a JWT passed through credentials/authorization headers.

### 7.1 Authentication Routes — `/api/auth`
| Method | Endpoint | Description | Access | Request Body |
| :--- | :--- | :--- | :--- | :--- |
| **POST** | `/register` | Create a new user profile | Public | `firstName`, `lastName`, `location`, `email`, `password` |
| **POST** | `/login` | Authenticate credentials and receive token | Public | `email`, `password` |
| **POST** | `/logout` | Log out and clear user session | Public | None |
| **GET** | `/me` | Get the logged-in user's profile info | Protected | None |
| **GET** | `/users` | Get all registered users | Admin Only | None |
| **PUT** | `/users/:id` | Update user details or admin role | Admin Only | `firstName`, `lastName`, `location`, `isAdmin` |
| **DELETE** | `/users/:id` | Remove a user account | Admin Only | None |

### 7.2 Product Routes — `/api/products`
| Method | Endpoint | Description | Access | Request Body |
| :--- | :--- | :--- | :--- | :--- |
| **GET** | `/` | Fetch all products (optional filters) | Public | None |
| **POST** | `/` | Add a new product to the catalog | Admin Only | `name`, `image`, `brand`, `category`, `description`, `price`, `countInStock` |
| **GET** | `/:id` | Get details of a single product | Public | None |
| **PUT** | `/:id` | Update product information | Admin Only | Product fields |
| **DELETE** | `/:id` | Remove a product | Admin Only | None |

### 7.3 Order Routes — `/api/orders`
| Method | Endpoint | Description | Access | Request Body |
| :--- | :--- | :--- | :--- | :--- |
| **POST** | `/` | Place a new order | Protected | `orderItems`, `shippingAddress`, `paymentMethod`, `taxPrice`, `shippingPrice`, `totalPrice` |
| **GET** | `/myorders` | Get orders placed by current user | Protected | None |
| **GET** | `/:id` | View specific order details | Protected | None |
| **GET** | `/` | Fetch all orders in the system | Admin Only | None |
| **PUT** | `/:id/status` | Update order status | Admin Only | `status` (e.g. 'Shipped', 'Delivered') |
| **PUT** | `/:id/cancel` | Cancel order | Protected | `cancelReason` |

---

## 8. Authentication & Authorization

1. **Password Encryption:** User passwords are encrypted using `bcryptjs` with 10 salt rounds before database insertion.
2. **Session Verification:** On a successful login, the server issues a signed JSON Web Token (JWT) that encodes the user's ID and admin privileges.
3. **HTTP-only Cookies:** Tokens are placed in safe, stateless cookies or headers.
4. **Fulfillment Check:** Admin dashboards and actions check for the `isAdmin` boolean flag, returning `403 Forbidden` for unauthorized requests.

---

## 9. User Interface (UI)

* **Home Page:** Welcomes shoppers with category banners for fast navigation.
* **Product Catalog:** Renders responsive cards containing prices, discounts, and brand tags.
* **Product Detail:** Full screen layout showing stock availability and custom customer rating stars.
* **Cart Page:** Summarizes quantities, lists item pictures, and computes totals.
* **Checkout Pages:** Interactive form validation for shipping location and payment methods.
* **User Profile:** Displays personal stats and order progress cards.
* **Admin Dashboard:** Includes metrics grid cards, product/order CRUD lists, and user role switches.

---

## 10. Testing

* **Backend Validation:** Validated API endpoints via Postman requests, checking response payloads, header validation, and error states.
* **Session and Cart Persistence:** Checked that cart items and user profiles are preserved across page updates.
* **Role Restricting:** Validated that typing `/admin` paths in the browser redirects standard customer accounts back to `/login` or `/`.
* **State Verification:** Checked database models dynamically using server logs to ensure order placements decrease inventory stock counts correctly.

---

## 11. Screenshots and Demo

A walkthrough of the application:
* Account registration and login.
* Selecting items and confirming checkout.
* Admin panel view (dashboard graphs, inventory management, order list).
* Admin changing order status to "Delivered".
* Customer checking updated delivery status in their profile dashboard.

---

## 12. Known Issues

* **Ephemeral Database State:** Since the system runs an in-memory database (`mongodb-memory-server`), all product, user, and order additions are cleared when the server process is restarted. Let the server run continuously or switch to MongoDB Atlas if persistent storage is desired.
* **Local Images:** Requires manual public image assets or links from Unsplash. Direct image uploads via forms are currently simulated with URLs.

---

## 13. Future Enhancements

* **Database Persistence:** Integrate a persistent MongoDB Atlas cluster connection string.
* **Payment Integration:** Implement Stripe or Razorpay checkout APIs.
* **Image Uploads:** Set up Multer and Cloudinary to host product images.
* **Faceted Search:** Add search queries, price range slider controls, and rating filters.
* **Email Notifications:** Automatic order confirmations sent via Nodemailer.
