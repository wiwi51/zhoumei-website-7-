// Demo 用序號資料
const validCodes = {
  "MEI001": 128,
  "MEI002": 129,
  "MEI003": 130
};

function checkCode() {
  const input = document.getElementById("codeInput").value.trim();
  const error = document.getElementById("errorMsg");

  if (validCodes[input]) {
    document.getElementById("inputArea").classList.add("hidden");
    document.getElementById("certificateArea").classList.remove("hidden");
    document.getElementById("serialNo").innerText = validCodes[input];
  } else {
    error.innerText = "序號無效，請確認後再輸入";
  }
}

function downloadCert() {
  const target = document.getElementById("certContent");

  html2canvas(target, { scale: 2 }).then(canvas => {
    const link = document.createElement("a");
    link.download = "電子獎狀.png";
    link.href = canvas.toDataURL("image/png");
    link.click();
  });
}
