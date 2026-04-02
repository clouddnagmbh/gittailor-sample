sap.ui.define(["sap/ui/core/mvc/Controller"], function (Controller) {
  "use strict";
  return Controller.extend("sample.bookshop.controller.Main", {
    onInit: function () {
      this.getView().setBusy(false);
    }
  });
});
