display() {
	echo "Enter 1 for addition"
	echo "Enter 2 for subtraction"
	echo "Enter 3 for multiplication"
	echo "Enter 4 for division"
	echo "Enter 5 for modula-operator"
}

choice="continue"
display

while [ $choice != "end" ]
do
	echo "Enter two numbers : "
	read number1
	read number2
	
	read -p "Enter operation you want to perform : " operation
	
	case $operation in
		1) answer=$(echo "$number1 + $number2" | bc -l)
		   echo "The sum of $number1 and $number2 is $answer.";;
		2) answer=$(echo "$number1 - $number2" | bc -l)
		   echo "The subtraction of $number1 and $number2 is $answer.";;
		3) answer=$(echo "$number1 * $number2" | bc -l)
		   echo "The multiplication of $number1 and $number2 is $answer.";;
		4) if [ $number2 -eq 0 ] 
		   then 
			   echo "The divisor is 0. Divide by zero error."
		   else
		   	   answer=$(echo "scale=2; $number1 / $number2" | bc -l)
			   echo "The division of $number1 and $number2 is $answer."
		   fi;;
		5) if [ $number2 -eq 0 ] 
		   then 
			   echo "The divisor is 0. Divide by zero error."
		   else
		   	   answer=$(expr "$number1" % "$number2")

			   echo "The remainder of $number1 and $number2 is $answer."
		   fi;;
		*) echo "Invalid operation. Please enter a valid option." ;;
	esac
	
	echo "Enter end to end the program"
	read choice
done
