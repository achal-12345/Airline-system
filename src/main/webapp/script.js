// JavaScript to handle city selection and open a new window
      document.querySelectorAll('.dropdown-item').forEach(item => {
          item.addEventListener('click', function (event) {
              const selectedCity = this.getAttribute('data-city');

              // Update the dropdown toggle text
              const dropdownToggle = document.getElementById('cityDropdown');
              dropdownToggle.textContent = `City - ${selectedCity}`;
          });
      });