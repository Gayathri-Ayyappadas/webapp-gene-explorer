# Gene Explorer Web Application
A learning project exploring full-stack web development through a biological dataset, using HTML, CSS, JavaScript, Flask and MySQL. Implements CRUD operations for mutation records and search functionality for genes, diseases and mutations. Code.docx has the code whose comments can be referred to learn about each line of the code.
## Biological Concepts Demonstrated

This project uses a biological dataset to demonstrate how biological information can be organized, stored, retrieved, and managed using programming.

The dataset covers four main concepts:

### 1. Genes
Genes are segments of DNA that contain instructions for producing functional products, such as proteins.

The application stores gene information such as:
- Gene name
- Organism
- Chromosome location

### 2. Diseases
The application contains information about diseases and their descriptions. This demonstrates how disease-related biological information can be stored and retrieved systematically.

### 3. Genetic Mutations
A mutation is a change in the DNA sequence.

The application stores mutation records associated with genes, including:
- Mutation type
- Mutation details
- Associated gene ID

This demonstrates how genetic variation can be represented as structured data.

### 4. Gene-Disease Relationships
Genes and diseases are connected through a separate relationship table.

This demonstrates how biological relationships can be represented using relational database concepts, particularly primary keys and foreign keys.

## What Can You Learn from This Project?

This project can be used as a beginner-friendly example of how to build a database-driven web application.

By exploring the source code, readers can learn:

### Frontend Development
- How HTML structures a webpage.
- How CSS controls layout and appearance.
- How JavaScript accesses and modifies HTML elements using the DOM.
- How event listeners respond to user interactions.
- How the Fetch API communicates with a backend.

### Backend Development with Flask
- What a web server does.
- How Flask routes handle different URLs.
- The difference between GET, POST, PUT, and DELETE requests.
- How Flask receives JSON data from JavaScript.
- How Python processes requests and returns JSON responses.

### Database Management with MySQL
- How relational databases organize information into tables.
- How primary keys and foreign keys connect records.
- How Python connects to a MySQL database.
- How SQL queries retrieve, insert, update, and delete records.

### Full-Stack Integration
- How the frontend, backend, and database communicate.
- How data travels from a user action to a database operation and back to the webpage.
- How separate technologies work together in a single application.

## Learning Through Code Comments

The source code includes explanatory comments describing the purpose of important statements, functions, and operations.

The intention is to make the implementation easier to follow for beginners who may be unfamiliar with Flask, JavaScript, or database connectivity.

Readers are encouraged to explore the code alongside the application to understand how each part contributes to the overall functionality.

## Learning Outcomes

After studying and experimenting with this project, a beginner should be able to understand the basic architecture of a full-stack web application, perform database operations through a backend API, handle frontend interactions using JavaScript, and apply these concepts to a structured biological dataset.
