# Restaurant Management

Take table orders, send them to the kitchen, bill with VAT and track sales.

![Preview](preview.webp)

## Features

- Floor view showing free, cooking and served tables
- Menu by category and a running bill with 5% service and 5% VAT
- Kitchen queue
- Sales total, average bill and most ordered dishes

## Run it

You need [Node.js](https://nodejs.org) 22.13 or newer. There are no packages to install.

```
git clone https://github.com/atikurNSU/restaurant-management.git
cd restaurant-management
npm start
```

Then open http://localhost:3005. The app starts with sample data. **Reset demo** at the bottom of the page brings it back.

If you open `index.html` without the server, the app still works but saves in the browser instead of the database.

## Database

The data is saved in a SQLite file, `data/app.db`, which is made the first time you start the app. It is not part of this repository.

- `dining_tables`, `draft_items`: the tables and orders still being taken
- `tickets`, `ticket_items`: orders sent to the kitchen
- `sales`, `sale_items`: paid bills

The page sends its data to `/api/state` after each change, and the server saves it to these tables in one transaction. `meta` holds a version number, so an old tab cannot overwrite newer data. The app has one shared set of data and no user accounts, and the server only answers on your own computer.

## Files

- `index.html`, `restaurant.js`: the page, its screens and logic
- `kit.js`, `kit.css`: helpers and base styles
- `server.js`: the web server and API
- `schema.sql`, `db.js`: the tables, and the code that reads and writes them
- `test/`: tests, run with `npm test`

## About

Owner: [atikurNSU](https://github.com/atikurNSU)

The restaurant and prices are made up. The menu itself is in `restaurant.js`, not in the database.

## License

[MIT](LICENSE)
