from flask import Flask, jsonify, request, render_template

#Flask is a micro web framework written in Python.
#jsonify is a function in Flask that converts Python dictionaries into JSON responses.
#request is an object in Flask that contains data about the incoming HTTP request.
#render_template is a function in Flask that renders HTML templates and returns them as responses.

import mysql.connector
#mysql.connector is a Python library that provides an interface to connect to MySQL databases.

import os
#os is a built-in Python module that provides a way to interact with the operating system, such as reading environment variables or working with file pat

from getpass import getpass
#getpass is a function in the getpass module that prompts the user for a password (here for mysql password)

pwd = getpass("Enter MySQL password: ")
app = Flask(__name__)

# Database connection
def get_connection():
    return mysql.connector.connect(
        host="localhost",
        user="root",
        password= pwd,
        database="genedata"
    )


# Home route
@app.route("/")
def home():
    #return the home page html file in index.html with render_template function
    return render_template("index.html")


# Retrieve genes with GET method
@app.route("/api/genes", methods=["GET"])
def get_genes():

    # Establish database connection
    connection = get_connection()

    # Get search term sent by JavaScript by request method
    gene_name = request.args.get("name")

    # Create cursor
    cursor = connection.cursor(dictionary=True)

    # Search for the gene if a name is provided
    if gene_name:
        cursor.execute(
            "SELECT * FROM genes WHERE gene_name LIKE %s",
            (f"%{gene_name}%",)
        )
    
    #else print all genes if no name is provided
    else:
        cursor.execute("SELECT * FROM genes")

    # Retrieve records
    records = cursor.fetchall()

    # Close cursor and connection
    cursor.close()
    connection.close()

    # Return records in JSON format
    return jsonify(records)

# Retrieve diseases with GET method
@app.route("/api/diseases", methods=["GET"])
def get_diseases():
    connection = get_connection()
    cursor = connection.cursor(dictionary=True)

    disease_name = request.args.get("name")

    if disease_name:
        cursor.execute(
            "SELECT * FROM disease WHERE disease_name LIKE %s",
            (f"%{disease_name}%",)
        )
    else:
        cursor.execute("SELECT * FROM disease")

    records = cursor.fetchall()

    cursor.close()
    connection.close()

    return jsonify(records)

# Retrieve mutations with GET method
@app.route("/api/mutations", methods=["GET"])
def get_mutations():

    connection = get_connection()
    cursor = connection.cursor(dictionary=True)

    mutation_name = request.args.get("name")

    if mutation_name:
        cursor.execute(
            "SELECT * FROM mutations WHERE mutation_details LIKE %s",
            (f"%{mutation_name}%",)
        )
    else:
        cursor.execute("SELECT * FROM mutations")

    records = cursor.fetchall()

    cursor.close()
    connection.close()

    return jsonify(records)

# Add a new mutation using POST method
@app.route("/api/mutations", methods=["POST"])
def add_mutation():

    # Receive data sent by JavaScript
    data = request.get_json()

    gene_id = data.get("gene_id")
    mutation_type = data.get("mutation_type")
    mutation_details = data.get("mutation_details")

    # Connect to database
    connection = get_connection()
    cursor = connection.cursor()

    # Insert mutation into database
    cursor.execute(
        "INSERT INTO mutations (gene_id, mutation_type, mutation_details) VALUES (%s, %s, %s)",
        (gene_id, mutation_type, mutation_details)
    )

    connection.commit()

    cursor.close()
    connection.close()

    return jsonify({"message": "Mutation added successfully!"})

# Update an existing mutation using PUT method
@app.route("/api/mutations/<int:mutation_id>", methods=["PUT"])
def update_mutation(mutation_id):

    # Receive updated data from JavaScript
    data = request.get_json()

    gene_id = data.get("gene_id")
    mutation_type = data.get("mutation_type")
    mutation_details = data.get("mutation_details")

    # Connect to database
    connection = get_connection()
    cursor = connection.cursor()

    # Update the selected mutation
    cursor.execute(
        """UPDATE mutations
        SET gene_id = %s, mutation_type = %s, mutation_details = %s
        WHERE mutation_id = %s""",
        (gene_id, mutation_type, mutation_details, mutation_id)
    )

    connection.commit()

    cursor.close()
    connection.close()

    return jsonify({"message": "Mutation updated successfully!"})


# Delete an existing mutation using DELETE method
@app.route("/api/mutations/<int:mutation_id>", methods=["DELETE"])
def delete_mutation(mutation_id):

    # Connect to database
    connection = get_connection()
    cursor = connection.cursor()

    # Delete the selected mutation
    cursor.execute(
        "DELETE FROM mutations WHERE mutation_id = %s",
        (mutation_id,)
    )

    connection.commit()

    cursor.close()
    connection.close()

    return jsonify({"message": "Mutation deleted successfully!"})

# Run Flask application
if __name__ == "__main__":
    app.run(debug=True, use_reloader=False)