Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.56.87.4
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797024028;
	b=bPkj5nzOH5ps1Of1VRFJ8/ixuRoP2kRhuD1JT94V1cdBxiKgP0wV9nn1b0CLSeVGrp86
	 2ytZk9lfxDXsA5t68V7hPAxO0uARUThQ7nQW75XlP4UeINiTDwvLCsguJoabttYwTlYu4
	 hVjJJ0ipzChiDPJt0KE+XBm8GtQ7fQA5xULcU2KeFEjbfdMheGF5uAl7t+g6AJaNApc5l
	 sDskZ3b/nOeqMTAoMYBQoSEOsM82UusAIUzoO40xxdk1U3efYz6IisGJy3fSu9Q0N/jto
	 xeTWpp73W9WkfYdOX57D7GyYwsNLfITjWGgzaXdmukjIVPxZ7NqHBuElHMU3V6qQHUg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797024028;
	h=DMARC-Filter:DKIM-Signature:Received:DKIM-Signature:Received:From:
	 Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-Source:X-Source-Args:
	 X-Source-Dir:X-SGantispam-id:X-AntiAbuse:AntiSpam-DLS:AntiSpam-DLSP:
	 AntiSpam-DLSRS:AntiSpam-TS:CFBL-Address:CFBL-Feedback-ID;
	bh=cc8RJ0fM0YzxC4CPAA46kwBE0GoBQFSCx1Urj8WcWyQ=;
	b=CmqPboA1iKEouYxnnNfR2NoyXTCeTh1R5fImfgQrsMmvFcwyixBQlyjFhXX6wBpgauTA
	 FMsHJ7wRX+hQcJezhoU1VD5lsYs9rGyqAJPkUgCE4w/J+BuX9/r3/x5pBmInOi3zReZ3l
	 QjGHPBF1gC8pptfRIjmDcuP5PlYoOzjn9R6PzIMbvscaGUomvglfyLeopIB7rpGO/510T
	 5EwPfj1b6LxKtmcu5jtFJ01mTtvMQ58Z3RCh37JU60wWvVRdbygnY5JbJE91xv6jAKqwA
	 FjhaUi0ZclKubUpvbRWLEW0QYPqHiYU+GoUFgA2DfhYggkSx5yua86axXr1J3trw3Tw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=valla.it;
	spf=pass smtp.mailfrom=valla.it;
	dkim=pass header.d=antispam.mailspamprotection.com header.i=@antispam.mailspamprotection.com header.a=rsa-sha256 header.s=default header.b="qfS0R9/M";
	dkim=pass header.d=valla.it header.i=@valla.it header.a=rsa-sha256 header.s=default header.b="HPNHg8S/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.56.87.4
Received: from delivery.antispam.mailspamprotection.com (delivery.antispam.mailspamprotection.com [185.56.87.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 429F3606A325
	for <linux-spi@vger.kernel.org>; Fri, 11 Dec 2026 21:20:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 429F3606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=valla.it
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=valla.it
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=antispam.mailspamprotection.com header.i=@antispam.mailspamprotection.com header.a=rsa-sha256 header.s=default header.b=qfS0R9/M;
	dkim=pass (1024-bit key, unprotected) header.d=valla.it header.i=@valla.it header.a=rsa-sha256 header.s=default header.b=HPNHg8S/
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=outgoing.instance-europe-west4-dx93.prod.antispam.mailspamprotection.com; s=arckey; t=1797024028;
	 b=H1oCsaT8ponb8Ksb3K8Mf+EXjKm6su/tuTq4AfNMsRSA3eJBGNM1fHmsaUXM0/ufqxq4GyKwoc
	  SNDD0cMLQp4KktkY8iw8/YfwCmZeJjuv051ezhhsBw7qjLCcKK+9xZaMM9qQEJDXWmwvc6jY2y
	  S7O+ZVKUK5dfUsu9iOV1dRtqgz/gRnovcb7ODkdC9APg19WGNwZtLbagDWg+bvm8TrYBCHiyTl
	  zu0yOlF6BhHVYZXKITIFkHmerY0aWV2lHJP7APerksU0qe9qydNdB5VMc7jIXcMgdHBGSHqvhq
	  kOZ6dYU2qIA+MoHLVOPVZfGyXfJHq8D7bJqdfLi5fMLCsA==;
ARC-Authentication-Results: i=1; outgoing.instance-europe-west4-dx93.prod.antispam.mailspamprotection.com; smtp.remote-ip=35.214.173.214;
	iprev=pass (214.173.214.35.bc.googleusercontent.com) smtp.remote-ip=35.214.173.214;
	auth=pass (LOGIN) smtp.auth=esm19.siteground.biz;
	dkim=pass header.d=valla.it header.s=default header.a=rsa-sha256;
	arc=none
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed; d=outgoing.instance-europe-west4-dx93.prod.antispam.mailspamprotection.com; s=arckey; t=1797024028;
	bh=RtfYUOx1n/uRoWY0BtOMv6cI3hB2sASP0mQHYBRK3R8=;
	h=Cc:To:In-Reply-To:References:Message-ID:Content-Transfer-Encoding:
	  Content-Type:MIME-Version:Subject:Date:From:DKIM-Signature:DKIM-Signature;
	b=L21heKdlBRRwfFedHd5MVUIGilCELk58RoDTL9tyHPjt5p5N02Oifh/WC38pTtcJMF9tTp01q4
	  XMFk6s0kiX/BfIMCPCFjhZ+5ER2zQgBlAnjNFZDSv6h6hdY7UuOnzywwAPeiCHSI9B40ROEoc+
	  RjGDrpNK7fEzJZXKe3PCaFtuwjWrWk3hLTIAECio4VvDUiD1/EijeRc/tuefYmIpZjlJOiPDXT
	  atXCYBS59yZOK3GVMr+c7rr68JZQDSqCNPYQYbIN/YTuNFhVttgBMlCXx0/gAClrg2O1H/nGBO
	  wTdTvH34h4l/4Lw4fHHapDclExc/Oo2fvyuz74xztE0SGA==;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=antispam.mailspamprotection.com; s=default; h=CFBL-Feedback-ID:CFBL-Address
	:Cc:To:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject
	:Date:From:Reply-To:List-Unsubscribe;
	bh=cc8RJ0fM0YzxC4CPAA46kwBE0GoBQFSCx1Urj8WcWyQ=; b=qfS0R9/MnZl8FlIGT44gLiBYJI
	H2plxSWUL5znv7hObbHAiMojSrzWYYfVzpM9XA1Re+belJqMhbLlF9NlfjN1Bahqt5HDs4sOqnYkw
	H80I8bwdhbOTBzk+ieG0vSLVi00GJs+5ozePpbrQWQdWwUeUQx4J0XhJ/Rs+QwpYoHeg=;
Received: from 214.173.214.35.bc.googleusercontent.com ([35.214.173.214] helo=esm19.siteground.biz)
	by instance-europe-west4-dx93.prod.antispam.mailspamprotection.com with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <francesco@valla.it>)
	id 1xc82O-0000000553H-0uX5
	for linux-spi@vger.kernel.org;
	Fri, 11 Dec 2026 21:20:20 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=valla.it;
	s=default; h=Cc:To:Subject:Date:From:list-help:list-unsubscribe:
	list-subscribe:list-post:list-owner:list-archive;
	bh=cc8RJ0fM0YzxC4CPAA46kwBE0GoBQFSCx1Urj8WcWyQ=; b=HPNHg8S/xpUWzvakgsZWMkOj8G
	4irumF/AHKZ5fAKfRglT3fAZLs1biP6eF/SbBs05NIQKDjmXg9mUjRZ9IWKk1sLQxD1JNlT83lgHx
	rGp43YT1xO/Yvo3lh1M8Rvnh8L1eaTsjo6e6Jxcaak8caU0JdiFJZAPABUIsAxheR3/o=;
Received: from [79.28.115.6] (port=62438 helo=[192.168.178.175])
	by esm19.siteground.biz with essmtpa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <francesco@valla.it>)
	id 1xc82J-00000000AG6-35Gw;
	Fri, 11 Dec 2026 21:20:15 +0000
From: Francesco Valla <francesco@valla.it>
Date: Fri, 11 Dec 2026 22:19:59 +0100
Subject: [PATCH 4/9] spi: virtio: drop redundant buffer pointers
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
Message-Id: <20261211-b4-spi-virtio-cleanup-v1-4-5b7c0a4d6e0e@valla.it>
References: <20261211-b4-spi-virtio-cleanup-v1-0-5b7c0a4d6e0e@valla.it>
In-Reply-To: <20261211-b4-spi-virtio-cleanup-v1-0-5b7c0a4d6e0e@valla.it>
To: Mark Brown <broonie@kernel.org>
Cc: virtualization@lists.linux.dev, linux-spi@vger.kernel.org, 
 "Michael S. Tsirkin" <mst@redhat.com>, Francesco Valla <francesco@valla.it>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=1659; i=francesco@valla.it;
 h=from:subject:message-id; bh=RtfYUOx1n/uRoWY0BtOMv6cI3hB2sASP0mQHYBRK3R8=;
 b=owGbwMvMwCX2aH1OUIzHTgbG02pJDNkymTxzb7dM1rfca+cQ8+iXy/HrTQ7TVF3nxGvsDkh8m
 HnrRXdwRykLgxgXg6yYIkvIuhv39sw1/5a2gfERzBxWJpAhDFycAjARfTlGhu5XflbXo84nJgdt
 triz5gNz0owKuXVuqt+29y/W/H21247hn1Xsh6gt9l4dGgdUXhUt/1Cgp//iqeO8us82/QvNih6
 v5wEA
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
X-SGantispam-id: f82996f00ec4c881ed238cea1c99a4bc
X-AntiAbuse: ID - f82996f00ec4c881ed238cea1c99a4bc
AntiSpam-DLS: false
AntiSpam-DLSP: 
AntiSpam-DLSRS: 
AntiSpam-TS: 1.0
CFBL-Address: feedback@antispam.mailspamprotection.com; report=arf
CFBL-Feedback-ID: 1xc82O-0000000553H-0uX5-feedback@antispam.mailspamprotection.com
Authentication-Results: outgoing.instance-europe-west4-dx93.prod.antispam.mailspamprotection.com;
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
index 2f0ff750ea65..bd41a7d23976 100644
--- a/drivers/spi/spi-virtio.c
+++ b/drivers/spi/spi-virtio.c
@@ -29,8 +29,6 @@
 
 struct virtio_spi_req {
 	struct completion completion;
-	const u8 *tx_buf;
-	u8 *rx_buf;
 	struct spi_transfer_head transfer_head	____cacheline_aligned;
 	struct spi_transfer_result result;
 };
@@ -214,10 +212,6 @@ static int virtio_spi_transfer_one(struct spi_controller *ctrl,
 	if (ret)
 		goto msg_done;
 
-	/* Set buffers */
-	spi_req->tx_buf = xfer->tx_buf;
-	spi_req->rx_buf = xfer->rx_buf;
-
 	/* Prepare sending of virtio message */
 	init_completion(&spi_req->completion);
 
@@ -225,14 +219,14 @@ static int virtio_spi_transfer_one(struct spi_controller *ctrl,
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

