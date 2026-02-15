
const commentsDiv = document.querySelector(".comments-list");

if (commentsDiv) {
  commentsDiv.insertAdjacentHTML("beforeend", "<%= j render @comment %>");
}
