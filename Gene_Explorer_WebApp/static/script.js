// Switch between sections
function showSection(sectionName) {

    //All the sections are hidden first
    document.getElementById("genes").style.display = "none";
    document.getElementById("diseases").style.display = "none";
    document.getElementById("mutations").style.display = "none";

    //Show the selected section by changing its display property to "block"
    //sectionName is passed from the onclick event in the HTML file
    document.getElementById(sectionName).style.display = "block";

    // Load the selected section's data
    if (sectionName === "genes")
    {
        searchGenes();
    }

    else if (sectionName === "diseases")
    {
        searchDiseases();
    }

    else if (sectionName === "mutations")
    {
        searchMutations();
    }
}



// Search for genes
function searchGenes() {

    // Read the gene name entered by the user
    let name = document.getElementById("geneSearch").value;

    // Send a request to Flask
    ///api/genes is the endpoint in Flask app.py
    //? is used to pass query parameters, in this case the gene name
    // encodeURIComponent is used to encode the gene name to make it safe for use in a URL
    //name = BRCA1, the URL will be /api/genes?name=BRCA1

    fetch(`/api/genes?name=${encodeURIComponent(name)}`)

        //fetching data takes time so we use then to wait for the response before proceeding
    
        // Convert the response into JSON
        .then(response => response.json())

        // Display the gene records

        // data is the JSON data returned from the Flask endpoint
        .then(data =>
        {
            // Initialize an empty string to hold the HTML output
            let output = "";

            // Check whether any matching genes were found
            if (data.length === 0)
            {
                output = "No genes found.";
            }
            else
            {
                // Start creating an HTML table
                //table border='1' creates a table with a border of 1 pixel
                output = output + "<table border='1'>";

                output = output + "<tr>";

                // Display the column names as table headings
                // Object.keys(data[0]) gets all column names from the first gene record
                Object.keys(data[0]).forEach(column =>
                {
                    output = output + `<th>${column}</th>`;
                });

                output = output + "</tr>";

                // Loop through the data and create HTML elements for each gene record
                data.forEach(gene =>
                {
                    // Start a new table row for each gene
                    output = output + "<tr>";

                    // Object.values(gene) gets all the values of that gene record
                    Object.values(gene).forEach(value =>
                    {
                        // Add each value inside a table cell
                        output = output + `<td>${value}</td>`;
                    });

                    output = output + "</tr>";
                });

                // Close the HTML table
                output = output + "</table>";
            }

            // Display the output in the geneResults div
            // JavaScript creates the HTML content and puts it inside the HTML block
            // innerHTML is used to set the HTML content of an element
            // geneResults is the id of the div in the HTML file where the results will be displayed

            document.getElementById("geneResults").innerHTML = output;
        })

        // Handle errors
        .catch(error => 
            {
            console.log("Error:", error);
            });
}
// Search for diseases
function searchDiseases()
{
    // Read the disease name entered by the user
    let name = document.getElementById("diseaseSearch").value;

    // Send a request to Flask
    fetch(`/api/diseases?name=${encodeURIComponent(name)}`)

        // Convert the response into JSON
        .then(response => response.json())

        // Display the disease records
        .then(data =>
        {
            // Initialize an empty string to hold the HTML output
            let output = "";

            // Check whether any disease records were found
            if (data.length === 0)
            {
                output = "No diseases found.";
            }
            else
            {
                // Start creating an HTML table
                output = output + "<table>";

                // Display the column names as table headings
                output = output + "<tr>";

                Object.keys(data[0]).forEach(column =>
                {
                    output = output + `<th>${column}</th>`;
                });

                output = output + "</tr>";

                // Loop through the data and create rows for each disease
                data.forEach(disease =>
                {
                    output = output + "<tr>";

                    // Get all values of the disease record
                    Object.values(disease).forEach(value =>
                    {
                        output = output + `<td>${value ?? ""}</td>`;
                    });

                    output = output + "</tr>";
                });

                // Close the table
                output = output + "</table>";
            }

            // Display the output in the diseaseResults div
            document.getElementById("diseaseResults").innerHTML = output;
        })

        // Handle errors
        .catch(error =>
        {
            console.log("Error:", error);
        });
}
// Search for mutations

// Search for mutations
function searchMutations()
{
    // Read the mutation name entered by the user
    let name = document.getElementById("mutationSearch").value;

    // Send a request to Flask for mutation records
    fetch(`/api/mutations?name=${encodeURIComponent(name)}`)

        // Convert the response into JSON
        .then(response => response.json())

        // Display the mutation records
        .then(data =>
        {
            // Initialize an empty string to hold the HTML output
            let output = "";

            // Check whether any mutation records were found
            if (data.length === 0)
            {
                output = "No mutations found.";
            }
            else
            {
                // Start creating an HTML table
                output = output + "<table>";

                // Display the column names as table headings
                output = output + "<tr>";

                Object.keys(data[0]).forEach(column =>
                {
                    output = output + `<th>${column}</th>`;
                });

                // Add Action column
                output = output + "<th>Action</th>";

                output = output + "</tr>";

                // Loop through the data and create rows for each mutation
                data.forEach(mutation =>
                {
                    output = output + "<tr>";

                    // Get all values of the mutation record
                    Object.values(mutation).forEach(value =>
                    {
                        output = output + `<td>${value ?? ""}</td>`;
                    });

                    //mutation (Javascript object) is converted to a JSON string and then encoded to be safely passed in the URL
                    let mutationData = encodeURIComponent(JSON.stringify(mutation));
                    
                    // Add Edit button and delete button for each mutation

                    output = output +
                    `<td><button onclick="editMutation(${mutation.mutation_id}, '${mutationData}')">Edit</button>
                    <button onclick="deleteMutation(${mutation.mutation_id})">Delete</button>
                    </td>`;
                });

                // Close the table
                output = output + "</table>";
            }

            // Display the output in the mutationResults div
            document.getElementById("mutationResults").innerHTML = output;
        })

        // Handle errors
        .catch(error =>
        {
            console.log("Error:", error);
        });
}


// Show or hide the mutation form
function showMutationForm() {

    let form = document.getElementById("mutationForm");
    // Toggle the display property of the form
    //if none, show the form, else hide the form

    if (form.style.display === "none") {
        form.style.display = "block";
    }
    //else condition works when the form is already displayed, so we hide it
    else {
        form.style.display = "none";
    }

}

// Add a new mutation

// getElementById() finds an HTML element using its unique id.
// Here, it finds the mutation form in index.html.
// addEventListener() attaches an event to an HTML element.
// "submit" means the function runs when the form is submitted.
// addMutation is the function that will handle the submission.
document.getElementById("mutationForm").addEventListener("submit", addMutation);

//event is the event object that is passed to the function when the form is submitted
//event has information about the event, such as the target element and the type of event

function addMutation(event) {
    
    // Prevent page from reloading when the form is submitted
    event.preventDefault();

    // Get values from the form using getElementById() and .value
    let geneId = document.getElementById("geneId").value;
    let mutationType = document.getElementById("mutationType").value;
    let mutationDetails = document.getElementById("mutationDetails").value;

     // Send mutation data to Flask using POST
     //fetch() is a JavaScript function that allows you to make HTTP requests to a server (flask here)

    fetch("/api/mutations", {

        method: "POST",

        // Specify that we are sending JSON data (data format type)
        headers: 
        {
            "Content-Type": "application/json"
        },

        // Convert JavaScript object into JSON format
        body: JSON.stringify
        (
        {
            gene_id: geneId,
            mutation_type: mutationType,
            mutation_details: mutationDetails
        }
        )

    })

    // Convert Flask's JSON response into a JavaScript object
    .then(response => response.json())

    //data is the javascript object from response.json() which contains the message from Flask
    //data.message is the message returned by Flask in the JSON response
    // Display the message returned by Flask - alert() shows a popup message to the user

    .then(data => {
    alert(data.message);

    // Clear the form after adding
    document.getElementById("mutationForm").reset();

    // Refresh the mutation table
    searchMutations();
});
}

// Open the Edit Mutation form
function editMutation(id, mutationData)
{
    // Convert the received text back into a JavaScript object
    let mutation = JSON.parse(decodeURIComponent(mutationData));

    // Show the Edit form
    document.getElementById("editMutationForm").style.display = "grid";

    // Store the mutation ID
    document.getElementById("editMutationId").value = id;

    // Fill the form with existing values
    document.getElementById("editGeneId").value = mutation.gene_id;
    document.getElementById("editMutationType").value = mutation.mutation_type;
    document.getElementById("editMutationDetails").value = mutation.mutation_details;
}

// Update an existing mutation
function updateMutation(event)
{
    // Prevent page from reloading
    event.preventDefault();

    // Get the mutation ID and updated values
    let id = document.getElementById("editMutationId").value;
    let geneId = document.getElementById("editGeneId").value;
    let mutationType = document.getElementById("editMutationType").value;
    let mutationDetails = document.getElementById("editMutationDetails").value;

    // Send updated data to Flask using PUT
    fetch(`/api/mutations/${id}`, {

        method: "PUT",

        // Specify JSON format
        headers: {
            "Content-Type": "application/json"
        },

        // Send updated values
        body: JSON.stringify({
            gene_id: geneId,
            mutation_type: mutationType,
            mutation_details: mutationDetails
        })

    })

    // Convert Flask response into JSON
    .then(response => response.json())

    // Display response and refresh table
    .then(data => {
        alert(data.message);

        // Hide the Edit form
        document.getElementById("editMutationForm").style.display = "none";

        // Refresh mutation records
        searchMutations();
    })

    .catch(error => {
        console.log("Error:", error);
    });
}

// Update an existing mutation
function updateMutation(event)
{
    // Prevent page from reloading
    event.preventDefault();

    // Get the mutation ID and updated values
    let id = document.getElementById("editMutationId").value;
    let geneId = document.getElementById("editGeneId").value;
    let mutationType = document.getElementById("editMutationType").value;
    let mutationDetails = document.getElementById("editMutationDetails").value;

    // Send updated data to Flask using PUT
    fetch(`/api/mutations/${id}`, {

        method: "PUT",

        // Specify JSON format
        headers: {
            "Content-Type": "application/json"
        },

        // Send updated values
        body: JSON.stringify({
            gene_id: geneId,
            mutation_type: mutationType,
            mutation_details: mutationDetails
        })

    })

    // Convert Flask response into JSON
    .then(response => response.json())

    // Display response and refresh table
    .then(data => {
        alert(data.message);

        // Hide the Edit form
        document.getElementById("editMutationForm").style.display = "none";

        // Refresh mutation records
        searchMutations();
    })

    .catch(error => {
        console.log("Error:", error);
    });
}

// Handle Edit form submission
document.getElementById("editMutationForm").addEventListener("submit", updateMutation);

// Delete an existing mutation
function deleteMutation(id)
{
    // Ask for confirmation before deleting
    if (confirm("Are you sure you want to delete this mutation?"))
    {
        // Send DELETE request to Flask
        fetch(`/api/mutations/${id}`, {
            method: "DELETE"
        })

        // Convert Flask response into JSON
        .then(response => response.json())

        // Display message and refresh table
        .then(data => {
            alert(data.message);

            // Refresh mutation records
            searchMutations();
        })

        .catch(error => {
            console.log("Error:", error);
        });
    }
}