Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797290105;
	b=V/QyayV29EqBUgx1WuDif7Td45cUE79kYRg/mGm+46ne+qQ/PdF4T3d3J1x+WynrSaTu
	 SHZlpmZpQeO6K7loPJmvg5qGd8KK20K9p8RpQBrUfIYqdrX6GI/fwe8zmJ1kyz4lZ0Kem
	 NmzRVhaICKboSt1oye69tMtYC4bPU5frXTjexHALiB5dINGBPZGwrePOFY+LoGAiEf2+i
	 FPcB86lFiWkM9RjDcxVt8GQN8Q2TKRVsobecVb5MOZGrlm5y0VIjAafna38TdJKhmiHB+
	 n2LZ4g1UxlJDspERV1GYr7cb26OLNVWpYpPgiBqYJSTFjH3g0EOyS07Tm44KPzQStpg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797290105;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Y7nh5cFvwmV2ENmtigDgnJD+cOL3O5rgPhPC+9vEG70=;
	b=4HpnIbIzEufuwCh/ZtEkWq7hF2TFHcHKbKelx0JWzPlLYmZTcxF9EJFJ0Ppn6fMq9lCN
	 H7PYoDPb/fQuIBMlVEG9wiqm/f7ceTxftRub6K8VLZcOT0p23q89AyU4OwCxz+MNsRWgP
	 Y5tZWdmRXBxUZ6f5oUlxUuhq841MD/qEU3G3dvKW63Ts1nVYnHZDCSI0oN4oDy+1HWTZ+
	 07+g6ufGeQsuCv+eHuCvOI2VIQf34GlO2HWgS11976TlXg7N6+eu0yTutl4OaNdaswr94
	 2xBhsUQW4e3bMLqNSHRfdjP3zqiIXcLakYB7pzeNGlF2yqiayyMKDcNuzQ2bLAvYdWQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ohs4DgyN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1C67606A31F;
	Mon, 14 Dec 2026 23:15:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ohs4DgyN
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797290104;
	b=KoGbwmtSa8hLIl5QgcIfmtBTj3Au7fA9KCj1J6Y8I7SsEl88m0LiRfMB5GVHvq+8QIMJ
	 vvXMp269v5p2N1SLtcnmfJeXR/65bhrjOnp9+F/qc1YhFH++J9OulEUVPq1wMwFP4KFzH
	 0ZCN6HH1/UdB2kvepqHkkmIn9oO4MA7k1QTec+Am0MIkAnCTrytH7SmORl4zc4ijxytEa
	 61nrx2alcdQv0z+dvkOJIcM7yvmS+MeX7AZWBLrih9xxnSJdURnwH3DNv/8FuWnNzNA7Z
	 HtvRLKeo+CCcQ/Fx+dXbCwAOgYzrA+6lQAiFPT9c0Ff7xygV7/YLsFga3qSRgJB41ZQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797290104;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Y7nh5cFvwmV2ENmtigDgnJD+cOL3O5rgPhPC+9vEG70=;
	b=SQPtekywwEYqPRY7Ml2mlHHQXAhv7H0BAp7rxKalX7Cm9lwepzDdD4G3KiXDjE5vr8HU
	 b8bR0gKkCGo9vzVQLF55nrTTrOgP8IeJylx366CzNtCF4nNvppEpW3UmCUs/Qnmz/8DFm
	 0aEGdH6EC11Az1tmaYMmzP2O2n4dxYHWFG0bM3SOqb6dbfP/LUdoZPZTKTb5QyfWDVWnS
	 QHam+abQtNOGKS/NuqiUnxsnvBgPzSaKrL8fEtQE0ftw+3KdkF9DxfqEjWQdg67FD9AVB
	 ggUABGj8901B9LvpsGYL2FgR8r6sLkjoJJpXM/u4OvTuw74WFqMnU1ltyDedSwSEOVQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id BCFD21F00936;
	Mon, 14 Dec 2026 23:15:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797290104;
	bh=Y7nh5cFvwmV2ENmtigDgnJD+cOL3O5rgPhPC+9vEG70=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=Ohs4DgyNEN73+yH5LgcLTbZXIkypa5A1uOYylyWmHY/0XPBKPh6MvDLqkuC6UwF1n
	 t9d/IgYczmUmTDShlA3dEJAUyY0KE+GrxsK0rmL5Cq+0fLWjYT+3tTqvL8TkVTtbIX
	 spy2xJp8qSYsOqnTRzOWxKsVPXSITW2gGROakKlcgzCkf0aQEJDkV+iG5AKPGIizRo
	 sLxIse39k7C+E2FcOZascvhj701vrC7FnRRs9NEur0FHTATpIUGTIjRBBpePFa+6ZQ
	 c6+JnTHDmRR7YJ5O1m/rUYaBDaISfSOt5qA7PWhFoyHNeq1huS4cLuE4YbRGttck4T
	 XGBP1LVreeB+A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 173A253DB2;
	Mon, 14 Dec 2026 23:15:03 +0000 (UTC)
From: Karp Arabachyan via B4 Relay <devnull+karpacho8.gmail.com@kernel.org>
Date: Tue, 15 Dec 2026 02:15:01 +0300
Subject: [PATCH] spi: gpio: Move SCK to its idle level before chip select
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
Message-Id: <20261215-spi-gpio-sck-idle-v1-1-6183fda950ef@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQqDMBCF4auEWXcgCaaVXqV0oclop5YkZGwRx
 Lsb6/Lj8f4VhAqTwF2tUOjHwilWmIsC/+riSMihGqy2V2ONQ8mMY+aE4qe6fQj1zQ2uCTa0voP
 6y4UGXv7Nx/O0fPs3+fkIwbbt8L0Fh3UAAAA=
X-Change-ID: 20261215-spi-gpio-sck-idle-075f54d2d8ca
To: Mark Brown <broonie@kernel.org>
Cc: linux-spi@vger.kernel.org, stable@vger.kernel.org, 
 Karp Arabachyan <karpacho8@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797290102; l=3875;
 i=karpacho8@gmail.com; s=20261214; h=from:subject:message-id;
 bh=2ONscS6l84ENC3zxx5HFDCKxlXEZ8Z338Ssh78H9dlk=;
 b=67zmbYCVoVj7l/srBrHpuWj9cJ0ydvk8tZe1fw6F/bs9/bV5AAHhvbxgtkveSMOfrrCZl0+aT
 POqvTFsk8RjCCn9dBvoncJnFsREB43UBbaII6Nq6jypq3SwoMmWimMZ
X-Developer-Key: i=karpacho8@gmail.com; a=ed25519;
 pk=isAeDsLzAggQuxLMx36bYb1MGG32Hqe0nigmU/noZRY=
X-Endpoint-Received: by B4 Relay for karpacho8@gmail.com/20261214 with
 auth_id=1881
X-Original-From: Karp Arabachyan <karpacho8@gmail.com>
Reply-To: karpacho8@gmail.com
Content-Transfer-Encoding: 7bit

From: Karp Arabachyan <karpacho8@gmail.com>

With a GPIO chip select, spi_set_cs() drives the CS line first and only
then calls ->set_cs(), which SPI_CONTROLLER_GPIO_SS makes call
spi_gpio_chipselect(). That is where SCK goes to the idle level of the
mode, so it moves while the device is already selected. SCK starts low,
as it is requested low, so the first transfer to a CPOL=1 device starts
with a rising edge on a selected device, and the device shifts in one
bit too many. The same happens on every switch from a CPOL=0 device to
a CPOL=1 one on a shared bus.

The SCK setup used to come before CS in spi_gpio_chipselect(). It was
lost when the SPI core took over the CS GPIO in the DT case, and commit
2922d1cc1696 ("spi: gpio: Add SPI_MASTER_GPIO_SS flag") brought it back,
but after CS.

Set SCK in ->prepare_message(), which the core calls before it asserts
CS for the message.

Fixes: 249e2632dcd0 ("spi: gpio: Don't request CS GPIO in DT use-case")
Cc: stable@vger.kernel.org
Signed-off-by: Karp Arabachyan <karpacho8@gmail.com>
---
Found on a Samsung Galaxy A13 (SM-A137F), which has an ST LIS2DS12
accelerometer in mode 3 on spi-gpio with a GPIO chip select. Its first
read at probe, WHO_AM_I (0x8f), reached the chip one bit late: the chip
took it as a write of 0x80 to register 0x47 and left MISO undriven, so
the driver logged "WhoAmI mismatch (0xff)" at every boot, while every
later transfer, starting with SCK already high, was fine. The
st_accel fixes for this chip are a separate series on linux-iio.

What ran on the phone (v7.3) set SCK in ->setup() instead; with it the
mismatch was gone at boot. That covers a bus whose devices all use one
mode, but not a switch between CPOL=0 and CPOL=1 devices, so the
version posted here sets SCK in ->prepare_message(). It is rebased onto
next-20261214, builds without new warnings with W=1 (arm64) and passes
checkpatch --strict, but has not run on the phone.

How this patch was made: the fix comes from my port of Linux to this
phone, whose code Claude (an AI coding assistant by Anthropic) and I
write together. I decided what to fix and how, and tested the fix on
the phone. The version posted here is Claude's work: Claude brought it
to upstream standards, rebased it onto linux-next, checked the order
of the chip select and the SCK setup in the SPI core and wrote this
message. I have read the code and I am responsible for it.
---
 drivers/spi/spi-gpio.c | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)

diff --git a/drivers/spi/spi-gpio.c b/drivers/spi/spi-gpio.c
index 1b18b623a..32928afbe 100644
--- a/drivers/spi/spi-gpio.c
+++ b/drivers/spi/spi-gpio.c
@@ -215,6 +215,23 @@ static void spi_gpio_set_mosi_idle(struct spi_device *spi)
 				 !!(spi->mode & SPI_MOSI_IDLE_HIGH));
 }
 
+static int spi_gpio_prepare_message(struct spi_controller *host,
+				    struct spi_message *msg)
+{
+	struct spi_gpio *spi_gpio = spi_to_spi_gpio(msg->spi);
+
+	/*
+	 * The core asserts a GPIO chip select before it calls
+	 * spi_gpio_chipselect(), which moves SCK to the idle level of the
+	 * mode. Do it here instead, before the device is selected: with
+	 * SCK low, a CPOL=1 device sees a rising edge while selected and
+	 * shifts in one bit too many.
+	 */
+	gpiod_set_value_cansleep(spi_gpio->sck, !!(msg->spi->mode & SPI_CPOL));
+
+	return 0;
+}
+
 static int spi_gpio_setup(struct spi_device *spi)
 {
 	struct gpio_desc	*cs;
@@ -378,6 +395,7 @@ static int spi_gpio_probe(struct platform_device *pdev)
 
 	host->bus_num = pdev->id;
 	host->setup = spi_gpio_setup;
+	host->prepare_message = spi_gpio_prepare_message;
 	host->cleanup = spi_gpio_cleanup;
 
 	bb = &spi_gpio->bitbang;

---
base-commit: 18bc3012f24ca15c0650f707cbaf55e49d3d64f8
change-id: 20261215-spi-gpio-sck-idle-075f54d2d8ca

Best regards,
--  
Karp Arabachyan <karpacho8@gmail.com>


