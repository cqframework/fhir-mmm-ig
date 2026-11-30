library motherchild2 version '1.0.0'

using FHIR version '4.0.1'

include FHIRHelpers version '4.0.1' called FHIRHelpers
include alldata version '1.0.0' called Data

context Patient

define "Mother RelatedPerson Ids":
  distinct (
    Patient.link L
      where L.other.reference is not null
        return Last(Split(L.other.reference.value, '/'))
  )

define "Mother RelatedPersons":
  Data."All RelatedPersons" RP
    where RP.id.value in "Mother RelatedPerson Ids"

define "Child Patient Ids":
  distinct (
    "Mother RelatedPersons" RP
      where RP.patient.reference is not null
        return Last(Split(RP.patient.reference.value, '/'))
  )

define "Child Patients":
  Data."All Patients" CP
    where CP.id.value in "Child Patient Ids"

define "Child Conditions":
  Data."All Conditions" C
    where C.subject.reference.value in (
      "Child Patients" CP
        return 'Patient/' + CP.id.value
    )

define "Number of Children":
  Count("Child Patient Ids")

define "Jaundice Subject Ids":
  distinct (
    Data."All Conditions" C
      where exists (
          C.code.coding X
            where X.system.value = 'http://snomed.info/sct'
              and X.code.value = '18165001'
        )
        and C.subject.reference is not null
        return Last(Split(C.subject.reference.value, '/'))
  )

define "Children With Jaundice Ids":
  "Child Patient Ids" CId
    where CId in "Jaundice Subject Ids"

/*define "Number of Children With Jaundice":
  Count("Children With Jaundice Ids")*/

define function "Jaundice Conditions For"(P Patient):
  [P -> Condition] C
    where exists (C.code.coding X where X.code.value = '18165001')

define "Children With Jaundice":
  "Child Patients" CP
    where exists "Jaundice Conditions For"(CP)

define "Number of Children With Jaundice":
  Count("Children With Jaundice")

