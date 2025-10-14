declare -A viewingData

while IFS=, read -r customerID viewingDate content duration; do
	if [[ -v viewingData[${customerID}]]; then
		data = ${viewingData[${customerID}]}
		viewingData[customerID]=data+${duration}
	else	
		viewingData[customerID]=data+${duration}
	fi

done < viewingData.csv

echo ${viewingData}
