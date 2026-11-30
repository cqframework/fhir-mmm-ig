library motherchild version '1.0.0'

using FHIR version '4.0.1'

include FHIRHelpers version '4.0.1' called FHIRHelpers

context Patient

//Using resolve because they are in different contexts
define "Mother RelatedPersons":
  Patient.link L
    return L.other.resolve() as RelatedPerson

//No related context because we can just use resolve.  Related context would link back to mother anyways
define "Child Patients Raw":
  "Mother RelatedPersons" RP
    return RP.patient.resolve() as Patient

define "Child Patients":
  distinct ("Child Patients Raw" CP where CP is not null return CP)

define "Number of Children":
  Count("Child Patients")

define "Child Conditions":
  Flatten("Child Patients" CP return [CP -> Condition])

define function "Jaundice Conditions For"(P Patient):
  [P -> Condition] C
    where exists (
      C.code.coding X
        where X.system.value = 'http://snomed.info/sct'
          and X.code.value = '18165001'
    )

define "Children With Jaundice":
  "Child Patients" CP
    where exists "Jaundice Conditions For"(CP)

define "Number of Children With Jaundice":
  Count("Children With Jaundice")