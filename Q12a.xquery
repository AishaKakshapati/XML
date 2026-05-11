a

for $b in doc("Q12.xml")//book
order by $b/price
return $b/title

b

count(
  for $b in doc("bib.xml")/bib/book
  where some $a in $b/author satisfies $a = "Abiteboul"
  return $b
)

c

for $b in distinct-values(doc("bib.xml")//author)
let $count :=count(doc("bib.xml")//book[author=$b])
return <author name="{$b}" books="{$count}"/>