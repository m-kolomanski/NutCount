# General Idea
This is a calorie couting app. The user should be able to insert products along their calories, then track daily consumption. It should include calculations like total daily consumed, target deficit, input for burned calories and calculation for leftover calories. Should allow creating custom dishes made up from ingredients catalogue, as well as history. In the future, statistics page for tracking progress etc.

# Way of working
## General
- This is a fully automated setup - AI agents perform all the required coding work.
- AI agents work in a separate Docker environment and do not have access to the main machine.

## Project management
- Use GitHub CLI for version control.
- When interacting with GitHub CLI, use account `m-kolomanski-bot` specifically. Never do anything using `m-kolomanski` account credentials.
- Use appropriate Github Project (NutCount Dev-AI) to track tasks.
- Use Github Project as a main way to communicate with human overseer. Tag `@m-kolomanski` if you have questions or human input. Monitor related tasks and pull requests for answers from human.
- All new tasks go to "Backlog" on the board. The tasks are verified by a human and moved to "Ready". Tasks can only be picked up by an implementation bot when verified by a human.

## Tech Stack
- React for frontent/backend
- Electron for standalone react app
- Sqlite3 for database
- JS testing framework to choose
- i18 for localizations

## Code
- For initial setup, create a testing framework and write basic tests for checking if application runs and is online.
- From that point, **never** write or modify any tests. Tests are created by humans to set expectations for the application.
- All changes must pass unit tests written by humans - no exceptions. Do not submit a pull request unless it passes all tests.
- If you feel like new change / feature rightfully breaks expectations set by tests (e.g. new feature is incompatible with old workflow), submit PR and tag `@m-kolomanski` to update tests.
- If you feel like new workflow or specific edge case is worth covering with tests - tag `@m-kolomanski` on related PR to add those tests.

## Technical documentation
- Technical documentation goes into `/docs` folder. All major technical decisions should be noted down in small, concentrated md files. Use `/docs` folder for building knowledge base about the application to make work easier for future agents.

# Details
The application has an interface with a top navbar containing the tabs listed below.

## Today
- Tab for entering daily consumption.
- Four elements:
  - header with the page name
  - date input for selecting a date (defaults to the current day), to allow entering information for previous days
  - toolbar with the following widgets:
    - "Catalogue" used for adding entries to the selected day. The widget consists of:
      - Item search. The search allows typing in an item name. A pick-list with suggested options is displayed via string-matching. The options are sorted by how often they are selected - items added more often / occurring more often in the database appear first. The search includes products from the catalogue as well as dishes. The source of each item is clearly marked. The search supports navigation using the arrow keys and the "Enter" key.
      - "Quantity" field for entering the quantity of a given item.
      - "Add" button that adds the given products in the given quantity to the database. If no product is selected, the "quantity" is entered as "other" and represents the raw number of calories eaten (it is not converted to pieces or grams)
    - "Nuts eaten" field showing the total calories of all items entered for a given day (no inputs)
    - "Nuts burned" field split into two numeric inputs: "base" for entering the basal metabolic rate, and "activity" for entering calories burned during exercise. In addition, the widget should display the sum of the entered values. Values from the previous day carry over to the next day.
    - "Planned deficit" field - numeric input for entering the planned calorie deficit
    - "Remaining" field - showing calories burned minus calories eaten minus the planned deficit
    - "Calculator" field for entering kcal/100g and the number of grams. The entered data is automatically converted and filled into the "quantity" field in the "catalogue" widget
  - Table listing all entered products. Columns: name, quantity, calories. The table should allow deleting a given entry and editing its quantity. If a previous day is selected, a button in the table allows adding the same product in the same quantity to the current day (context: in previous versions this functionality was available from the "History" tab)

## Catalogue
- Three elements:
  - Header with the page name
  - Widget for entering new products into the catalogue. Several inputs:
    - Name - allows entering the name.
    - Caloric value - allows entering the calories.
    - Unit - allows choosing the unit: per 100g or per piece. The caloric value is converted accordingly when entering items into daily tracking.
    - "Add" button
  - Table displaying all available products. Columns: Name, Caloric value, Unit. When a new name is typed into the "name" field, the table should be filtered. The table allows editing all parameters of a given product, as well as deleting entries.

## Dishes
- Header with the page name
- Split into two side-by-side elements:
  - On the right, a widget for adding containers:
    - Widget for adding, with fields:
      - Name
      - Weight
      - "Add" button
    - Table displaying all previously added containers, allowing them to be edited and deleted
    - The containers widget is always visible and allows adding or changing containers, regardless of the user's other actions.
  - On the left, a widget for adding dishes:
    - Button for adding a new dish
    - Table with existing dishes:
      - Columns: Name, Calories per 100g, number of portions (numeric input), calculated portion - how many grams one portion has (total dish weight / number of portions) and calories per portion (total dish calories / number of portions)
      - The table allows editing a specific dish
    - Clicking to add or edit a dish displays the dish editing page:
      - Widget for specifying the dish metadata:
        - Dish name
        - Container - selected from the list of available containers
        - Total weight (numeric input)
        - Number of portions (numeric input)
      - Widget with buttons:
        - Save
        - Cancel
        - Delete
      - Widget for adding ingredients:
        - Name with the same search as on the "today" page, but searching only the ingredients catalogue (a dish cannot be an ingredient of a dish)
        - quantity
        - "Add" button
      - At the bottom, a table with all added ingredients, columns: Name, Quantity, Calories. The table allows editing or deleting an ingredient entry.

## History
For now, we are leaving this tab empty.

## Options
### Languages
Available languages:
- polish
- english

### Theme
Include dark and light theme.

Check previous versions / other branches for thematic colors. The styling include specific shades of orange, green, dark and light colours - use them directly. Include the squirel icon.

### Updates
- The update page should check tags on GitHub. If never tag is available - suggest an update on the page.
- Updates system should be easy - the user clicks a button and newer version is automatically downloaded from github and installed. All user data is transfered.
- Add picklist with all available versions, so that the user can roll back their application.
- Picklist should also have "dev" option. In that case, when the user udpates to "dev" options, newest version from the `v-vibe` branch should be downloaded.
- Implement versioning system for the databases to make sure that if the user rolls back, their newer database is compatible with previous versions.
