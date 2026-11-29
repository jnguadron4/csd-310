# Name: Jonathan Guadron
# Date: November 28, 2026
# Assignment: Module 7.2 - Movies: Update & Deletes
# Purpose: Display films, insert Goal!, update Alien to Horror, and delete Gladiator from the movies database.

from pathlib import Path

import mysql.connector
from dotenv import dotenv_values


def show_films(cursor, title):
    """Display films with their director, genre, and studio."""
    cursor.execute("""
        SELECT film_name AS Name,
               film_director AS Director,
               genre_name AS Genre,
               studio_name AS Studio
        FROM film
        INNER JOIN genre ON film.genre_id = genre.genre_id
        INNER JOIN studio ON film.studio_id = studio.studio_id
        ORDER BY film_id
    """)

    films = cursor.fetchall()

    print("\n-- {} --".format(title))

    for film in films:
        print(
            "Film Name: {}\nDirector: {}\n"
            "Genre Name: {}\nStudio Name: {}\n".format(
                film[0], film[1], film[2], film[3]
            )
        )


secrets = dotenv_values(Path(__file__).with_name(".env"))

config = {
    "user": secrets["USER"],
    "password": secrets["PASSWORD"],
    "host": secrets["HOST"],
    "database": secrets["DATABASE"],
    "raise_on_warnings": True,
}

db = None
cursor = None

try:
    db = mysql.connector.connect(**config)
    cursor = db.cursor()

    # Display the original films.
    show_films(cursor, "DISPLAYING FILMS")

    # Insert Goal! using an existing studio and genre.
    cursor.execute("""
        INSERT INTO film (
            film_name, film_releaseDate, film_runtime,
            film_director, studio_id, genre_id
        )
        VALUES (
            %s, %s, %s, %s,
            (SELECT studio_id FROM studio WHERE studio_name = %s),
            (SELECT genre_id FROM genre WHERE genre_name = %s)
        )
    """, (
        "Goal!", 2005, 118, "Danny Cannon",
        "Universal Pictures", "Drama"
    ))
    db.commit()

    show_films(cursor, "DISPLAYING FILMS AFTER INSERT")

    # Change Alien's genre to Horror.
    cursor.execute("""
        UPDATE film
        SET genre_id = (
            SELECT genre_id FROM genre WHERE genre_name = %s
        )
        WHERE film_name = %s
    """, ("Horror", "Alien"))
    db.commit()

    show_films(
        cursor,
        "DISPLAYING FILMS AFTER UPDATE- Changed Alien to Horror"
    )

    # Delete Gladiator.
    cursor.execute(
        "DELETE FROM film WHERE film_name = %s",
        ("Gladiator",)
    )
    db.commit()

    show_films(cursor, "DISPLAYING FILMS AFTER DELETE")

except mysql.connector.Error as err:
    if db is not None:
        db.rollback()
    print("Database error: {}".format(err))

finally:
    if cursor is not None:
        cursor.close()
    if db is not None:
        db.close()