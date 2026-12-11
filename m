Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.56.87.7
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797024029;
	b=eGmkiZGnXZC/T9JKx8Qe3gLku1MA5qF65EJ0X6ACVirNnA5ATL19odtirtCLuYBRfQN3
	 MLRaotdiPjKMvY+w1QJvqCYLK0OlIzHeEj7sKAUGKQeDYPYRHQLEAsxUh1zloWydAtoqN
	 hzYo69h2bH1wL0nd4782IHWFxX3VgJSGccMEWAthNVXwvZaFCCQZD1lPpysaN85lPBmjs
	 H2Fdz/1MjoFhLNJxk4v13Sf41VO14yq0sHselR2LAIHQnRexeSgdbTFh2wQEQvrGOB7NU
	 kGnoTq3ptSvs5UDcXfNbF9ooh0rkOmMAWAhXqn9OPyvbgV1Azm5esltw7Laj5jbiSAQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797024029;
	h=DMARC-Filter:DKIM-Signature:Received:DKIM-Signature:Received:From:
	 Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-Source:X-Source-Args:
	 X-Source-Dir:X-SGantispam-id:X-AntiAbuse:AntiSpam-DLS:AntiSpam-DLSP:
	 AntiSpam-DLSRS:AntiSpam-TS:CFBL-Address:CFBL-Feedback-ID;
	bh=dwFtbts6sT6UXhFXG2QvOZ+FBZ7/0F7tNRQ7CpSe1Z8=;
	b=3tW1Dwf7F7bIElfHUvOBaoAFHK+aBCr9b70gFpVQKmxRMzQttHuX2z6SEhMbuGt+nkqR
	 ydWZsHQjXYq/6+5kjaBOB6irZdCMqWr+cp7STbP5OIgncM+lRM5QRE08ZDrRdhBYGzhFs
	 iwD0OEthVgoGaDZQnE3rpm8XM37QznXu6FhfmBxa0oMSjS4nIADhRvUCGWCRvhxjwHuVs
	 K5hjoHikP+k4LNl7L4NJEqeUSXZHwWuzeywkGUBUlCGsFoIk6VI5aMowXHfZ+WS+b0JYU
	 OQ2SUO9OVfjBfWI1GNBiRVk+kwz8MAacAvXe6+8mr7SC6sIaCQBiz5HQTz9tu/2AxXQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=valla.it;
	spf=pass smtp.mailfrom=valla.it;
	dkim=pass header.d=antispam.mailspamprotection.com header.i=@antispam.mailspamprotection.com header.a=rsa-sha256 header.s=default header.b=PK7BPzae;
	dkim=pass header.d=valla.it header.i=@valla.it header.a=rsa-sha256 header.s=default header.b=owNXOFn5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.56.87.7
Received: from delivery.antispam.mailspamprotection.com (delivery.antispam.mailspamprotection.com [185.56.87.7])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 476F3606A682
	for <linux-spi@vger.kernel.org>; Fri, 11 Dec 2026 21:20:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 476F3606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=valla.it
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=valla.it
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=antispam.mailspamprotection.com header.i=@antispam.mailspamprotection.com header.a=rsa-sha256 header.s=default header.b=PK7BPzae;
	dkim=pass (1024-bit key, unprotected) header.d=valla.it header.i=@valla.it header.a=rsa-sha256 header.s=default header.b=owNXOFn5
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=outgoing.instance-europe-west4-dx93.prod.antispam.mailspamprotection.com; s=arckey; t=1797024028;
	 b=cyx72VmPeo9dSQrutM7jjWi9SMFNr9mGxqqSW8+n2ed7hFY/4pHXkwpa4HFOgpqB6zBKOxagsi
	  CE5ExVLGAK2M8m2nbNhLiGHC2mb/Q/YfKxCyrXtLT3gHC+4JITyardw1UtRHJACVVQ2hIyb383
	  W+AQw5CmgI6G0jglU9g74TDP4wn6f1PapDbOUsEvXDlEIO1eOaB5kUPHm/cVTj/HjG9Sebw/9a
	  M356MezvEtKm8pbU7MGZ+lWUsifswfHlmFQMw3MwyCQSyYYm351KQkLqwidsZbtZK2R927ebjM
	  S89D5B63sgBC/4Xn7cRZ6NrS2whV7ijHDcrQ9o11zu5ziw==;
ARC-Authentication-Results: i=1; outgoing.instance-europe-west4-dx93.prod.antispam.mailspamprotection.com; smtp.remote-ip=35.214.173.214;
	iprev=pass (214.173.214.35.bc.googleusercontent.com) smtp.remote-ip=35.214.173.214;
	auth=pass (LOGIN) smtp.auth=esm19.siteground.biz;
	dkim=pass header.d=valla.it header.s=default header.a=rsa-sha256;
	arc=none
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed; d=outgoing.instance-europe-west4-dx93.prod.antispam.mailspamprotection.com; s=arckey; t=1797024028;
	bh=esS2/EqCKaxWHgZlNfNCOVmqTmg4FGbNwqDTwYKCrYY=;
	h=Cc:To:In-Reply-To:References:Message-ID:Content-Transfer-Encoding:
	  Content-Type:MIME-Version:Subject:Date:From:DKIM-Signature:DKIM-Signature;
	b=LuBpto5toNffj/MjrYs/2IGrztzRpUKzwad5GKWWf6PCH5jncJOGeUh2STqrrIJ1sr04MI4Y0P
	  LwY8DxglRn+OXRmZupVub74XVE53FPGKBm/Kg8fWAy+q8cdCOYelDdZHldL9pTsUCKa1cy7br+
	  M2X9NRr32jOxQ8BGZ5RDDbPezfShNK2O8zgfmz5OVXlnWLbDzW16WxrQrGaUgebp5P1aWGc7QP
	  05qFgOLtMPxi0DvX1dirdvYmtiFRnS7bS3IuUdHsfDiEWpmI6bWxm2asI/dpdvp8O2D6cA1kS8
	  O5RSk8/00V9ecoqa4Pg6zfnVg7XwdBE5MebqFWBXYjxeJw==;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=antispam.mailspamprotection.com; s=default; h=CFBL-Feedback-ID:CFBL-Address
	:Cc:To:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject
	:Date:From:Reply-To:List-Unsubscribe;
	bh=dwFtbts6sT6UXhFXG2QvOZ+FBZ7/0F7tNRQ7CpSe1Z8=; b=PK7BPzaeZ98JUxkM/GfvKDcfZW
	wXHp49phDCO3oFidiT9/8mHqvboqo+ulYw98Awvs31S6nF3V+fbLNZMR4rKcPfeHnuY1KsZIWdmuW
	GVQUtwz1SZa/0R4rRN0/Au1GAdJUMsO/+vGdmEz1TpRT+HVhicBsQJimfiQ2QIocm1Os=;
Received: from 214.173.214.35.bc.googleusercontent.com ([35.214.173.214] helo=esm19.siteground.biz)
	by instance-europe-west4-dx93.prod.antispam.mailspamprotection.com with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <francesco@valla.it>)
	id 1xc82O-0000000553Q-0XoC
	for linux-spi@vger.kernel.org;
	Fri, 11 Dec 2026 21:20:20 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=valla.it;
	s=default; h=Cc:To:Subject:Date:From:list-help:list-unsubscribe:
	list-subscribe:list-post:list-owner:list-archive;
	bh=dwFtbts6sT6UXhFXG2QvOZ+FBZ7/0F7tNRQ7CpSe1Z8=; b=owNXOFn5GpMPcZs+MZtsuy0ZdF
	QVzvFZy/5AGp7XaLr8PVCviOx0l/TC953DkyLDL6bUD4umIFlJfZ6qBkffHkJ2GkmTsSxgwcYJq3N
	3g6VBg27bshbr5ZCWFnwyXz1gkeRT/1HRRL1WieYSOlPY7fhHyIi6LaKM54f3s669INI=;
Received: from [79.28.115.6] (port=62438 helo=[192.168.178.175])
	by esm19.siteground.biz with essmtpa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <francesco@valla.it>)
	id 1xc82K-00000000AG6-0JXZ;
	Fri, 11 Dec 2026 21:20:16 +0000
From: Francesco Valla <francesco@valla.it>
Date: Fri, 11 Dec 2026 22:20:00 +0100
Subject: [PATCH 5/9] spi: virtio: convert to cread_le accessors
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
Message-Id: <20261211-b4-spi-virtio-cleanup-v1-5-5b7c0a4d6e0e@valla.it>
References: <20261211-b4-spi-virtio-cleanup-v1-0-5b7c0a4d6e0e@valla.it>
In-Reply-To: <20261211-b4-spi-virtio-cleanup-v1-0-5b7c0a4d6e0e@valla.it>
To: Mark Brown <broonie@kernel.org>
Cc: virtualization@lists.linux.dev, linux-spi@vger.kernel.org, 
 "Michael S. Tsirkin" <mst@redhat.com>, Francesco Valla <francesco@valla.it>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=3309; i=francesco@valla.it;
 h=from:subject:message-id; bh=esS2/EqCKaxWHgZlNfNCOVmqTmg4FGbNwqDTwYKCrYY=;
 b=owGbwMvMwCX2aH1OUIzHTgbG02pJDNkymbyJNTpNCX9Y1WrnWCzKVnNyv7/Kkm/v1+PNnvEF/
 zZxbWjrKGVhEONikBVTZAlZd+Penrnm39I2MD6CmcPKBDKEgYtTACYyYw8jw8u8017u2Zk/OeMY
 rsSkvHM6unN9ZPqD6YL7jzVca9mdv43hv9O6oFlTn//QsWfJvC2QL73yyUXnGVscfXcLznHt8du
 swA8A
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
X-SGantispam-id: e499af395e0deebf2cac24fe5da76073
X-AntiAbuse: ID - e499af395e0deebf2cac24fe5da76073
AntiSpam-DLS: false
AntiSpam-DLSP: 
AntiSpam-DLSRS: 
AntiSpam-TS: 1.0
CFBL-Address: feedback@antispam.mailspamprotection.com; report=arf
CFBL-Feedback-ID: 1xc82O-0000000553Q-0XoC-feedback@antispam.mailspamprotection.com
Authentication-Results: outgoing.instance-europe-west4-dx93.prod.antispam.mailspamprotection.com;
	iprev=pass (214.173.214.35.bc.googleusercontent.com) smtp.remote-ip=35.214.173.214;
	auth=pass (LOGIN) smtp.auth=esm19.siteground.biz;
	dkim=pass header.d=valla.it header.s=default header.a=rsa-sha256;
	arc=none

All members of the spi-virtio config space are defined as little endian
only in the virtio specification, use the virtio_cread_le accessor for
them.

Signed-off-by: Francesco Valla <francesco@valla.it>
---
 drivers/spi/spi-virtio.c | 32 ++++++++++++++------------------
 1 file changed, 14 insertions(+), 18 deletions(-)

diff --git a/drivers/spi/spi-virtio.c b/drivers/spi/spi-virtio.c
index bd41a7d23976..18c01f51cf43 100644
--- a/drivers/spi/spi-virtio.c
+++ b/drivers/spi/spi-virtio.c
@@ -18,7 +18,6 @@
 #include <linux/scatterlist.h>
 #include <linux/slab.h>
 #include <linux/spi/spi.h>
-#include <linux/stddef.h>
 #include <linux/types.h>
 #include <linux/virtio.h>
 #include <linux/virtio_config.h>
@@ -276,14 +275,13 @@ static void virtio_spi_read_config(struct virtio_device *vdev)
 	u8 tx_nbits_supported;
 	u8 rx_nbits_supported;
 
-	cs_max_number = virtio_cread8(vdev, offsetof(struct virtio_spi_config,
-						     cs_max_number));
+	virtio_cread_le(vdev, struct virtio_spi_config, cs_max_number,
+			&cs_max_number);
 	ctrl->num_chipselect = cs_max_number;
 
 	/* Set the mode bits which are understood by this driver */
-	mode_func_supported =
-		virtio_cread32(vdev, offsetof(struct virtio_spi_config,
-					      mode_func_supported));
+	virtio_cread_le(vdev, struct virtio_spi_config, mode_func_supported,
+			&mode_func_supported);
 	ctrl->mode_bits = 0;
 	if (mode_func_supported & VIRTIO_SPI_MF_SUPPORT_CS_HIGH)
 		ctrl->mode_bits |= SPI_CS_HIGH;
@@ -295,18 +293,18 @@ static void virtio_spi_read_config(struct virtio_device *vdev)
 		ctrl->mode_bits |= SPI_LSB_FIRST;
 	if (mode_func_supported & VIRTIO_SPI_MF_SUPPORT_LOOPBACK)
 		ctrl->mode_bits |= SPI_LOOP;
-	tx_nbits_supported =
-		virtio_cread8(vdev, offsetof(struct virtio_spi_config,
-					     tx_nbits_supported));
+
+	virtio_cread_le(vdev, struct virtio_spi_config, tx_nbits_supported,
+			&tx_nbits_supported);
 	if (tx_nbits_supported & VIRTIO_SPI_RX_TX_SUPPORT_DUAL)
 		ctrl->mode_bits |= SPI_TX_DUAL;
 	if (tx_nbits_supported & VIRTIO_SPI_RX_TX_SUPPORT_QUAD)
 		ctrl->mode_bits |= SPI_TX_QUAD;
 	if (tx_nbits_supported & VIRTIO_SPI_RX_TX_SUPPORT_OCTAL)
 		ctrl->mode_bits |= SPI_TX_OCTAL;
-	rx_nbits_supported =
-		virtio_cread8(vdev, offsetof(struct virtio_spi_config,
-					     rx_nbits_supported));
+
+	virtio_cread_le(vdev, struct virtio_spi_config, rx_nbits_supported,
+			&rx_nbits_supported);
 	if (rx_nbits_supported & VIRTIO_SPI_RX_TX_SUPPORT_DUAL)
 		ctrl->mode_bits |= SPI_RX_DUAL;
 	if (rx_nbits_supported & VIRTIO_SPI_RX_TX_SUPPORT_QUAD)
@@ -314,13 +312,11 @@ static void virtio_spi_read_config(struct virtio_device *vdev)
 	if (rx_nbits_supported & VIRTIO_SPI_RX_TX_SUPPORT_OCTAL)
 		ctrl->mode_bits |= SPI_RX_OCTAL;
 
-	ctrl->bits_per_word_mask =
-		virtio_cread32(vdev, offsetof(struct virtio_spi_config,
-					      bits_per_word_mask));
+	virtio_cread_le(vdev, struct virtio_spi_config, bits_per_word_mask,
+			&ctrl->bits_per_word_mask);
 
-	ctrl->max_speed_hz =
-		virtio_cread32(vdev, offsetof(struct virtio_spi_config,
-					      max_freq_hz));
+	virtio_cread_le(vdev, struct virtio_spi_config, max_freq_hz,
+			&ctrl->max_speed_hz);
 }
 
 static int virtio_spi_find_vqs(struct virtio_spi_priv *priv)

-- 
2.56.1

