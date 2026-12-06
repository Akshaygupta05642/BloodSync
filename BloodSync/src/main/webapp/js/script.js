/* js/main.js */

document.addEventListener("DOMContentLoaded", () => {

  // ==========================================
  // NAVBAR SCROLL EFFECT
  // ==========================================

  const navbar = document.querySelector(".navbar");

  if (navbar) {
    window.addEventListener("scroll", () => {
      if (window.scrollY > 50) {
        navbar.classList.add("scrolled");
      } else {
        navbar.classList.remove("scrolled");
      }
    });
  }


  // ==========================================
  // MOBILE MENU TOGGLE
  // ==========================================

  const mobileMenuBtn = document.querySelector(".mobile-menu-btn");
  const mobileMenu = document.querySelector(".mobile-menu");
  const mobileMenuLinks = document.querySelectorAll(".mobile-menu a");

  if (mobileMenuBtn && mobileMenu) {

    mobileMenuBtn.addEventListener("click", () => {

      mobileMenu.classList.toggle("active");

      const icon = mobileMenuBtn.querySelector("i");

      if (icon) {
        icon.classList.toggle("fa-bars");
        icon.classList.toggle("fa-times");
      }

    });


    // Close mobile menu after clicking a link

    mobileMenuLinks.forEach((link) => {

      link.addEventListener("click", () => {

        mobileMenu.classList.remove("active");

        const icon = mobileMenuBtn.querySelector("i");

        if (icon) {
          icon.classList.add("fa-bars");
          icon.classList.remove("fa-times");
        }

      });

    });

  }
  // ==========================================
  // IMPACT SECTION COUNTER ANIMATION
  // ==========================================

  const statsSection = document.querySelector(".stats-section");
  const statNumbers = document.querySelectorAll(".stat-number");

  const animateCounters = () => {

    const animationDuration = 2000;

    statNumbers.forEach((num) => {

      const target = Number(num.getAttribute("data-count"));

      if (isNaN(target)) {
        return;
      }

      const suffix = "+";

      let currentCount = 0;
      let startTime = null;

      const updateCount = (timestamp) => {

        if (!startTime) {
          startTime = timestamp;
        }

        const progress = timestamp - startTime;

        currentCount = Math.min(
          target,
          Math.ceil(
            (progress / animationDuration) * target
          )
        );

        num.textContent =
          currentCount.toLocaleString() + suffix;

        if (
          currentCount < target &&
          progress < animationDuration
        ) {

          requestAnimationFrame(updateCount);

        } else {

          num.textContent =
            target.toLocaleString() + suffix;

        }
      };

      requestAnimationFrame(updateCount);

    });

  };


  // Start counter when statistics section becomes visible

  if (statsSection && statNumbers.length > 0) {

    const statsObserver = new IntersectionObserver(
      (entries, observer) => {

        entries.forEach((entry) => {

          if (entry.isIntersecting) {

            animateCounters();

            observer.unobserve(entry.target);

          }

        });

      },
      {
        threshold: 0.5
      }
    );

    statsObserver.observe(statsSection);

  }

  // ==========================================
  // SCROLL REVEAL ANIMATION
  // ==========================================

  const revealElements = document.querySelectorAll("[data-sr]");


  if (revealElements.length > 0) {

    const revealObserver = new IntersectionObserver(
      (entries, observer) => {

        entries.forEach((entry) => {

          if (entry.isIntersecting) {

            entry.target.classList.add("sr-visible");

            observer.unobserve(entry.target);

          }

        });

      },
      {
        threshold: 0.15
      }
    );


    revealElements.forEach((element) => {

      revealObserver.observe(element);

    });

  }

});