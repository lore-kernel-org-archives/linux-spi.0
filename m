Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.56.87.0
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797024022;
	b=0SGvuzRn/KltKXJy1IkMLUBEggMvPUxGxmYUY090/q6pbXxz6c7QUPvlhjHOHcTRYek3
	 uz0ULIiWKemFeKI2sFavjDFccFX8UwxJ9Ca+ugC2AkAO+A1//q7zyGdIqttwJ9XfROfwY
	 lKonG0PUsxunGSSTKtj2Oc0MtPHQeq931YmtYJY8XkLVUTeJNON84YZA6iByht1aUHiiR
	 m/qGgravYzZRGdKlhikLdBrnq9VuHmd+esT2nD7P2t8iEJY97nwJRGqPFlpgR45aoIWaH
	 BVgaTeg4tlC7IvlvcsGLnsLpNgzvcfrJrxsCGSxxeERWlR5tCSBdCqe2IBN1XGJpMHg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797024022;
	h=DMARC-Filter:DKIM-Signature:Received:DKIM-Signature:Received:From:
	 Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-Source:X-Source-Args:
	 X-Source-Dir:X-SGantispam-id:X-AntiAbuse:AntiSpam-DLS:AntiSpam-DLSP:
	 AntiSpam-DLSRS:AntiSpam-TS:CFBL-Address:CFBL-Feedback-ID;
	bh=rZeezYYc3GWIbdTaoGRjYDOjGleK30T9gQfSmXsNJWQ=;
	b=TmHWj6ml8WNMyFCzI2cHpzw25HmK1/vL9fwbLSlqro+NUyt0VrmF1ta34Bo6eVy+aBI6
	 M4HAA55mXndMDqC+pLvUhjDWTUPvtYSw/U7vC7ITgu/G5Hl++8yM8pdC67ZEPW8qAXrMo
	 BCz59r5NBsq0J1jo4XxtJFUbuRJDJWLwXxgmiVIMyHsooUBBqlOIIgWzdH1/4xWdVqMPP
	 aTxQxduRZTt2DBOOMAdeecDI/eDcMrs5IxRSSeERQ/paMW/LgSUO50rBP4K6WWewhNwka
	 4OzSQc01eSlNn+VC9oHZigeNeDbMRC2wVUrcrOr/5Et1zotdn0qgM0cJfevYN3DlN1Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=valla.it;
	spf=pass smtp.mailfrom=valla.it;
	dkim=pass header.d=antispam.mailspamprotection.com header.i=@antispam.mailspamprotection.com header.a=rsa-sha256 header.s=default header.b=eGPl5xXF;
	dkim=pass header.d=valla.it header.i=@valla.it header.a=rsa-sha256 header.s=default header.b=tcLO0t7P;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.56.87.0
Received: from delivery.antispam.mailspamprotection.com (delivery.antispam.mailspamprotection.com [185.56.87.0])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E999606A31A
	for <linux-spi@vger.kernel.org>; Fri, 11 Dec 2026 21:20:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E999606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=valla.it
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=valla.it
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=antispam.mailspamprotection.com header.i=@antispam.mailspamprotection.com header.a=rsa-sha256 header.s=default header.b=eGPl5xXF;
	dkim=pass (1024-bit key, unprotected) header.d=valla.it header.i=@valla.it header.a=rsa-sha256 header.s=default header.b=tcLO0t7P
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=outgoing.instance-europe-west4-c9nw.prod.antispam.mailspamprotection.com; s=arckey; t=1797024021;
	 b=FfBUukpxhMtLDJHhIozvNQHawToou2weEuV51/rxbFLWPgWHaB8d/htFhVzK4/9LCdeHdm7Vc+
	  qgmFx+F6Y1yPhFoDZFazHhCEfbDvwmf+VBK7uV9W6KGVBm3pB5kajEzJArq2UW9rLy+HOgx3JD
	  Z55bNr/8iVjkSc56v6wryiBZUC2FAcmEh5cH5f38KR92zagJ6v66eBPUjcpt8mu+oKWCf4RZhF
	  HUT8hHSSezKl2taII0APkk5H0U/wSQu8eaD5SErunCyz078BHmtLzntLsHM8k4pF4POTF0uEuy
	  HGb2zoSaO5CjdbPkhC2wrC4YDagHAne2kaw9dp9Ojk/a1Q==;
ARC-Authentication-Results: i=1; outgoing.instance-europe-west4-c9nw.prod.antispam.mailspamprotection.com; smtp.remote-ip=35.214.173.214;
	iprev=pass (214.173.214.35.bc.googleusercontent.com) smtp.remote-ip=35.214.173.214;
	auth=pass (LOGIN) smtp.auth=esm19.siteground.biz;
	dkim=pass header.d=valla.it header.s=default header.a=rsa-sha256;
	arc=none
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed; d=outgoing.instance-europe-west4-c9nw.prod.antispam.mailspamprotection.com; s=arckey; t=1797024021;
	bh=jETedJezRGgFlXXSId4ZHeJ1gPMYWGFTUH1xUWVTvjE=;
	h=Cc:To:In-Reply-To:References:Message-ID:Content-Transfer-Encoding:
	  Content-Type:MIME-Version:Subject:Date:From:DKIM-Signature:DKIM-Signature;
	b=pFoyfgv21mXe8L7Jmeh08Jeui+NOBoSEXgkViAafKAkkJvwcHyKPLevHCEzpfne9hfxR7ec+tf
	  nLArQYb1Sqg5bmeo6TD52Fqpe8Qek/ZUy330gt/BLdKKZm0urpvu2v8SL26/Co3JGHiOegvDTa
	  5uHlxjqz4lWbolC4tEoi9ahs4VU1ibihrEecRznPne55uVfeAcjnNV92Xwk5XtEkOnVd4hXPzI
	  Yzx0K0dOWRu1ADCSwVAnXQ6jZ5wsqJfmpFhKe3X1hSC7Wyju/wFxEPqkcIO7JYI5YGLAz+F/Qs
	  zikt/QwDq2CCe1gKJSZTqvXkunuDc5j5GWmyh7f1I6/Ljw==;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=antispam.mailspamprotection.com; s=default; h=CFBL-Feedback-ID:CFBL-Address
	:Cc:To:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject
	:Date:From:Reply-To:List-Unsubscribe;
	bh=rZeezYYc3GWIbdTaoGRjYDOjGleK30T9gQfSmXsNJWQ=; b=eGPl5xXFD398oD36DYauPUjUGi
	96Ogz6XUCe+EPtpBULQjqbIGEYi+OXshEMGAEhA/3/fLnQBsxhO7ERplqK3p2/5kvxDMyFqmZG54s
	3QY6fCJHMDIWy782KF8QzeJB5CogQCebdYG364Qm1KwjLfGmq1/Ix7n5H7b5AbQdvYHI=;
Received: from 214.173.214.35.bc.googleusercontent.com ([35.214.173.214] helo=esm19.siteground.biz)
	by instance-europe-west4-c9nw.prod.antispam.mailspamprotection.com with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <francesco@valla.it>)
	id 1xc82N-00000006j1o-0WqQ
	for linux-spi@vger.kernel.org;
	Fri, 11 Dec 2026 21:20:19 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=valla.it;
	s=default; h=Cc:To:Subject:Date:From:list-help:list-unsubscribe:
	list-subscribe:list-post:list-owner:list-archive;
	bh=rZeezYYc3GWIbdTaoGRjYDOjGleK30T9gQfSmXsNJWQ=; b=tcLO0t7PsO9n30IRHfqAzLcNca
	nHdxRQi0qru79mEdAZT0rZnL8N0h+05CcN/CfrHKTtzTaIqRhuNptCrdFj8B6r3jwCdUgLCH2H++g
	jr83dZ015Ovdl1IQ9BEeWt2uHOZ4cJdW+4JwAmAOyOoF1dz9eel/2D5BrS8lsLEjlqdQ=;
Received: from [79.28.115.6] (port=62438 helo=[192.168.178.175])
	by esm19.siteground.biz with essmtpa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <francesco@valla.it>)
	id 1xc82I-00000000AG6-2wOI;
	Fri, 11 Dec 2026 21:20:14 +0000
From: Francesco Valla <francesco@valla.it>
Date: Fri, 11 Dec 2026 22:19:56 +0100
Subject: [PATCH 1/9] spi: virtio: rework transfer setup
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
Message-Id: <20261211-b4-spi-virtio-cleanup-v1-1-5b7c0a4d6e0e@valla.it>
References: <20261211-b4-spi-virtio-cleanup-v1-0-5b7c0a4d6e0e@valla.it>
In-Reply-To: <20261211-b4-spi-virtio-cleanup-v1-0-5b7c0a4d6e0e@valla.it>
To: Mark Brown <broonie@kernel.org>
Cc: virtualization@lists.linux.dev, linux-spi@vger.kernel.org, 
 "Michael S. Tsirkin" <mst@redhat.com>, Francesco Valla <francesco@valla.it>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=3519; i=francesco@valla.it;
 h=from:subject:message-id; bh=jETedJezRGgFlXXSId4ZHeJ1gPMYWGFTUH1xUWVTvjE=;
 b=owGbwMvMwCX2aH1OUIzHTgbG02pJDNkymTw7+l7rFkzaum7CAj+5pvim6NnRPD/fTYpvqyz+u
 evjDgfXjlIWBjEuBlkxRZaQdTfu7Zlr/i1tA+MjmDmsTCBDGLg4BWAissWMDB+bfMSM/ktdu/jr
 jbvFvkONs17nv1uy73XR6TWs7IU9MUsZGe59bd+WbfC/Task6Ah3SsCrLJZg+74rm7n9iles7Lo
 /nx8A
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
X-SGantispam-id: 8be467b0ed3e3c518832537c1e10fdfb
X-AntiAbuse: ID - 8be467b0ed3e3c518832537c1e10fdfb
AntiSpam-DLS: false
AntiSpam-DLSP: 
AntiSpam-DLSRS: 
AntiSpam-TS: 1.0
CFBL-Address: feedback@antispam.mailspamprotection.com; report=arf
CFBL-Feedback-ID: 1xc82N-00000006j1o-0WqQ-feedback@antispam.mailspamprotection.com
Authentication-Results: outgoing.instance-europe-west4-c9nw.prod.antispam.mailspamprotection.com;
	iprev=pass (214.173.214.35.bc.googleusercontent.com) smtp.remote-ip=35.214.173.214;
	auth=pass (LOGIN) smtp.auth=esm19.siteground.biz;
	dkim=pass header.d=valla.it header.s=default header.a=rsa-sha256;
	arc=none

The driver assumes that certain parameters coming from the SPI subsystem
match the ones from the virtio specification; while that is currently
the case, there is no hard requirement on it in the specification.
Moreover, not all parameters fall under this assumption, leading to a
mixture of direct assignments and translations.

Rework the transfer setup function by:
  - translating the mode bits one-by-one, dropping the (now useless)
    static asserts;
  - adding a simple helper function for nbits conversion.

This leads to a much more readable implementation, with a clear
separation between the spi and virtio sides.

No functional change intended.

Signed-off-by: Francesco Valla <francesco@valla.it>
---
 drivers/spi/spi-virtio.c | 45 +++++++++++++++++++++++++++++----------------
 1 file changed, 29 insertions(+), 16 deletions(-)

diff --git a/drivers/spi/spi-virtio.c b/drivers/spi/spi-virtio.c
index af2038a1498a..aba278cf849b 100644
--- a/drivers/spi/spi-virtio.c
+++ b/drivers/spi/spi-virtio.c
@@ -15,9 +15,6 @@
 #include <linux/virtio_ring.h>
 #include <linux/virtio_spi.h>
 
-#define VIRTIO_SPI_MODE_MASK \
-	(SPI_MODE_X_MASK | SPI_CS_HIGH | SPI_LSB_FIRST)
-
 struct virtio_spi_req {
 	struct completion completion;
 	const u8 *tx_buf;
@@ -141,6 +138,22 @@ static int virtio_spi_set_delays(struct spi_transfer_head *th,
 	return 0;
 }
 
+static u8 virtio_spi_translate_nbits(u8 spi_nbits)
+{
+	switch (spi_nbits) {
+	case SPI_NBITS_SINGLE:
+		return 1;
+	case SPI_NBITS_DUAL:
+		return 2;
+	case SPI_NBITS_QUAD:
+		return 4;
+	case SPI_NBITS_OCTAL:
+		return 8;
+	default:
+		return 0;
+	}
+}
+
 static int virtio_spi_transfer_one(struct spi_controller *ctrl,
 				   struct spi_device *spi,
 				   struct spi_transfer *xfer)
@@ -152,6 +165,7 @@ static int virtio_spi_transfer_one(struct spi_controller *ctrl,
 	struct scatterlist *sgs[4];
 	unsigned int outcnt = 0;
 	unsigned int incnt = 0;
+	u32 mode = 0;
 	int ret;
 
 	struct virtio_spi_req *spi_req __free(kfree) = kzalloc_obj(*spi_req);
@@ -164,24 +178,23 @@ static int virtio_spi_transfer_one(struct spi_controller *ctrl,
 	th->chip_select_id = spi_get_chipselect(spi, 0);
 	th->bits_per_word = xfer->bits_per_word;
 	th->cs_change = xfer->cs_change;
-	th->tx_nbits = xfer->tx_nbits;
-	th->rx_nbits = xfer->rx_nbits;
+	th->tx_nbits = virtio_spi_translate_nbits(xfer->tx_nbits);
+	th->rx_nbits = virtio_spi_translate_nbits(xfer->rx_nbits);
 	th->reserved[0] = 0;
 	th->reserved[1] = 0;
 	th->reserved[2] = 0;
 
-	static_assert(VIRTIO_SPI_CPHA == SPI_CPHA,
-		      "VIRTIO_SPI_CPHA must match SPI_CPHA");
-	static_assert(VIRTIO_SPI_CPOL == SPI_CPOL,
-		      "VIRTIO_SPI_CPOL must match SPI_CPOL");
-	static_assert(VIRTIO_SPI_CS_HIGH == SPI_CS_HIGH,
-		      "VIRTIO_SPI_CS_HIGH must match SPI_CS_HIGH");
-	static_assert(VIRTIO_SPI_MODE_LSB_FIRST == SPI_LSB_FIRST,
-		      "VIRTIO_SPI_MODE_LSB_FIRST must match SPI_LSB_FIRST");
-
-	th->mode = cpu_to_le32(spi->mode & VIRTIO_SPI_MODE_MASK);
+	if (spi->mode & SPI_CPHA)
+		mode |= VIRTIO_SPI_CPHA;
+	if (spi->mode & SPI_CPOL)
+		mode |= VIRTIO_SPI_CPOL;
+	if (spi->mode & SPI_CS_HIGH)
+		mode |= VIRTIO_SPI_CS_HIGH;
+	if (spi->mode & SPI_LSB_FIRST)
+		mode |= VIRTIO_SPI_MODE_LSB_FIRST;
 	if (spi->mode & SPI_LOOP)
-		th->mode |= cpu_to_le32(VIRTIO_SPI_MODE_LOOP);
+		mode |= VIRTIO_SPI_MODE_LOOP;
+	th->mode = cpu_to_le32(mode);
 
 	th->freq = cpu_to_le32(xfer->speed_hz);
 

-- 
2.56.1

