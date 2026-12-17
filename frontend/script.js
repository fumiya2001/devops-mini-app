async function callAPI(endpoint) {
    const result = document.getElementById("result");

    try {
        const response = await fetch("/api" + endpoint);
        const data = await response.json();

        result.textContent = JSON.stringify(data, null, 2);
    } catch (error) {
        result.textContent = error.message;
    }
}