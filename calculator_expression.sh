#!/bin/bash

precedence() {
    case "$1" in
        "^") echo 3 ;;
        "*"|"/"|"%" ) echo 2 ;;
        "+"|"-") echo 1 ;;
        *) echo 0 ;;
    esac
}

is_operator() {
    case "$1" in
        "+"|"-"|"*"|"/"|"%"|"^") return 0 ;;
        *) return 1 ;;
    esac
}

infix_to_postfix() {
    local infix="$1"
    local -a stack 
    local postfix=""
    local top=-1 

    for token in $(echo "$infix" | awk '{
        gsub(/([\(\)\+\-\*/%^])/, " & ")
        print
    }'); do
        if [[ "$token" =~ ^[0-9]+$ ]]; then
            postfix+="$token "  
        elif [[ "$token" == "(" ]]; then
            stack+=( "$token" )  
            ((top++))
        elif [[ "$token" == ")" ]]; then
            while [[ $top -ge 0 && "${stack[top]}" != "(" ]]; do
                postfix+="${stack[top]} "
                unset 'stack[top]'
                ((top--))
            done
            unset 'stack[top]'  # Remove '('
            ((top--))
        elif is_operator "$token"; then
            while [[ $top -ge 0 && $(precedence "${stack[top]}") -ge $(precedence "$token") ]]; do
                postfix+="${stack[top]} "
                unset 'stack[top]'
                ((top--))
            done
            stack+=( "$token" )  
            ((top++))
        fi
    done

    while [[ $top -ge 0 ]]; do
        postfix+="${stack[top]} "
        unset 'stack[top]'
        ((top--))
    done

    echo "$postfix"
}

evaluate_postfix() {
    local postfix="$1"
    local -a stack  
    local top=-1  

    for token in $postfix; do
        if [[ "$token" =~ ^[0-9]+$ ]]; then
            stack+=( "$token" )  
            ((top++))
        elif is_operator "$token"; then
            if [[ $top -lt 1 ]]; then
                echo "Error: Invalid postfix expression!"
                return 1
            fi
            local b=${stack[top]}
            unset 'stack[top]'
            ((top--))
            local a=${stack[top]}
            unset 'stack[top]'
            ((top--))

            case "$token" in
                "+") result=$((a + b)) ;;
                "-") result=$((a - b)) ;;
                "*") result=$((a * b)) ;;
                "/") result=$((a / b)) ;;
                "%") result=$((a % b)) ;;
                "^") result=$((a ** b)) ;;  
            esac

            stack+=( "$result" )
            ((top++))
        fi
    done

    if [[ $top -ne 0 ]]; then
        echo "Error: Invalid postfix expression!"
        return 1
    fi

    echo "${stack[0]}"
}

read -p "Enter infix expression: " infix_expr
postfix_expr=$(infix_to_postfix "$infix_expr")
echo "Postfix expression: $postfix_expr"

# Evaluate postfix and get the result
result=$(evaluate_postfix "$postfix_expr")
echo "Final Answer: $result"
