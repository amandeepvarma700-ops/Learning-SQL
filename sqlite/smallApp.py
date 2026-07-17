import sqlite3
conn = sqlite3.connect("Youtube_manager.db")

cursor = conn.cursor()

cursor.execute('''
        CREATE TABLE IF NOT EXISTS videos(
               id INTEGER PRIMARY KEY,
               name TEXT NOT NULL,
               time TEXT NOT NULL
               )
''')
def list_videos():
    cursor.execute("SELECT * FROM videos")
    for row in cursor.fetchall():
        print(row)

def add_videos(name,time):
    cursor.execute("INSERT INTO videos(name,time) VALUES (?,?) ",(name,time))
    conn.commit()
    

def update_videos(video_id,name,time):
    cursor.execute("""
    
    UPDATE videos
    SET name = ?,time = ?
    WHERE id = ?
""",(name,time,video_id))
    conn.commit()
    

def delete_videos(video_id):
    cursor.execute("""

    DELETE From videos
    WHERE id = ?
""",(video_id,))
    conn.commit()
    

def exit_videos():
    print("Thanks for using the app")
    

def main():
    while(True):
        print("\n Youtube manager")
        print("1. List videos")
        print("2. Add videos")
        print("3. Update videos")
        print("4. Delete Videos")
        print("5. Exit App")
        choice = input("Enter your choice: ")

        match(choice):
            case '1':
                list_videos()
            case '2':
                name = input("Enter the video name: ")
                time = input("Enter the video time: ")

                add_videos(name,time)
            case '3':
                video_id = input("Enter video ID to update: ")
                name = input("Enter the video name: ")
                time = input("Enter the video time: ")
                update_videos(video_id,name,time)

            case '4':
                video_id = input("Enter video ID to delete: ")
                delete_videos(video_id)
            case '5':
                exit_videos()
                break;
            case _:
                print("Invalid choice")


if __name__ == "__main__":
    main()

conn.close()


    
