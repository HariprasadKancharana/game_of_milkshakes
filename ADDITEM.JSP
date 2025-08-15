<html>
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Book item Admin Panel</title>
        <style>
       body {
    background-image: url('e.jpg');
    background-size: cover;
    background-repeat: no-repeat;
    font-family: Arial, sans-serif;
    margin: 20px;
    color: white;
}

form {
    max-width: 400px; /* Adjust the maximum width of the form */
    margin: 0 auto; /* Center the form horizontally */
    background-color: rgba(255, 255, 255, 0.7);
    padding: 20px;
    border-radius: 10px;
    margin-top:10%;
}

label {
    display: block;
    margin-bottom: 10px;
    font-weight: bold;
    color:purple;
}

input[type="text"], select {
    width: 100%;
    padding: 12px 20px;
    margin: 8px 0;
    display: inline-block;
    border: 1px solid #ccc;
    border-radius: 4px;
    box-sizing: border-box;
}

input[type="submit"] {
    width: 100%;
    background-color: #4CAF50;
    color: white;
    padding: 14px 20px;
    margin: 8px 0;
    border: none;
    border-radius: 4px;
    cursor: pointer;
    transition: background-color 0.3s;
    display: block; /* Display the button as a block element */
}

input[type="submit"]:hover {
    background-color: #45a049;
}


            </style>
    </head>
    <body>
    
        <script src="jquery.js"></script>
    
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <body>
    <form action="r.jsp" method="POST">
    <h2><center>Add New ITEM</center></h2>
        <label for="title">ITEM:</label>
        <input type="text" id="title" name="t1" required><br>

        <label for="price">Price:</label>
        <input type="text" id="price" name="t2" required><br>

        <input type="submit" value="Add ITEM">
    </form>

    </body>
</html>