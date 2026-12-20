Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797773626;
	b=eDEPxTKMlcWgX74g2V49NCq1O7tcjaZLgzEPkiYnmOsru6y0UeyHFOQCiLOCHp8xs0q/
	 7MD6acS25OXJvjCcdrMyt1xCj9B50mLN8aqCUdxUNA5DGHkZkbgdFI8gYP9i67xrSso6Z
	 yFuFB4aAO0J0ZqoF+MQluwUB4kRkrDk/PYmRtB6aQoqd4Yha5sNzCW+yxou7kiq3WfK0t
	 0RLzLpEaVJZcaTVVDsDAcKgJFWSNuzMscZvlDE6cLbEIumoEspY+bkn9wh7irsb7RdKGG
	 FmEH0NmOk+dXKrlqgkqJlOsRA5zsVQ85whX7Yr/vVy/MHWBB98XBLeDTH2PER1OwyGg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797773626;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=gb+qeY5eK9tGV18kH+B574WsxrOU1qHuPDRoOWBXyQQ=;
	b=dU+A9kdhdxEf6HUNhuKyDBDPXnRgoJcZT4UgIgwbt6DM0ghpmbKxwOPXE9njz2p0a4a9
	 sqQRSmWXI7w/tCKlqLKlgffIeTJPQpSt9VUfEniJfrrAiFygh/uY/SXVzmv7k85axyF/O
	 X9Vwy6EmJoj/sqhxoOX6gsGNtOmGP3fdyrNhoHSWwc+4DAJzzlhdBwbp0TYAK7AamP3U8
	 iQvh0/xLPbTvwsFX5uAikGPkfIJArMX0O77bLmLLZY2EKvX9lRikjEy6eG6xtIkBd/neK
	 E9mxE6jnaumu7QwS/clJoMWj3Ymb2HfOH0eC6+3+scUy+S7q/V6nfAdVJ24X5xQDdMg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=epCcOuA3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D200606A31A;
	Sun, 20 Dec 2026 13:33:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=epCcOuA3
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797773626;
	b=u6h7gQTOeoan9Y/wp5bW2uyUUC6beT4XzlsDMOdrkavUqPJAigq0BxSIjprsZoVtJGxe
	 3LW8YQQ97R3WA4/vQASb8+mYkYOFH+FDGKIw5VbaWsGUTwhuuHyCdKa+FNLbCJQP+sG17
	 uNlbaLM1XjLPaYdAn3e4O+nGaoiiKYP/e0xT/kgoWEcihtuzm6Zu1ckzRI4YT86mKMTEK
	 c6VyoKDXlVWKsj1QDGpJtVb4xXAqcoHzTnakdgWSH7dg/VLFXLM8Tus5SUuViTNRDdxS0
	 Bc2gl+Oq9NYloyBg0Whemfa94QTzr88cc+snMYtX9Nstm48rSkdf6qpOFC+TnvDyxRQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797773626;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=gb+qeY5eK9tGV18kH+B574WsxrOU1qHuPDRoOWBXyQQ=;
	b=Sb8OGSXtHrQHwaR+Qo1uqV0gBbauFe6CaK9f4Unp4Vd+RqEPm6KaRZx+OoN/SoHempKq
	 kQ1ImWoittvylRyxkQDbFt/4O3Eo2fKc5pr5N+byJSLjoZttOgH87uDD3OQ5qRqE3odfv
	 XPB4aLjOXqz5HMuTpGYdAjrnwX9oVh7WJORuQbJp+V/7HkKmi7UPMN6wP8k5AKtRokXtx
	 43RY+dLjFREdekDDG5ozpk8TpGWXKxUMGtZsBYXBhev8BrCbIPbyKjl1pft/oC9XOfF4X
	 OxPP6WowSqueBBhDAYykUfCeMmyFXZQ0EcD79Zv9Ryr7tmRUovxuN+6K6NmQzFPp4bg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C426D1F000D9;
	Sun, 20 Dec 2026 13:33:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797773626;
	bh=gb+qeY5eK9tGV18kH+B574WsxrOU1qHuPDRoOWBXyQQ=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=epCcOuA3B7WNobCddDMRrwvt5AyPqngF1+RoHMSpHwvn2lGgzXCGVvq7lOD4GZ33f
	 DLXDeOSj7ZCOooVuJvL6elVRGsB02/ff3gIE3N2JaCI9GnilEYuWWAhcI2f4uAX6eX
	 Fhls06IGtdZnQ+U2YSMjCTvAfdvsjn5RsW8TvjekICflcH/y8rV8vFJi+A9b6N1diC
	 eS/cOBY80KZy8yuISQWnUpzieLUM4JcJc7FPUxyDBUt2ipudlz5SFC9UxD9G4KSPzG
	 w5noSzrFTO12UlHJ/gtd4APIlsxa2rvdpB9jLCPlUXGJ1a4mJyFGCtWHqYzRv0nQOu
	 +aabftLPmju2A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 254F055CCB;
	Sun, 20 Dec 2026 13:33:45 +0000 (UTC)
From: Tristan Dobrowney via B4 Relay <devnull+tristan.dobrowney.ptxag.com@kernel.org>
Date: Sun, 20 Dec 2026 08:33:43 -0500
Subject: [PATCH RFC] spi: tegra114: use runtime PM autosuspend
X-Mailing-List: linux-spi@vger.kernel.org
List-Id: <linux-spi.vger.kernel.org>
List-Post: <mailto:linux-spi@vger.kernel.org>
List-Help: <mailto:linux-spi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-spi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-spi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-spi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261220-spi-tegra114-autosuspend-v1-1-b8e09620d3e3@ptxag.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDI0NL3eKCTN2S1PSiRENDE93E0pL84tLigtS8FF3jJEtzM2OLpKREY1M
 loPaCotS0zAqw0dFKQW7OSrG1tQCchDhVbwAAAA==
X-Change-ID: 20261219-spi-tegra114-autosuspend-3b97638bba35
To: Laxman Dewangan <ldewangan@nvidia.com>, Mark Brown <broonie@kernel.org>, 
 Thierry Reding <thierry.reding@kernel.org>, 
 Jonathan Hunter <jonathanh@nvidia.com>
Cc: linux-spi@vger.kernel.org, linux-tegra@vger.kernel.org, 
 Tristan Dobrowney <tristan.dobrowney@ptxag.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797773624; l=5245;
 i=tristan.dobrowney@ptxag.com; s=20261220; h=from:subject:message-id;
 bh=0TD2qzhMTHFe4aiKoRd00RI1elVF+ihDsqSTIN6tH4Y=;
 b=0+I4VezgWkSeBM5ldPhHWfRbS4kdFycl+gLiB8mADzJiNb3B5SoLXBGfbuw9YUi1HbewgAhGC
 5dmdN+ngfPWCsdyXhR4hRNCURjyVqHMftPESQlSyqudz0sxuonJbPQN
X-Developer-Key: i=tristan.dobrowney@ptxag.com; a=ed25519;
 pk=wW/rNMOJdBlgSYI9ZG85nAjI9JW6GekQ/3mdVKI7snQ=
X-Endpoint-Received: by B4 Relay for tristan.dobrowney@ptxag.com/20261220
 with auth_id=1936
X-Original-From: Tristan Dobrowney <tristan.dobrowney@ptxag.com>
Reply-To: tristan.dobrowney@ptxag.com
Content-Transfer-Encoding: 7bit

From: Tristan Dobrowney <tristan.dobrowney@ptxag.com>

spi-tegra114 never enables autosuspend, so the pm_runtime_put_autosuspend()
the SPI core does after each message suspends the controller straight
away, and the next message has to resume it first.

On Tegra234 with an MCP2515 CAN controller on SPI, the extra latency
overflows the MCP2515's two receive buffers under sustained 250 kbit/s
traffic. With power/control left at auto, 16.9% of 581,328 test frames
were lost. With this change, 4 of 569,040 were lost (one overflow) and
the controller did not suspend during the run. Setting
autosuspend_delay_ms to 0 brought the pre-patch loss back (16.5%).

Enable autosuspend with a 500 ms delay, as spi-tegra210-quad does, and
use pm_runtime_put_autosuspend() for the driver's own get/put pairs.

Signed-off-by: Tristan Dobrowney <tristan.dobrowney@ptxag.com>
---
I'm sending this as an RFC because there are two things I'd like to
check with you before it goes further.

1. Is suspending the controller after every message intentional? I
   couldn't find a reason for it in the driver's history. If some Tegra
   generation needs it (for clock gating or reset, say), the change
   could be limited to the SoCs that don't.

2. The delay. 500 ms copies spi-tegra210-quad. The same change, with
   300 ms, was suggested on the NVIDIA developer forum in 2023 for an
   Orin NX user who was seeing delays between SPI transfers
   (https://forums.developer.nvidia.com/t/orin-nx-spi-delay-between-transfers/265234/21).
   Is there a value you'd prefer?

Testing was done on a Tegra234 (Jetson Orin) board running NVIDIA's L4T
5.15 kernel, with this change backported. Only the MCP2515's controller
was moved to the test module, the board's other spi-tegra114 controllers
stayed on the stock driver. Three runs on the same boot with the same
traffic (250 kbit/s floods and bursts, plus another node's periodic
frames), power/control left at auto, and a second CAN controller on the
same bus as the reference. The results were:

                       frames sent   lost              MCP2515 overflows
  unpatched                581,328   98,204 (16.9%)               74,693
  patched, 500 ms          569,040        4 (1 event)                  1
  patched, delay 0         473,823   78,259 (16.5%)               57,926

During floods the unpatched controller still went through suspend and
resume many times a second, handling about 6,400 messages/s. With the
patch, runtime_suspended_time did not increase at all over the run
(+0 ms), and the controller handled about 12,600 messages/s. Setting
power/autosuspend_delay_ms to 0 brought back both the suspending and
the loss.

It still suspends when idle: with the CAN interface down, the
controller was suspended for 4,486 ms of a 5 s window, then resumed on
the next message.

On mainline it's compile-tested only (arm64 defconfig).
---
 drivers/spi/spi-tegra114.c | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/drivers/spi/spi-tegra114.c b/drivers/spi/spi-tegra114.c
index d2a4ad8751d6..1936e4c243aa 100644
--- a/drivers/spi/spi-tegra114.c
+++ b/drivers/spi/spi-tegra114.c
@@ -141,6 +141,7 @@
 #define SPI_RX_FIFO				0x188
 #define SPI_INTR_MASK				0x18c
 #define SPI_INTR_ALL_MASK			(0x1fUL << 25)
+#define TEGRA_SPI_AUTOSUSPEND_DELAY_MS		500
 #define MAX_CHIP_SELECT				4
 #define SPI_FIFO_DEPTH				64
 #define DATA_DIR_TX				(1 << 0)
@@ -1014,7 +1015,7 @@ static int tegra_spi_setup(struct spi_device *spi)
 	tegra_spi_writel(tspi, tspi->def_command1_reg, SPI_COMMAND1);
 	spin_unlock_irqrestore(&tspi->lock, flags);
 
-	pm_runtime_put(tspi->dev);
+	pm_runtime_put_autosuspend(tspi->dev);
 	return 0;
 }
 
@@ -1438,6 +1439,12 @@ static int tegra_spi_probe(struct platform_device *pdev)
 
 	init_completion(&tspi->xfer_completion);
 
+	/*
+	 * Don't gate the clock between back-to-back messages; suspend
+	 * only once the bus has been idle for a while.
+	 */
+	pm_runtime_set_autosuspend_delay(&pdev->dev, TEGRA_SPI_AUTOSUSPEND_DELAY_MS);
+	pm_runtime_use_autosuspend(&pdev->dev);
 	pm_runtime_enable(&pdev->dev);
 	if (!pm_runtime_enabled(&pdev->dev)) {
 		ret = tegra_spi_runtime_resume(&pdev->dev);
@@ -1506,7 +1513,7 @@ static int tegra_spi_probe(struct platform_device *pdev)
 	tspi->spi_cs_timing2 = tegra_spi_readl(tspi, SPI_CS_TIMING2);
 	tspi->def_command2_reg = tegra_spi_readl(tspi, SPI_COMMAND2);
 	tspi->last_used_cs = host->num_chipselect + 1;
-	pm_runtime_put(&pdev->dev);
+	pm_runtime_put_autosuspend(&pdev->dev);
 	ret = request_threaded_irq(tspi->irq, tegra_spi_isr,
 				   tegra_spi_isr_thread, IRQF_ONESHOT,
 				   dev_name(&pdev->dev), tspi);
@@ -1577,7 +1584,7 @@ static int tegra_spi_resume(struct device *dev)
 	tegra_spi_writel(tspi, tspi->command1_reg, SPI_COMMAND1);
 	tegra_spi_writel(tspi, tspi->def_command2_reg, SPI_COMMAND2);
 	tspi->last_used_cs = host->num_chipselect + 1;
-	pm_runtime_put(dev);
+	pm_runtime_put_autosuspend(dev);
 
 	return spi_controller_resume(host);
 }

---
base-commit: 7127d054230cd6f1a73cff7a229bd3cb086f8fde
change-id: 20261219-spi-tegra114-autosuspend-3b97638bba35

Best regards,
-- 
Tristan Dobrowney <tristan.dobrowney@ptxag.com>


