// 1. Тестовые данные из БД (ДЗ 2)
const employees = [
  { id: 1, full_name: "Иванов Алексей Петрович", position: "Старший продавец" },
  { id: 2, full_name: "Смирнова Елена Сергеевна", position: "Продавец-консультант" },
  { id: 3, full_name: "Кузнецов Дмитрий Андреевич", position: "Продавец-консультант" }
];

const clients = [
  { id: 1, full_name: "Абрамов Сергей", card_number: "CARD-0001" },
  { id: 2, full_name: "Белова Ирина", card_number: "CARD-0002" },
  { id: 3, full_name: "Власов Павел", card_number: "CARD-0003" },
  { id: 4, full_name: "Громова Алина", card_number: "CARD-0004" },
  { id: 5, full_name: "Данилов Олег", card_number: "CARD-0005" }
];

const games = [
  { id: 1, title: "Каркассон", price: 2490, stock_qty: 15 },
  { id: 2, title: "Колонизаторы (Catan)", price: 3990, stock_qty: 10 },
  { id: 3, title: "Билет на поезд: Европа", price: 4490, stock_qty: 8 },
  { id: 4, title: "Манчкин", price: 1490, stock_qty: 25 },
  { id: 5, title: "Имаджинариум", price: 2290, stock_qty: 18 },
  { id: 6, title: "Бэнг!", price: 1290, stock_qty: 20 },
  { id: 7, title: "Цитадели", price: 1790, stock_qty: 14 },
  { id: 8, title: "Эволюция", price: 2190, stock_qty: 9 },
  { id: 9, title: "Шакал: Архипелаг", price: 2990, stock_qty: 7 },
  { id: 10, title: "Дженга Классическая", price: 1590, stock_qty: 22 },
  { id: 11, title: "Уно (UNO)", price: 690, stock_qty: 40 },
  { id: 12, title: "Монополия Классическая", price: 3290, stock_qty: 12 },
  { id: 13, title: "Бункер", price: 2790, stock_qty: 11 },
  { id: 14, title: "Мафия: Вся семья в сборе", price: 1390, stock_qty: 16 },
  { id: 15, title: "Кодовые имена (Codenames)", price: 1990, stock_qty: 19 },
  { id: 16, title: "Азул (Azul)", price: 4290, stock_qty: 6 },
  { id: 17, title: "7 Чудес", price: 4590, stock_qty: 5 },
  { id: 18, title: "Ужас Аркхэма", price: 5990, stock_qty: 2 },
  { id: 19, title: "Дюна: Империя", price: 6490, stock_qty: 0 },
  { id: 20, title: "Неизвестный прототип (новинка)", price: 1000, stock_qty: 3 }
];

// Существующие заказы и позиции (в ДЗ 2 было 20 заказов и 20 позиций)
const orders = Array.from({ length: 20 }, (_, i) => ({
  id: i + 1,
  client_id: (i % 5) + 1,
  employee_id: 1,
  created_at: "2026-11-15 12:00:00",
  status: "Выдан"
}));

const orderItems = Array.from({ length: 20 }, (_, i) => ({
  id: i + 1,
  order_id: i + 1,
  game_id: (i % 19) + 1,
  quantity: 1,
  unit_price: 2490
}));

// Храним ID выбранных игр в Set, чтобы не было дублей
const selectedGameIds = new Set();

// Элементы страницы
const gamesTbody = document.getElementById("games-tbody");
const searchInput = document.getElementById("search-input");
const searchClear = document.getElementById("search-clear");
const emptySearch = document.getElementById("empty-search");
const resetSearchBtn = document.getElementById("reset-search-btn");
const catalogWrap = document.getElementById("catalog-wrap");

const clientSelect = document.getElementById("client");
const employeeSelect = document.getElementById("employee");
const qtyInput = document.getElementById("qty");
const selectedListEl = document.getElementById("selected-list");
const orderForm = document.getElementById("order-create-form");
const formError = document.getElementById("form-error");
const orderResult = document.getElementById("order-result");

// Заполняем выпадающие списки клиентов и продавцов
function initSelects() {
  clients.forEach((c) => {
    const opt = document.createElement("option");
    opt.value = c.id;
    opt.textContent = `${c.card_number} — ${c.full_name}`;
    clientSelect.appendChild(opt);
  });

  employees.forEach((e, idx) => {
    const opt = document.createElement("option");
    opt.value = e.id;
    opt.textContent = e.full_name;
    if (idx === 1) opt.selected = true;
    employeeSelect.appendChild(opt);
  });
}

// Форматирование цены
function formatPrice(num) {
  return num.toLocaleString("ru-RU") + " ₽";
}

// Определение статуса по остатку
function getStatusBadge(qty) {
  if (qty <= 0) {
    return '<span class="badge badge-out">Нет в наличии</span>';
  }
  if (qty <= 3) {
    return '<span class="badge badge-low">Мало</span>';
  }
  return '<span class="badge badge-ok">В наличии</span>';
}

// Обновление блока «Выбранные игры» в форме
function updateSelectedView() {
  if (selectedGameIds.size === 0) {
    selectedListEl.textContent = "Пока не выбраны";
    return;
  }
  const names = [];
  selectedGameIds.forEach((id) => {
    const game = games.find((g) => g.id === id);
    if (game) {
      names.push(`№ ${game.id} ${game.title}`);
    }
  });
  selectedListEl.textContent = names.join(", ");
}

// Отрисовка каталога с учётом строки поиска
function renderCatalog() {
  const query = searchInput.value.trim().toLowerCase();
  const filtered = games.filter((g) => g.title.toLowerCase().includes(query));

  gamesTbody.innerHTML = "";

  if (filtered.length === 0) {
    catalogWrap.hidden = true;
    emptySearch.hidden = false;
    return;
  }

  catalogWrap.hidden = false;
  emptySearch.hidden = true;

  filtered.forEach((game) => {
    const isOut = game.stock_qty <= 0;
    if (isOut && selectedGameIds.has(game.id)) {
      selectedGameIds.delete(game.id);
    }

    const tr = document.createElement("tr");
    if (isOut) tr.classList.add("row-disabled");

    const checkedAttr = selectedGameIds.has(game.id) ? "checked" : "";
    const disabledAttr = isOut ? "disabled" : "";

    tr.innerHTML = `
      <td data-label="Выбор"><input type="checkbox" data-id="${game.id}" ${checkedAttr} ${disabledAttr}></td>
      <td data-label="ID">№ ${game.id}</td>
      <td data-label="Название игры">${game.title}</td>
      <td data-label="Цена">${formatPrice(game.price)}</td>
      <td data-label="Остаток">${game.stock_qty} шт.</td>
      <td data-label="Статус">${getStatusBadge(game.stock_qty)}</td>
    `;

    const checkbox = tr.querySelector("input[type='checkbox']");
    checkbox.addEventListener("change", () => {
      if (checkbox.checked) {
        selectedGameIds.add(game.id);
      } else {
        selectedGameIds.delete(game.id);
      }
      updateSelectedView();
    });

    gamesTbody.appendChild(tr);
  });

  updateSelectedView();
}

// События поиска и сброса
searchInput.addEventListener("input", renderCatalog);

function resetSearch() {
  searchInput.value = "";
  renderCatalog();
}

searchClear.addEventListener("click", resetSearch);
resetSearchBtn.addEventListener("click", resetSearch);

// Обработка отправки формы (Операция из ДЗ 5)
orderForm.addEventListener("submit", (event) => {
  event.preventDefault();
  formError.hidden = true;
  orderResult.hidden = true;

  const clientId = Number(clientSelect.value);
  const employeeId = Number(employeeSelect.value);
  const qty = Number(qtyInput.value);

  // Проверки правил до изменения данных
  if (!clientId) {
    formError.textContent = "Ошибка: выберите покупателя по карте посетителя.";
    formError.hidden = false;
    return;
  }

  if (selectedGameIds.size === 0) {
    formError.textContent = "Ошибка: выберите хотя бы одну настольную игру в каталоге слева.";
    formError.hidden = false;
    return;
  }

  if (!Number.isInteger(qty) || qty <= 0) {
    formError.textContent = "Ошибка: укажите корректное количество коробок (минимум 1 шт.).";
    formError.hidden = false;
    return;
  }

  // Проверяем остатки по каждой выбранной игре до каких-либо изменений
  for (const gameId of selectedGameIds) {
    const game = games.find((g) => g.id === gameId);
    if (!game) {
      formError.textContent = `Ошибка: игра № ${gameId} не найдена в каталоге.`;
      formError.hidden = false;
      return;
    }
    if (game.stock_qty < qty) {
      formError.textContent = `Недостаточно товара на складе: для игры «${game.title}» (№ ${game.id}) доступно только ${game.stock_qty} шт., а запрошено ${qty} шт. Уменьшите количество или снимите галочку.`;
      formError.hidden = false;
      return;
    }
  }

  // Все проверки пройдены — выполняем связанные изменения (как в ДЗ 5)
  const newOrderId = orders.length + 1;
  const client = clients.find((c) => c.id === clientId);
  const employee = employees.find((e) => e.id === employeeId);

  orders.push({
    id: newOrderId,
    client_id: clientId,
    employee_id: employeeId,
    created_at: new Date().toISOString().slice(0, 19).replace("T", " "),
    status: "Оформлен"
  });

  const addedItemsHtml = [];
  let totalSum = 0;

  selectedGameIds.forEach((gameId) => {
    const game = games.find((g) => g.id === gameId);
    const newItemId = orderItems.length + 1;

    orderItems.push({
      id: newItemId,
      order_id: newOrderId,
      game_id: game.id,
      quantity: qty,
      unit_price: game.price
    });

    game.stock_qty -= qty;
    const itemSum = game.price * qty;
    totalSum += itemSum;

    addedItemsHtml.push(
      `<li>№ ${game.id} ${game.title} — ${qty} шт. (остаток: ${game.stock_qty} шт.)</li>`
    );
  });

  // Очищаем выбор, перерисовываем каталог и показываем результат
  selectedGameIds.clear();
  renderCatalog();

  orderResult.innerHTML = `
    <strong>Заказ № ${newOrderId} оформлен!</strong><br>
    Покупатель: ${client.full_name} (${client.card_number})<br>
    Продавец: ${employee.full_name}<br>
    Итого: <strong>${formatPrice(totalSum)}</strong>
    <ul>${addedItemsHtml.join("")}</ul>
  `;
  orderResult.hidden = false;
});

// Запуск при загрузке страницы
initSelects();
renderCatalog();
