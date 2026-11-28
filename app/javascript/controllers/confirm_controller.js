import { Controller } from "@hotwired/stimulus"

// Shows the shared confirmation dialog (see app/views/layouts/application.html.erb)
// before a destructive form action runs, e.g. deleting a task or logging out.
//
//   data-controller="confirm"
//   data-confirm-title-value="Delete this task?"
//   data-confirm-message-value="This can't be undone."
//   data-confirm-confirm-label-value="Delete"
export default class extends Controller {
  static values = {
    title: { type: String, default: "Are you sure?" },
    message: { type: String, default: "" },
    confirmLabel: { type: String, default: "Confirm" },
    cancelLabel: { type: String, default: "Cancel" }
  }

  ask(event) {
    event.preventDefault()
    event.stopPropagation()

    const dialog = document.getElementById("confirm-dialog")
    const form = event.currentTarget.closest("form")

    if (!dialog || !form) return

    dialog.querySelector("[data-confirm-title]").textContent = this.titleValue

    const message = dialog.querySelector("[data-confirm-message]")
    message.textContent = this.messageValue
    message.hidden = this.messageValue === ""

    const confirmButton = dialog.querySelector("[data-confirm-confirm]")
    const cancelButton = dialog.querySelector("[data-confirm-cancel]")
    confirmButton.textContent = this.confirmLabelValue
    cancelButton.textContent = this.cancelLabelValue

    const cleanup = () => {
      confirmButton.removeEventListener("click", onConfirm)
      cancelButton.removeEventListener("click", onCancel)
      dialog.removeEventListener("close", onDismiss)
    }

    const onConfirm = () => {
      cleanup()
      dialog.close()
      form.requestSubmit()
    }

    const onCancel = () => {
      cleanup()
      dialog.close()
    }

    // ESC key closes the dialog without submitting.
    const onDismiss = () => cleanup()

    confirmButton.addEventListener("click", onConfirm)
    cancelButton.addEventListener("click", onCancel)
    dialog.addEventListener("close", onDismiss)

    dialog.showModal()
  }
}
