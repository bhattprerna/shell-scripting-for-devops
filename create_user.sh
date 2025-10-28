read -p "Enter username:" username
echo "Your name is $username"

sudo useradd -m $username

echo "New user added successfully"

