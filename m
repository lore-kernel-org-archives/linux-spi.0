Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.56.87.0
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797032070;
	b=vUrmo2kmARGZaXBBAH66tpT9Iytmp+T3y52NyvMT9qobW938k3jmMm8j67X2DNkH3MZX
	 KXUAcQvlH4BBn2ao7JEa96yUWJJ7LEAUurk1Kb5uTiUGZTokmDLsKlj0Lb4L5Z+mhXi3y
	 fokpOXgw12wxGAnvHaEVVe1u1/5oYndVEuqkq/i+TUmbSIu0kU2pBNEOLJJJw/nEnpqVJ
	 6na4OkFNuuHL2QkUkLg93dRHmodKCr5j68DXhJBdCdTIuzv0RIV2s+yJQYDawqfHMcggh
	 4LMhjVWvAjjWUHw7tFrf0X8BXZ22Id4X022g058H2yr8/h13AzihJ9xZauQi34iJyDg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797032070;
	h=DMARC-Filter:DKIM-Signature:Received:DKIM-Signature:Received:From:
	 Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-Source:X-Source-Args:
	 X-Source-Dir:X-SGantispam-id:X-AntiAbuse:AntiSpam-DLS:AntiSpam-DLSP:
	 AntiSpam-DLSRS:AntiSpam-TS:CFBL-Address:CFBL-Feedback-ID;
	bh=00FxzjgyYewsH0dHrar1yLbxnpxf8mWfhJr0nUu1T8U=;
	b=iS2AFGC4MUrcAPAGBmcvfquxBRPanfq5F0bE/XCzBFLC0Ug7M54PNebBQgNODn4ep7Zy
	 AIy29xk08CThzbMyirIkUWZ2lIv1w0Od2kR2nLuaVij70j1qLCIBJjnl5sSxF+yHHtTRP
	 GS+HqbZhYYeV7BTLy68a69sFMx5S4InRhaQ2jvyNqbGZBYK/lZ7HjD+4Bh6unW9BWTMm9
	 u85npaKcP39tEliMGNCiK7+ZPwV2m+5CTxIVO0+WQjohzUbG4KUzfWq2nGfXwjNKkzRkO
	 bPYVS6/2q4C5rIrAQCYloVyCRnWdPNjN9AgnG5MVuxrHzxSv09zd5TdiPiDOkYcRJvQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=valla.it;
	spf=pass smtp.mailfrom=valla.it;
	dkim=pass header.d=antispam.mailspamprotection.com header.i=@antispam.mailspamprotection.com header.a=rsa-sha256 header.s=default header.b=12IsT4WG;
	dkim=pass header.d=valla.it header.i=@valla.it header.a=rsa-sha256 header.s=default header.b=nmSsZaN8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.56.87.0
Received: from delivery.antispam.mailspamprotection.com (delivery.antispam.mailspamprotection.com [185.56.87.0])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2298E606A32D
	for <linux-spi@vger.kernel.org>; Fri, 11 Dec 2026 23:34:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2298E606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=valla.it
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=valla.it
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=antispam.mailspamprotection.com header.i=@antispam.mailspamprotection.com header.a=rsa-sha256 header.s=default header.b=12IsT4WG;
	dkim=pass (1024-bit key, unprotected) header.d=valla.it header.i=@valla.it header.a=rsa-sha256 header.s=default header.b=nmSsZaN8
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=outgoing.instance-europe-west4-4zq2.prod.antispam.mailspamprotection.com; s=arckey; t=1797032070;
	 b=Rah69LD0Y5NU6RM2/OCxA+nAh+IP+snteNzMdn8ZHGF8DizVeb6wjuRiM/sw4O/r0qzs8GzRIC
	  m0CU9iqFf320CULbpv9sGJ9YxbAMSERv22SkLohaDT1wy6O2A1z2/Zm5x1RCZ9ydSeLcyivt9Y
	  K8FZw46fXMhARwB1AFhjbVpMsC0VCM/BiicKEVAar9T7XVh2Ba8/fl9pQ/Iwga1M2mU5GfSTto
	  UigS8TpHAI/FtnLb1Tw72I+YHW/X001+Vnje9Bq6D1SPR2PEXdKWb5cmdU94DPKZQyTiIqxlk5
	  +wXdNXc4yuyEFofKCn0QH+EvfToQvH8fY85vLRqh/E+VGA==;
ARC-Authentication-Results: i=1; outgoing.instance-europe-west4-4zq2.prod.antispam.mailspamprotection.com; smtp.remote-ip=35.214.173.214;
	iprev=pass (214.173.214.35.bc.googleusercontent.com) smtp.remote-ip=35.214.173.214;
	auth=pass (LOGIN) smtp.auth=esm19.siteground.biz;
	dkim=pass header.d=valla.it header.s=default header.a=rsa-sha256;
	arc=none
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed; d=outgoing.instance-europe-west4-4zq2.prod.antispam.mailspamprotection.com; s=arckey; t=1797032070;
	bh=AM5sz0pHJY/zTxEzhn+LX0abOG9ZxkviHBWqnh1wOek=;
	h=Cc:To:In-Reply-To:References:Message-ID:Content-Transfer-Encoding:
	  Content-Type:MIME-Version:Subject:Date:From:DKIM-Signature:DKIM-Signature;
	b=LOcZysRBD71diMr8MVell29H0KFrdP50A7RztyHJzn5OAqm/cy29kXqqPrbCBPvpxTODRmoN2f
	  XMF5Nv9hElUMLnxSFAlj/w2AqPy8eAHsRccj1Mha/O5NO0nwjL0TcEZTc52ued1tzyyHuhpHDt
	  s/hXPCRjZKzwrAgf8QvWE9LTANo+lcLQT78Ci3XMn0Ifuf+cbVDLwXeNsQjB2vP0DOjgES8AUU
	  /dvI0g39l+WCYzpAvhSQhC9iqTtIHsRH/T5qsCNPJcfXi7/qtgNTANR8r9eXztqngSlaoB2rkN
	  ek6dT3lQIyHF6YuafWIwir6zjbVuVG9uCdpCIpT8oZ3LHQ==;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=antispam.mailspamprotection.com; s=default; h=CFBL-Feedback-ID:CFBL-Address
	:Cc:To:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject
	:Date:From:Reply-To:List-Unsubscribe;
	bh=00FxzjgyYewsH0dHrar1yLbxnpxf8mWfhJr0nUu1T8U=; b=12IsT4WGoAys1DszyUG/Unz+LW
	SDaW2qHiMAVkJOzXiiAIx/HEQGWVpgruFayOrZ54cLi5zXpHeOYofLWvEla6l91N/l2HsnH244/wK
	FkEOLVzYNoH5Al4cbCYJisvXT7zJzmUHPqzwZwSE+lwfrlafme/FbyRFIwPUmCFoPLEg=;
Received: from 214.173.214.35.bc.googleusercontent.com ([35.214.173.214] helo=esm19.siteground.biz)
	by instance-europe-west4-4zq2.prod.antispam.mailspamprotection.com with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <francesco@valla.it>)
	id 1xcA8C-00000007I1N-07ZU
	for linux-spi@vger.kernel.org;
	Fri, 11 Dec 2026 23:34:28 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=valla.it;
	s=default; h=Cc:To:Subject:Date:From:list-help:list-unsubscribe:
	list-subscribe:list-post:list-owner:list-archive;
	bh=00FxzjgyYewsH0dHrar1yLbxnpxf8mWfhJr0nUu1T8U=; b=nmSsZaN85zT8ywoYBOjOcXDNsF
	b8x1QoLVP9AZID6q2I4KbXdW3joW/kMswUBpbJW16Ag5kmDdKezzYXCWAViQ0xpOP41QIcaawO9hd
	mnBWYSesQ0h1B2IVqRYlH1dcSYByhZlVuXlX6oCnmEdUmog04hgAky1j16tysHVThjHM=;
Received: from [79.28.115.6] (port=65129 helo=[192.168.178.175])
	by esm19.siteground.biz with essmtpa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <francesco@valla.it>)
	id 1xcA88-000000001nt-0S20;
	Fri, 11 Dec 2026 23:34:24 +0000
From: Francesco Valla <francesco@valla.it>
Date: Sat, 12 Dec 2026 00:34:03 +0100
Subject: [PATCH v2 5/9] spi: virtio: convert to cread_le accessors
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
Message-Id: <20261212-b4-spi-virtio-cleanup-v2-5-4c0cf8ad5a94@valla.it>
References: <20261212-b4-spi-virtio-cleanup-v2-0-4c0cf8ad5a94@valla.it>
In-Reply-To: <20261212-b4-spi-virtio-cleanup-v2-0-4c0cf8ad5a94@valla.it>
To: Mark Brown <broonie@kernel.org>
Cc: virtualization@lists.linux.dev, linux-spi@vger.kernel.org, 
 "Michael S. Tsirkin" <mst@redhat.com>, Francesco Valla <francesco@valla.it>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=3309; i=francesco@valla.it;
 h=from:subject:message-id; bh=AM5sz0pHJY/zTxEzhn+LX0abOG9ZxkviHBWqnh1wOek=;
 b=owGbwMvMwCX2aH1OUIzHTgbG02pJDNkyHVVnhZtfqKsetFz3Wc4z8HvL51cTSryb9oQ4H1i05
 9S1NzxmHaUsDGJcDLJiiiwh627c2zPX/FvaBsZHMHNYmUCGMHBxCsBEHixi+O9s2eHk59Oouo57
 aa2JZsvDa8ekCv+klxiFLtf4xvH+RDjDX7GFGudi3VP/+51szpR0Wmty94P3zRezf63I6ej4rmq
 /lw8A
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
X-SGantispam-id: d6ee184e38f306c06a4016d22356f0ed
X-AntiAbuse: ID - d6ee184e38f306c06a4016d22356f0ed
AntiSpam-DLS: false
AntiSpam-DLSP: 
AntiSpam-DLSRS: 
AntiSpam-TS: 1.0
CFBL-Address: feedback@antispam.mailspamprotection.com; report=arf
CFBL-Feedback-ID: 1xcA8C-00000007I1N-07ZU-feedback@antispam.mailspamprotection.com
Authentication-Results: outgoing.instance-europe-west4-4zq2.prod.antispam.mailspamprotection.com;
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
index 6c2315205c85..8a2e5192b3ca 100644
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
@@ -279,14 +278,13 @@ static void virtio_spi_read_config(struct virtio_device *vdev)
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
@@ -298,18 +296,18 @@ static void virtio_spi_read_config(struct virtio_device *vdev)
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
@@ -317,13 +315,11 @@ static void virtio_spi_read_config(struct virtio_device *vdev)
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

