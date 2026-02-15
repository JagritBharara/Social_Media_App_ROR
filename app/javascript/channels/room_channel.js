import consumer from "channels/consumer"

consumer.subscriptions.create("RoomChannel", {
  connected() {
    // Called when the subscription is ready for use on the server
    console.log("Connected to chat_room")
  },

  disconnected() {
    // Called when the subscription has been terminated by the server
    console.log("Disconnected from chat_room")
  },

  // received(data) {
  //   // Called when there's incoming data on the websocket for this channel
  // }
  received(data) {
    // Update UI dynamically when server broadcasts
    document.getElementById("messages").innerHTML += `<p>${data.message}</p>`
  },

  speak(message) {
    this.perform("speak", { message: message })
  }
});
