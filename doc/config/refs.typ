#import "utils.typ": get_supplement

#let ref_config(lang) = body =>  {

  // Req. R14
  // Supplement names for different kinds of figures
  show ref.where(form: "normal"): set ref(supplement: it => 
    get_supplement(it, lang)
  )

  // Req. R14
  // For Lithuanian we have to impose a different ordering of
  // supplement and numbering. Example:
  // LT: <numbering> <supplement>
  // EN: <supplement> <numbering> (default)
  show ref: it => {
    if lang == "lt" {
      let el = it.element

      // Headings: "2 skyriuje" instead of the default "Skyriuje 2."
      if el != none and el.func() == heading and el.numbering != none {
        let supplement = it.supplement
        if type(supplement) == function { supplement = supplement(el) }
        if supplement == auto { supplement = el.supplement }
        let number = counter(heading).at(el.location()).map(str).join(".")
        return link(el.location(), [#number #supplement])
      }

      if el == none or el.func() != figure { return it }
      let capt = it.element.caption

      link(
        el.location(), 
        numbering(
          el.numbering, ..el.counter.at(el.location())
        ) + " " + el.supplement,
      )
    } else if lang == "en" {
      it
    }
  }

  body
}