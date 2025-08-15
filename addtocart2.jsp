<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Cart Page</title>
    <!-- Add your CSS stylesheets and JavaScript files here -->
</head>
<body>
    <header>
        <!-- Add your header content here -->
        <h1>My Shopping Cart</h1>
    </header>
    <main>
        <section id="cart-contents">
            <h2>Cart Contents</h2>
            <table>
                <thead>
                    <tr>
                        <th>Product</th>
                        <th>Price</th>
                        <th>Quantity</th>
                        <th>Total</th>
                        <th>Action</th>
                    </tr>
                </thead>
                <tbody>
                    <!-- Iterate over each item in the cart and display them -->
                    <c:forEach items="${cartItems}" var="item">
                        <tr>
                            <td>${item.product.name}</td>
                            <td>${item.product.price}</td>
                            <td>${item.quantity}</td>
                            <td>${item.product.price * item.quantity}</td>
                            <td>
                                <!-- Form to update quantity or remove item -->
                                <form action="updateCart" method="post">
                                    <input type="hidden" name="productId" value="${item.product.id}">
                                    <input type="number" name="quantity" value="${item.quantity}" min="1">
                                    <button type="submit">Update</button>
                                </form>
                                <form action="removeFromCart" method="post">
                                    <input type="hidden" name="productId" value="${item.product.id}">
                                    <button type="submit">Remove</button>
                                </form>
                            </td>
                        </tr>
                    </c:forEach>
                </tbody>
            </table>
        </section>
        <section id="cart-actions">
            <h2>Cart Actions</h2>
            <p>Total: ${total}</p>
            <a href="checkout.jsp">Proceed to Checkout</a>
            <a href="products.jsp">Continue Shopping</a>
        </section>
    </main>
    <footer>
        <!-- Add your footer content here -->
        <p>&copy; 2024 My Company</p>
    </footer>
</body>
</html>
