import { LightningElement } from 'lwc';

export default class CategoryFilter extends LightningElement 
{
    /*
    Assuming the template has:
```html
<lightning-input label="Category 1" type="checkbox" ...></lightning-input>
<lightning-input label="Category 2" type="checkbox" ...></lightning-input>
```

### Step-by-step breakdown

```js
const filters = Array.from(this.template.querySelectorAll('lightning-input'))
    .filter((element) => element.checked)
    .map((element) => element.label);
console.log('filters ' + filters);
```

1. **`this.template.querySelectorAll('lightning-input')`**
   - Searches this component’s rendered template for all elements with tag `lightning-input`.
   - Returns a **NodeList** (not a plain Array) containing those input elements (here, the 2 checkbox inputs).

2. **`Array.from(...)`**
   - Converts that NodeList into a real JavaScript **Array**.
   - This is needed so we can use array methods like `.filter()` and `.map()`.
   - Result (conceptually): `[<lightning-input Category 1>, <lightning-input Category 2>]`

3. **`.filter((element) => element.checked)`**
   - Loops over each input element and keeps only the ones where `element.checked === true`.
   - `checked` is the checkbox state (true if the user ticked it).
   - Result examples:
     - both checked: `[<Category 1 input>, <Category 2 input>]`
     - only first checked: `[<Category 1 input>]`
     - none checked: `[]`

4. **`.map((element) => element.label)`**
   - Transforms each remaining (checked) input element into just its `label` string.
   - Result examples:
     - both checked: `["Category 1", "Category 2"]`
     - only first checked: `["Category 1"]`
     - none checked: `[]`
   - This final array is stored in `filters`.

5. **`console.log('filters ' + filters);`**
   - Prints the result to the browser console for debugging.
   - Because of string concatenation (`'filters ' + filters`), the array is converted to a string (comma-joined).
   - Example output: `filters Category 1,Category 2` (or `filters ` when empty).

**Net effect:** it reads the current checkbox UI state and produces a simple list of the labels of the selected categories.
    */
    handleCheckboxChange() {
        // 1. Get the labels of selected checkboxes
        const filters = Array.from(this.template.querySelectorAll('lightning-input'))
            .filter((element) => element.checked)
            .map((element) => element.label);
            console.log('filters ' + filters);//output: filters Category 1,Category 2 (or filters when empty).
        // 2. Read about event best practices at http://developer.salesforce.com/docs/component-library/documentation/lwc/lwc.events_best_practices
        const filterChangeEvent = new CustomEvent('filterchange', {
            detail: { filters }
        });
        // 3. Fire the custom event
        this.dispatchEvent(filterChangeEvent);
    }
}