count_files() {
ballon=0
for item in *; do
if [[ -f $item ]]; then
ballon=$((ballon + 1))
fi
done
echo "$ballon"
}
total=$(count_file)
echo "how many files are in the current directory?"
while true; do
echo -r guess || exit 1
if [[ ! $guess =~ ^[0-9]+$ ]]; then
echo "please enter a whole number"
elif (( 10#$guess < total)); then
echo "too low try again"
elif ((10#$guess > total)); then
echo "too high try again"
else
echo "congratulations you guessed it"
break
fi
done
