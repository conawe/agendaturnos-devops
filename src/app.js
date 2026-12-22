const form = document.querySelector('#appointmentForm');
const message = document.querySelector('#formMessage');
const dateInput = document.querySelector('#date');
const serviceStatus = document.querySelector('#serviceStatus');
const serviceDot = document.querySelector('#serviceDot');

const today = new Date();
today.setDate(today.getDate() + 1);
dateInput.min = today.toISOString().split('T')[0];

fetch('verificacion.html', { cache: 'no-store' })
  .then((response) => {
    if (!response.ok) throw new Error('verification_failed');
    serviceStatus.textContent = 'Servicio operativo';
    serviceDot.className = 'status-dot online';
  })
  .catch(() => {
    serviceStatus.textContent = 'Revisión requerida';
    serviceDot.className = 'status-dot offline';
  });

form.addEventListener('submit', (event) => {
  event.preventDefault();
  if (!form.checkValidity()) {
    message.textContent = 'Completa los campos requeridos para realizar la simulación.';
    message.className = 'form-message error';
    form.reportValidity();
    return;
  }
  message.textContent = 'Solicitud simulada registrada localmente. No se enviaron ni almacenaron datos.';
  message.className = 'form-message success';
});
