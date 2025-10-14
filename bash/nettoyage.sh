while IFS=, read -r customerID name email age city subscription; do
	
	#echo ${customerID} ${name} ${email} ${age} ${city} ${subscription}
	
	if [[ -z "${subscription}" ]] || [[ -z "${city}" ]] || [[ -z "${age}" ]] || [[ -z "${email}" ]] || [[ -z "${name}" ]] || [[ -z "${customerID}" ]]; then 
		echo ${customerID} ${name} ${email} ${age} ${city} ${subscription}
	fi


done < customer_profiles.csv
