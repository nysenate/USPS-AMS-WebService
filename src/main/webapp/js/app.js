'use strict';

const apiBase = window.contextPath + '/api/';

// Keyed by the response-code short description the API returns.
const statusClasses = {
    'No Match': 'empty-indication',
    'Multiple Matches': 'warning-indication',
    'Default Match': 'warning-indication',
    'Exact Match': 'success-indication'
};

// In table column order.
const recordColumns = [
    'recordId', 'recordType',
    'primaryLow', 'primaryHigh', 'primaryParity',
    'preDir', 'streetName', 'streetSuffix', 'postDir',
    'unit', 'secondaryLow', 'secondaryHigh', 'secondaryParity',
    'zip5', 'zip4Low', 'zip4High'
];

const responseContainer = document.getElementById('api-response-container');
const cityStatePanel = document.getElementById('citystate-response');
const addressPanel = document.getElementById('address-response');

const renderers = {
    validate: renderAddressResponse,
    inquiry: renderAddressResponse,
    citystate: renderCityStateResponse
};

function setTitle(panel, text, statusClass) {
    const title = panel.querySelector('.section-title');
    title.textContent = text;
    title.className = 'section-title ' + statusClass;
}

function setFields(panel, values) {
    for (const el of panel.querySelectorAll('[data-field]')) {
        el.textContent = values[el.dataset.field] ?? '';
    }
}

function setSuccessSections(panel, success) {
    for (const el of panel.querySelectorAll('[data-if-success]')) {
        el.hidden = !success;
    }
}

function renderCityStateResponse(data) {
    setTitle(cityStatePanel, data.success ? 'Success' : 'Failure',
        data.success ? 'success-indication' : 'error-indication');
    setFields(cityStatePanel, {
        ...data,
        message: data.success ? 'The zip code was matched to a city and state.'
                              : 'The zip code was not matched to a city and state.',
        cityStateLine: data.success ? `${data.cityName}, ${data.stateAbbr}` : ''
    });
    setSuccessSections(cityStatePanel, data.success);
    return cityStatePanel;
}

function renderAddressResponse(data) {
    setTitle(addressPanel, data.status.shortDesc, statusClasses[data.status.shortDesc] ?? 'error-indication');

    const address = data.address ?? {};
    const detail = data.detail ?? {};
    setFields(addressPanel, {
        statusDesc: data.status.longDesc,
        addr1: address.addr1,
        cityStateZip: data.success
            ? `${address.city}, ${address.state} ${address.zip5}` + (address.zip4 ? `-${address.zip4}` : '')
            : '',
        cityAbbr: detail.standardCityAbbr || address.city,
        fipsCounty: detail.fipsCounty,
        poLocation: [detail.postOfficeCity, detail.postOfficeState].filter(Boolean).join(' '),
        carrierRoute: detail.carrierRoute,
        deliveryBarCode: detail.deliveryBarCode
    });
    setSuccessSections(addressPanel, data.success);

    const footnotes = data.footnotes ?? [];
    document.getElementById('footnotes').replaceChildren(...footnotes.map(footnote => {
        const item = document.createElement('div');
        const title = document.createElement('p');
        title.className = 'footnote-title';
        title.textContent = footnote.shortDesc;
        const desc = document.createElement('p');
        desc.textContent = footnote.longDesc;
        item.append(title, desc);
        return item;
    }));
    document.getElementById('footnotes-container').hidden = footnotes.length === 0;

    const records = data.records ?? [];
    document.getElementById('address-records').replaceChildren(...records.map(record => {
        const row = document.createElement('tr');
        for (const column of recordColumns) {
            row.insertCell().textContent = record[column] ?? '';
        }
        return row;
    }));
    document.getElementById('address-records-container').hidden = records.length === 0;

    return addressPanel;
}

function showPanel(panel) {
    cityStatePanel.hidden = panel !== cityStatePanel;
    addressPanel.hidden = panel !== addressPanel;
    responseContainer.hidden = false;
    window.scrollTo(0, 0);
    responseContainer.classList.add('bounce-in-anim');
}

async function submitForm(event) {
    event.preventDefault();
    const form = event.target;
    const method = form.dataset.method;
    const params = new URLSearchParams(new FormData(form));

    let data;
    try {
        const response = await fetch(`${apiBase}${method}?${params}`);
        if (!response.ok) {
            throw new Error(`HTTP ${response.status}`);
        }
        data = await response.json();
    }
    catch (error) {
        console.error(error);
        alert('Unable to get response. The server may be temporarily offline.');
        return;
    }
    showPanel(renderers[method](data));
}

function showForm(method) {
    for (const form of document.querySelectorAll('form[data-method]')) {
        form.hidden = form.dataset.method !== method;
    }
}

for (const form of document.querySelectorAll('form[data-method]')) {
    form.addEventListener('submit', submitForm);
}

for (const radio of document.querySelectorAll('input[name=method]')) {
    radio.addEventListener('change', () => showForm(radio.value));
}

// The browser can restore a different checked radio on back/forward navigation.
showForm(document.querySelector('input[name=method]:checked').value);

// Removing the class once it finishes lets the next response replay it.
responseContainer.addEventListener('animationend', () => {
    responseContainer.classList.remove('bounce-in-anim');
});
