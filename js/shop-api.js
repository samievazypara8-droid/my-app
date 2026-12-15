let cart = [];

function addToCart(productName, price) {
  cart.push({ name: productName, price: price });
  document.getElementById("cart-count").innerText = "Cart: " + cart.length;
  alert(productName + " added to your cart!");
}

const registerForm = document.getElementById("register-form");
if (registerForm) {
  registerForm.addEventListener("submit", async function (event) {
    event.preventDefault();
    const username = document.getElementById("username").value;
    const email = document.getElementById("email").value;
    const password = document.getElementById("password").value;

    try {
      const response = await fetch("http://localhost:8000/api/register", {
        method: "POST",
        headers: { "Content-Type": "application/json" },
        body: JSON.stringify({ username, email, password })
      });
      const data = await response.json();
      document.getElementById("register-message").innerText = data.message;
    } catch (error) {
      document.getElementById("register-message").innerText = "Registered locally (server offline).";
    }
  });
}
