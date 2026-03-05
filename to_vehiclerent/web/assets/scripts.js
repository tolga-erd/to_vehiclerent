let currentVehiclePrice = 0;
let currentVehicleName = '';
let currentVehicleModel = '';

// FiveM NUI mesajlarını dinle
window.addEventListener('message', function(event) {
    const data = event.data;
    
    if (data.type === 'showUI') {
        showUI();
    } else if (data.type === 'hideUI') {
        hideUI();
    } else if (data.type === 'vehiclesData') {
        returnLoad(data.data);
        console.log(data.ownVeh)
    }
});

// UI'yi göster
function showUI() {
    const app = document.getElementById('app');
    app.style.display = 'block';
    app.classList.add('show');
    
    // Cursor'u aktif et
    document.body.style.pointerEvents = 'auto';
}

// UI'yi gizle
function hideUI() {
    const app = document.getElementById('app');
    app.classList.add('hide');
    
    setTimeout(() => {
        app.style.display = 'none';
        app.classList.remove('show', 'hide');
    }, 300);
    
    // FiveM'e kapanma mesajı gönder
    fetch(`https://${GetParentResourceName()}/closeUI`, {
        method: 'POST',
        headers: {
            'Content-Type': 'application/json'
        },
        body: JSON.stringify({})
    });
}

// UI'yi kapat
function closeUI() {
    hideUI();
}

function openRentalModal(vehicleName, price, model) {
    currentVehicleName = vehicleName;
    currentVehicleModel = model;
    currentVehiclePrice = price;
    
    document.getElementById('modalTitle').textContent = vehicleName;
    document.getElementById('rentalModal').style.display = 'block';
    
    updateTotal();
}

function closeRentalModal() {
    document.getElementById('rentalModal').style.display = 'none';
}

function updateTotal() {
    const total = (currentVehiclePrice);
    
    document.getElementById('totalPrice').textContent = `$${total}`;
}

function confirmRental() {
    const total = (currentVehiclePrice);
    
    fetch(`https://${GetParentResourceName()}/closeUI`, {
        method: 'POST',
        headers: {
            'Content-Type': 'application/json'
        },
        body: JSON.stringify({
            vehicleName: currentVehicleModel
        })
    });
    
    closeRentalModal();
    hideUI();
}

document.addEventListener('keydown', function(event) {
    if (event.key === 'Escape') {
        if (document.getElementById('rentalModal').style.display === 'block') {
            closeRentalModal();
        } else {
            closeUI();
        }
    }
});

window.onclick = function(event) {
    const modal = document.getElementById('rentalModal');
    if (event.target === modal) {
        closeRentalModal();
    }
}

function vehicleLoad(data) {
    const grid = document.getElementById("vehiclesGrid");
    if (!grid) return;

    const vehicles = Object.values(data);

    Object.entries(data).forEach(([key, vehicle]) => {
        const card = document.createElement("div");
        card.classList.add("vehicle-card");
        card.onclick = () => openRentalModal(vehicle.label, vehicle.price, key);

        card.innerHTML = `
            <div class="vehicle-image" style="background-image: url(nui://${GetParentResourceName()}/web/img/${vehicle.image})">
                <div class="vehicle-info">
                    <div class="vehicle-name">${vehicle.label}</div>
                    <div class="vehicle-price">$${vehicle.price}/saat</div>
                </div>
            </div>
        `;

        grid.appendChild(card);
    });
}

function returnLoad(data) {
    const grid = document.querySelector('.return-menu ul');
    if (!grid) return;

    const vehicles = Object.values(data);

    Object.entries(data).forEach(([key, vehicle]) => {
        const card = document.createElement("div");
        card.classList.add("vehicle-card");
        card.onclick = () => openRentalModal(vehicle.label, vehicle.price, key);

        card.innerHTML = `
            <div class="vehicle-image" style="background-image: url(nui://${GetParentResourceName()}/web/img/${vehicle.image})">
                <div class="vehicle-info">
                    <div class="vehicle-name">${vehicle.label}</div>
                    <div class="vehicle-price">$${vehicle.price}/saat</div>
                </div>
            </div>
        `;

        grid.appendChild(card);
    });
}


document.querySelector('.return-open').addEventListener('click', () => {
  const menu = document.querySelector('.return-menu');
  menu.classList.toggle('active');
});

