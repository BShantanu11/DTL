sum=0
count=0
average=0

echo "Enter numbers that you want to perform operations."
echo "type end if numbers are finished."
echo "Enter : "

while true
do
	read number
	if [ $number == "end" ]
	then
		break
	fi
	sum=$(echo "scale=2; $sum + $number" | bc)
	let count++
done

if [ $count == 0 ]
then
	echo "No number is entered."
else
	average=$(echo "scale=2; $sum/$count" | bc)
	echo "The sum of number is $sum"
	echo "The average of numbers is $average"
fi

