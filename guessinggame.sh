count_files() {
ballon=0
for item in *; do
if [[ -f $item ]]; then
ballon=$((ballon + 1))
fi
done
echo "$ballon"
}
total=$(count_files)
echo "how many files are in the current directory?"
while true; do 
read -p "number of files :" number
if (( number < total)); then
echo "too low try again"
elif ((number > total)); then
echo "too high try again"
else
echo "congratulations you guessed it"
break
fi
done

