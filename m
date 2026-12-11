Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.56.87.10
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797032075;
	b=uQVByh+u++ud4OwGu8+cfkmJYwkPLgt9UIfZQV9Y/FCrkEbhJE4JBD9aUUuODZ1Kpo+S
	 7idARdIrRH77RVpM4kW2GwrBCOp/egcBNQTwjoqRCVmZvC8sUcZWezZttDxL4SWOSNB2U
	 uoz7b357ukLYP8XYtqMKFlPdazfs/HznlHvxo7Uq9APVRE8DUTj5ECyhlcs2iNIASqxsu
	 7S9MLDwoMnMqJ9EXOJWh+pq4vW94w7XOesG7xhkarU7APRcuwIv8StSK4TvfGcttISW1F
	 zmjdivjbZKCwU6fq52pbSBntfzc4Gdu23misAgJjzhuDLIHAR+HXrvl4lc3LhW7MNTA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797032075;
	h=DMARC-Filter:DKIM-Signature:Received:DKIM-Signature:Received:From:
	 Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-Source:X-Source-Args:
	 X-Source-Dir:X-SGantispam-id:X-AntiAbuse:AntiSpam-DLS:AntiSpam-DLSP:
	 AntiSpam-DLSRS:AntiSpam-TS:CFBL-Address:CFBL-Feedback-ID;
	bh=yr7Wa9qz3Lo99wGZ97W3aPp3Ub4PGlJ7yh87VcNuf7Y=;
	b=Aq2e+EDAICITH2fANDdlbzwJceOa/E4Vf7kO8wwuVcJ20kmDFlhW90G/QUtal7xBdipz
	 iGaKmXw+6kheq9W6j5oP4HoWYDJDaHa6FYoZI+Hsga8Wtg8RXTQINjaeeJUtu2Hcuhrps
	 eAj7Ql0HJRkdXzpmLULNVzzn5BySaIuNRUBYN4GiDmktufr8plvC48QVeYI7L1INhCZXF
	 QDm3EarxLu/reu8Z7uF3xoiAba/m7TGEmG0zADvKMWDnGhtXUwM0kKP+ee5W0CbbrZbYr
	 7gZrPcarKlD7pn4c+W6DTjn02jglw/2737XiMdJBkaTIsgj6QZ6kLJLwi2XJgkVJeTQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=valla.it;
	spf=pass smtp.mailfrom=valla.it;
	dkim=pass header.d=antispam.mailspamprotection.com header.i=@antispam.mailspamprotection.com header.a=rsa-sha256 header.s=default header.b=yoWljm2X;
	dkim=pass header.d=valla.it header.i=@valla.it header.a=rsa-sha256 header.s=default header.b=jL6qRmTk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.56.87.10
Received: from delivery.antispam.mailspamprotection.com (delivery.antispam.mailspamprotection.com [185.56.87.10])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6ECD3606A31D
	for <linux-spi@vger.kernel.org>; Fri, 11 Dec 2026 23:34:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6ECD3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=valla.it
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=valla.it
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=antispam.mailspamprotection.com header.i=@antispam.mailspamprotection.com header.a=rsa-sha256 header.s=default header.b=yoWljm2X;
	dkim=pass (1024-bit key, unprotected) header.d=valla.it header.i=@valla.it header.a=rsa-sha256 header.s=default header.b=jL6qRmTk
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=outgoing.instance-europe-west4-h034.prod.antispam.mailspamprotection.com; s=arckey; t=1797032075;
	 b=NFbCMCOuroNAEBBnhbgV2bYEB7GDXq1ilHyztAH8Pr6NHEXajMOIpHv+QVdf465fN7c7N1zur7
	  pdIvGa0tkgVpuTDsjicpGLWZIC4yvp7pf/0N1HaW3VOt6WM4KSO99osu/Zb7dqOdsuvvhb0Ehm
	  h4pITU1dAd3AsDBBtGdznjpzL0iyzlmaFt1yt0gaPdYaJUyEmKKuXPLYSDbkbm/LvOIEBb9O13
	  DTfr/SvZk/aSuRAcGP/wDIXUI8mIax8aqsnycytdf+N3FYEAE3IvY6+a6kHm1PEuRBW03lQJMq
	  97hXI566g4y3snCUBEM4KHyJW+vHRklmJoRJRBhXP+IElg==;
ARC-Authentication-Results: i=1; outgoing.instance-europe-west4-h034.prod.antispam.mailspamprotection.com; smtp.remote-ip=35.214.173.214;
	iprev=pass (214.173.214.35.bc.googleusercontent.com) smtp.remote-ip=35.214.173.214;
	auth=pass (LOGIN) smtp.auth=esm19.siteground.biz;
	dkim=pass header.d=valla.it header.s=default header.a=rsa-sha256;
	arc=none
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed; d=outgoing.instance-europe-west4-h034.prod.antispam.mailspamprotection.com; s=arckey; t=1797032075;
	bh=+OtT5kG4pAzLr0cEQMNC1lSmxbnohpT17mHaE5g8ROo=;
	h=Cc:To:In-Reply-To:References:Message-ID:Content-Transfer-Encoding:
	  Content-Type:MIME-Version:Subject:Date:From:DKIM-Signature:DKIM-Signature;
	b=HgOS6+4u2QCcUzqG3YZ18IN3LfvuFUG0/KhxDBuG1apq3EhQ79YZKXg9GtRhczuwP2p8XUXkM8
	  8J819H8RSBHhBT7SJVlCc2VaTAmGMqvebRvCbUh9O//dowZSLXqlTlxjEC4ny2zSo5LygfHTa2
	  aNjDW6FudR7C0hbxK8AgBehCPCFWFXdUFVZ1qPjVjMf/1b6oPXgfP3y703tEMiGkPhPV1B/gUN
	  frecbmYPleV7M/pMB6vg0D0AT/O5VbbNrNKTfdlhvsQvHFmuzMwV5OoOe9GQdvuA1xZPwMHOeC
	  iyHGDqQ+tmQpMmoGRVzJRNA1ClN47WTxVI8QbHatjmezuA==;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=antispam.mailspamprotection.com; s=default; h=CFBL-Feedback-ID:CFBL-Address
	:Cc:To:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject
	:Date:From:Reply-To:List-Unsubscribe;
	bh=yr7Wa9qz3Lo99wGZ97W3aPp3Ub4PGlJ7yh87VcNuf7Y=; b=yoWljm2XEXR6PjtvpFFIee9pB0
	jG9o0En5bgsGZyhh9B4k5zzAIPEANL4Wespihmh77a8T5LpckOjq7zL5xoiQpJq81vb1eZ/LmWo6v
	vUhFlS2finFwo3MDrrN5X2a6lfdn00Q14vMSo7v9CEWgPF8iEDMhSdjrL/55SyMzjSDw=;
Received: from 214.173.214.35.bc.googleusercontent.com ([35.214.173.214] helo=esm19.siteground.biz)
	by instance-europe-west4-h034.prod.antispam.mailspamprotection.com with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <francesco@valla.it>)
	id 1xcA8B-0000000FJzB-20i2
	for linux-spi@vger.kernel.org;
	Fri, 11 Dec 2026 23:34:27 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=valla.it;
	s=default; h=Cc:To:Subject:Date:From:list-help:list-unsubscribe:
	list-subscribe:list-post:list-owner:list-archive;
	bh=yr7Wa9qz3Lo99wGZ97W3aPp3Ub4PGlJ7yh87VcNuf7Y=; b=jL6qRmTkYuweuF8Jsjhs2ZONzQ
	NwMmQKOUWUe3lKxS1gMoFKPnyr8c912IEATNsB9iDHthXiybIXAu8E0ncsTiQDBIvSMPjnON2SA1G
	RtWGoahy1QQE2FtC/kJHOaEUx5z40HT3MLxgwqvK2/ECmxS2/Sdrmg1gAO2aXkupzIiQ=;
Received: from [79.28.115.6] (port=65129 helo=[192.168.178.175])
	by esm19.siteground.biz with essmtpa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <francesco@valla.it>)
	id 1xcA87-000000001nt-1MUJ;
	Fri, 11 Dec 2026 23:34:23 +0000
From: Francesco Valla <francesco@valla.it>
Date: Sat, 12 Dec 2026 00:34:02 +0100
Subject: [PATCH v2 4/9] spi: virtio: drop redundant buffer pointers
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261212-b4-spi-virtio-cleanup-v2-4-4c0cf8ad5a94@valla.it>
References: <20261212-b4-spi-virtio-cleanup-v2-0-4c0cf8ad5a94@valla.it>
In-Reply-To: <20261212-b4-spi-virtio-cleanup-v2-0-4c0cf8ad5a94@valla.it>
To: Mark Brown <broonie@kernel.org>
Cc: virtualization@lists.linux.dev, linux-spi@vger.kernel.org, 
 "Michael S. Tsirkin" <mst@redhat.com>, Francesco Valla <francesco@valla.it>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=1633; i=francesco@valla.it;
 h=from:subject:message-id; bh=+OtT5kG4pAzLr0cEQMNC1lSmxbnohpT17mHaE5g8ROo=;
 b=kA0DAAoW4q9sUlxIuQAByyZiAGsciHqjNsoRFtMUEje/fSSOperrN3ToXm/8aFWspEbNmBnTV
 4h1BAAWCgAdFiEEVK7Y3rydN/ZmsAHi4q9sUlxIuQAFAmsciHoACgkQ4q9sUlxIuQCU8wEAjo+X
 gR2NaypYK7eRPu9NGL4OcKJO1W8z6qS6wM8XC0IBALVkb5jU7ZfU3LFyIwLecOZaSmGk9V0tTnL
 nRd6OWE4J
X-Developer-Key: i=francesco@valla.it; a=openpgp;
 fpr=CC70CBC9AA13257C6CCED8669601767CA07CA0EA
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - esm19.siteground.biz
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - valla.it
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-SGantispam-id: 49f8062c6c8235af9ca1ee94fa0e2ed3
X-AntiAbuse: ID - 49f8062c6c8235af9ca1ee94fa0e2ed3
AntiSpam-DLS: false
AntiSpam-DLSP: 
AntiSpam-DLSRS: 
AntiSpam-TS: 1.0
CFBL-Address: feedback@antispam.mailspamprotection.com; report=arf
CFBL-Feedback-ID: 1xcA8B-0000000FJzB-20i2-feedback@antispam.mailspamprotection.com
Authentication-Results: outgoing.instance-europe-west4-h034.prod.antispam.mailspamprotection.com;
	iprev=pass (214.173.214.35.bc.googleusercontent.com) smtp.remote-ip=35.214.173.214;
	auth=pass (LOGIN) smtp.auth=esm19.siteground.biz;
	dkim=pass header.d=valla.it header.s=default header.a=rsa-sha256;
	arc=none

The tx_buf and rx_buf pointers are not necessary, as they are not used in
functions other than the one they are assigned in. Drop them and
directly use the pointers that come with the transfer instead.

Signed-off-by: Francesco Valla <francesco@valla.it>
---
 drivers/spi/spi-virtio.c | 14 ++++----------
 1 file changed, 4 insertions(+), 10 deletions(-)

diff --git a/drivers/spi/spi-virtio.c b/drivers/spi/spi-virtio.c
index 360ec67a5c55..6c2315205c85 100644
--- a/drivers/spi/spi-virtio.c
+++ b/drivers/spi/spi-virtio.c
@@ -29,8 +29,6 @@
 
 struct virtio_spi_req {
 	struct completion completion;
-	const u8 *tx_buf;
-	u8 *rx_buf;
 	struct spi_transfer_head transfer_head;
 
 	__dma_from_device_group_begin();
@@ -217,10 +215,6 @@ static int virtio_spi_transfer_one(struct spi_controller *ctrl,
 	if (ret)
 		goto msg_done;
 
-	/* Set buffers */
-	spi_req->tx_buf = xfer->tx_buf;
-	spi_req->rx_buf = xfer->rx_buf;
-
 	/* Prepare sending of virtio message */
 	init_completion(&spi_req->completion);
 
@@ -228,14 +222,14 @@ static int virtio_spi_transfer_one(struct spi_controller *ctrl,
 	sgs[outcnt] = &sg_out_head;
 	outcnt++;
 
-	if (spi_req->tx_buf) {
-		sg_init_one(&sg_out_payload, spi_req->tx_buf, xfer->len);
+	if (xfer->tx_buf) {
+		sg_init_one(&sg_out_payload, xfer->tx_buf, xfer->len);
 		sgs[outcnt] = &sg_out_payload;
 		outcnt++;
 	}
 
-	if (spi_req->rx_buf) {
-		sg_init_one(&sg_in_payload, spi_req->rx_buf, xfer->len);
+	if (xfer->rx_buf) {
+		sg_init_one(&sg_in_payload, xfer->rx_buf, xfer->len);
 		sgs[outcnt] = &sg_in_payload;
 		incnt++;
 	}

-- 
2.56.1

