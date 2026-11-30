library alldata version '1.0.0'

using FHIR version '4.0.1'

context Unfiltered

define "All RelatedPersons":
  [RelatedPerson]

define "All Patients":
  [Patient]

define "All Conditions":
  [Condition]