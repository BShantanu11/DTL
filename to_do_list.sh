#!/bin/bash

TODO_FILE="$1"

# list tasks
list_todos() {
    if [[ ! -s $TODO_FILE ]]; then
        echo "To-Do list is empty."
        return
    fi

    echo "To-Do List:"
    line_num=1

    while IFS= read -r line; do
        echo "$line_num. $line"
        ((line_num++))
    done < "$TODO_FILE"
}


# add a task at the end
add_todo() {
    temp_file="temp_todo.txt"

    if [[ -s "$TODO_FILE" ]]
    then
        while IFS= read -r line
        do
            echo "$line" >> "$temp_file"
        done < "$TODO_FILE"
    fi

    echo "$*" >> "$temp_file"
    echo "Task added is: $*"

    mv "$temp_file" "$TODO_FILE"
}


# prepend a task at the beginning
prepend_todo() {
    echo "Task prepended is: $*"
    
    temp_file="temp_todo.txt"

    echo "$*" > "$temp_file"

    while IFS= read -r line; do
        echo "$line" >> "$temp_file"
    done < "$TODO_FILE"

    mv "$temp_file" "$TODO_FILE"
}

# append a task at the end
append_todo() {
    add_todo "$*"
}

# remove a task by its number
remove_todo() {
    list_todos
    read -p "Enter task number to remove: " task_num

    if ! [[ "$task_num" =~ ^[0-9]+$ ]]; then
        echo "Invalid input! Please enter a valid task number."
        return
    fi

    temp_file="temp_todo.txt"
    current_line=0 

    while IFS= read -r line; do
        ((current_line++)) 
        if [[ $current_line -ne $task_num ]]; then
            echo "$line" >> "$temp_file"
        fi
    done < "$TODO_FILE"

    mv "$temp_file" "$TODO_FILE"
    echo "Task $task_num removed successfully."
}


# sort tasks alphabetically
sort_todos() {
    mapfile -t tasks < "$TODO_FILE"
    
    n=${#tasks[@]}
    
    for ((i = 0; i < n - 1; i++))
    do
        for ((j = 0; j < n - i - 1; j++))
        do
            if [[ "${tasks[j]}" > "${tasks[j+1]}" ]]
            then
                temp="${tasks[j]}"
                tasks[j]="${tasks[j+1]}"
                tasks[j+1]="$temp"
            fi
        done
    done
    
    > "$TODO_FILE"
    for task in "${tasks[@]}"; do
        echo "$task" >> "$TODO_FILE"
    done
    
    echo "Tasks are sorted alphabetically."
}


# remove duplicate tasks
deduplicate_todos() {
    unique_tasks=()
    
    while IFS= read -r line; do
        is_duplicate=false
        for task in "${unique_tasks[@]}"; do
            if [[ "$task" == "$line" ]]; then
                is_duplicate=true
                break
            fi
        done

        if [[ "$is_duplicate" == false ]]; then
            unique_tasks+=("$line")
        fi
    done < "$TODO_FILE"

    > "$TODO_FILE"
    for task in "${unique_tasks[@]}"; do
        echo "$task" >> "$TODO_FILE"
    done

    echo "Duplicate tasks are removed."
}




PS3="Choose an option from following : "
options=("List Tasks" "Add Task" "Remove Task" "Sort Tasks" "Prepend Task" "Append Task" "Deduplicate" "Exit")
select opt in "${options[@]}"; do
    case $opt in
        "List Tasks") 
            list_todos
            ;;
        "Add Task") 
            read -p "Enter your task : " task
            add_todo "$task"
            list_todos
            ;;
        "Remove Task") 
            remove_todo 
            list_todos
            ;;
        "Sort Tasks") 
            sort_todos 
            list_todos
            ;;
        "Prepend Task") 
            read -p "Enter your task : " task
            prepend_todo "$task"
            list_todos
            ;;
        "Append Task") 
            read -p "Enter your task : " task
            append_todo "$task"
            list_todos
            ;;
        "Deduplicate") 
            deduplicate_todos
            list_todos
            ;;
        "Exit") 
            break
            ;;
        *) 
            echo "Invalid option!"
            ;;
    esac
done

