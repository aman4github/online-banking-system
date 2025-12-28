const wrapper = document.querySelector(".wrapper-Explore");
const carousel = document.querySelector(".carousel-Explore");
const firstCardWidth = carousel.querySelector(".card-Explore").offsetWidth;
const arrowBtns = document.querySelectorAll(".wrapper-Explore i");
const carouselChildrens = [...carousel.children];

let isDragging = false, isAutoPlay = true, startX, startScrollLeft, timeoutId;

// Get the number of cards that can fit in the carousel at once
let cardPerView = Math.round(carousel.offsetWidth / firstCardWidth);

// Insert copies of the last few cards to beginning of carousel for infinite scrolling
carouselChildrens.slice(-cardPerView).reverse().forEach(card => {
    carousel.insertAdjacentHTML("afterbegin", card.outerHTML);
});

// Insert copies of the first few cards to end of carousel for infinite scrolling
carouselChildrens.slice(0, cardPerView).forEach(card => {
    carousel.insertAdjacentHTML("beforeend", card.outerHTML);
});

// Scroll the carousel at appropriate postition to hide first few duplicate cards on Firefox
carousel.classList.add("no-transition");
carousel.scrollLeft = carousel.offsetWidth;
carousel.classList.remove("no-transition");

// Add event listeners for the arrow buttons to scroll the carousel left and right
arrowBtns.forEach(btn => {
    btn.addEventListener("click", () => {
        carousel.scrollLeft += btn.id == "left-Explore" ? -firstCardWidth : firstCardWidth;
    });
});

const dragStart = (e) => {
    isDragging = true;
    carousel.classList.add("dragging");
    // Records the initial cursor and scroll position of the carousel
    startX = e.pageX;
    startScrollLeft = carousel.scrollLeft;
}

const dragging = (e) => {
    if(!isDragging) return; // if isDragging is false return from here
    // Updates the scroll position of the carousel based on the cursor movement
    carousel.scrollLeft = startScrollLeft - (e.pageX - startX);
}

const dragStop = () => {
    isDragging = false;
    carousel.classList.remove("dragging");
}

const infiniteScroll = () => {
    // If the carousel is at the beginning, scroll to the end
    if(carousel.scrollLeft === 0) {
        carousel.classList.add("no-transition");
        carousel.scrollLeft = carousel.scrollWidth - (2 * carousel.offsetWidth);
        carousel.classList.remove("no-transition");
    }
    // If the carousel is at the end, scroll to the beginning
    else if(Math.ceil(carousel.scrollLeft) === carousel.scrollWidth - carousel.offsetWidth) {
        carousel.classList.add("no-transition");
        carousel.scrollLeft = carousel.offsetWidth;
        carousel.classList.remove("no-transition");
    }

    // Clear existing timeout & start autoplay if mouse is not hovering over carousel
    clearTimeout(timeoutId);
    if(!wrapper.matches(":hover")) autoPlay();
}

const autoPlay = () => {
    if(window.innerWidth < 800 || !isAutoPlay) return; // Return if window is smaller than 800 or isAutoPlay is false
    // Autoplay the carousel after every 2500 ms
    timeoutId = setTimeout(() => carousel.scrollLeft += firstCardWidth, 2500);
}
autoPlay();

carousel.addEventListener("mousedown", dragStart);
carousel.addEventListener("mousemove", dragging);
document.addEventListener("mouseup", dragStop);
carousel.addEventListener("scroll", infiniteScroll);
wrapper.addEventListener("mouseenter", () => clearTimeout(timeoutId));
wrapper.addEventListener("mouseleave", autoPlay);

// // // // // // Card explore ends here // // // // // //

const wrappercalculator = document.querySelector(".wrapper-Explore-calculator");
const carouselcalculator = document.querySelector(".carousel-Explore-calculator");
const firstCardWidthcalculator = carouselcalculator.querySelector(".card-Explore-calculator").offsetWidth;
const arrowBtnscalculator = document.querySelectorAll(".wrapper-Explore-calculator i");
const carouselChildrenscalculator = [...carouselcalculator.children];

let isDraggingcalculator = false, isAutoPlaycalculator = true, startXcalculator, startScrollLeftcalculator, timeoutIdcalculator;

// Get the number of cards that can fit in the carousel at once
let cardPerViewcalculator = Math.round(carouselcalculator.offsetWidth / firstCardWidthcalculator);

// Insert copies of the last few cards to beginning of carousel for infinite scrolling
carouselChildrenscalculator.slice(-cardPerViewcalculator).reverse().forEach(card => {
    carouselcalculator.insertAdjacentHTML("afterbegin", card.outerHTML);
});

// Insert copies of the first few cards to end of carousel for infinite scrolling
carouselChildrenscalculator.slice(0, cardPerViewcalculator).forEach(card => {
    carouselcalculator.insertAdjacentHTML("beforeend", card.outerHTML);
});

// Scroll the carousel at appropriate postition to hide first few duplicate cards on Firefox
carouselcalculator.classList.add("no-transition");
carouselcalculator.scrollLeft = carouselcalculator.offsetWidth;
carouselcalculator.classList.remove("no-transition");

// Add event listeners for the arrow buttons to scroll the carousel left and right
arrowBtnscalculator.forEach(btn => {
    btn.addEventListener("click", () => {
        carouselcalculator.scrollLeft += btn.id == "left-Explore-calculator" ? -firstCardWidthcalculator : firstCardWidthcalculator;
    });
});

const dragStartcalculator = (e) => {
    isDraggingcalculator = true;
    carouselcalculator.classList.add("dragging");
    // Records the initial cursor and scroll position of the carousel
    startXcalculator = e.pageX;
    startScrollLeftcalculator = carouselcalculator.scrollLeft;
}

const draggingcalculator = (e) => {
    if(!isDraggingcalculator) return; // if isDragging is false return from here
    // Updates the scroll position of the carousel based on the cursor movement
    carouselcalculator.scrollLeft = startScrollLeftcalculator - (e.pageX - startXcalculator);
}

const dragStopcalculator = () => {
    isDraggingcalculator = false;
    carouselcalculatorcalculator.classList.remove("dragging");
}

const infiniteScrollcalculator = () => {
    // If the carousel is at the beginning, scroll to the end
    if(carouselcalculator.scrollLeft === 0) {
        carouselcalculator.classList.add("no-transition");
        carouselcalculator.scrollLeft = carouselcalculator.scrollWidth - (2 * carouselcalculator.offsetWidth);
        carouselcalculator.classList.remove("no-transition");
    }
    // If the carousel is at the end, scroll to the beginning
    else if(Math.ceil(carouselcalculator.scrollLeft) === carouselcalculator.scrollWidth - carouselcalculator.offsetWidth) {
        carouselcalculator.classList.add("no-transition");
        carouselcalculator.scrollLeft = carouselcalculator.offsetWidth;
        carouselcalculator.classList.remove("no-transition");
    }

    // Clear existing timeout & start autoplay if mouse is not hovering over carousel
    // clearTimeout(timeoutIdcalculator);
    // if(!wrappercalculator.matches(":hover")) autoPlay();
}

// const autoPlay = () => {
//     if(window.innerWidth < 800 || !isAutoPlaycalculator) return; // Return if window is smaller than 800 or isAutoPlay is false
    // Autoplay the carousel after every 2500 ms
//     timeoutIdcalculator = setTimeout(() => carouselcalculator.scrollLeft += firstCardWidthcalculator, 2500);
// }
// autoPlay();

carouselcalculator.addEventListener("mousedown", dragStartcalculator);
carouselcalculator.addEventListener("mousemove", draggingcalculator);
document.addEventListener("mouseup", dragStopcalculator);
carouselcalculator.addEventListener("scroll", infiniteScrollcalculator);
wrappercalculator.addEventListener("mouseenter", () => clearTimeout(timeoutIdcalculator));
// wrapper.addEventListener("mouseleave", autoPlay);

// // // // // // Card explore ends here // // // // // //

