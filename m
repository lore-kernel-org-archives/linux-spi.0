Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.56.87.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795984360;
	b=1q7R+TrjVzHw8ZysbvdCtlHBCKckbnDhKsfUFLOOl1/TqU77DoPNg2WCmkpadJyeclr7
	 yYVyWaVPpKEiB0Jt10b/0RlEJmZFNOg3Agk0iwFjN/xXa0+s2lpCpz0zF5EBEDj5nJpVf
	 B+8SOSA/5jFr3wQsk+ApMmC+KUPzGN53DIumlqyRQqxq9HnSU/kGOiqUrlTqgnPywo3ht
	 2ErrQTDxRWUAIXruCSIaw4xMxGmd5u6Erk0+QFiE+JdTpbMDVoLvo1JeVRRUFErZ9n00Z
	 q3opRF52lGT27rpSROG+6BfdoVpLXvdTn3eBlmyKRJWuzlTr8EjYX1pGp/ogvIJa6Fw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795984360;
	h=DMARC-Filter:DKIM-Signature:Received:DKIM-Signature:Received:From:
	 Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-Source:X-Source-Args:
	 X-Source-Dir:X-SGantispam-id:X-AntiAbuse:AntiSpam-DLS:AntiSpam-DLSP:
	 AntiSpam-DLSRS:AntiSpam-TS:CFBL-Address:CFBL-Feedback-ID;
	bh=gE0sc/ZC6oBeqeLcOKSDN3IJsO35Y9Sp7sEVzRZ9XnQ=;
	b=BtuiHK0MUsS/uD5nXk10ZB3WAKDmHbiY+mpGeJMvhyCb9feG8YAY4ds5vYIsWePE4un4
	 jNcdOtbLFtey86DhOBffQWv1q2bsN+OsXxkCYIta4PU0z8OULWvQhcBFvILRPw7iwQAW2
	 uW5v7yb4dveww2j8guI3+q2trBkC1xEFUCnXW1MuzKO8VPguQZVT9Zo8JkCiPttmpfIU6
	 2SpjrWTeT8EW/C47mTQzWr1+0x84jn9Pv2UFOupQ3twmP6Nyfej9/8gln45pQBQmTMp+f
	 RB/4a9uJo1HX1vJy2HDuTmydwwuVVIHpkQdt9qAF0Lwv0h5F1PpjkKhBVQKEL/0SiKA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=valla.it;
	spf=pass smtp.mailfrom=valla.it;
	dkim=pass header.d=antispam.mailspamprotection.com header.i=@antispam.mailspamprotection.com header.a=rsa-sha256 header.s=default header.b=F0n4EK1C;
	dkim=pass header.d=valla.it header.i=@valla.it header.a=rsa-sha256 header.s=default header.b=REZRrjkC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.56.87.13
Received: from delivery.antispam.mailspamprotection.com (delivery.antispam.mailspamprotection.com [185.56.87.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EABD606A31C;
	Sun, 29 Nov 2026 20:32:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3EABD606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=valla.it
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=valla.it
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=antispam.mailspamprotection.com header.i=@antispam.mailspamprotection.com header.a=rsa-sha256 header.s=default header.b=F0n4EK1C;
	dkim=pass (1024-bit key, unprotected) header.d=valla.it header.i=@valla.it header.a=rsa-sha256 header.s=default header.b=REZRrjkC
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=outgoing.instance-europe-west4-c9nw.prod.antispam.mailspamprotection.com; s=arckey; t=1795984359;
	 b=Gve0znUHC5FgHqEEYhVv6H1uVxSDiS7S+lFf98AUpkXa+V2asFZKerPnd9VlMcJ+KKfSRzb46I
	  zFSFR0UiAKrGm2lad5UdIb228AhXUWtJQP2PqoDoFLzhWKl5Mcnt9+Gj9dT70Ok9PClMISPH27
	  Ojgtbw1YhM09UQ2otsw8k7YBBfmGhawYrT/Vz+6xa0IcNXrUAxd8KoszYOE4RFCJ8mFHmIlTDh
	  uu/gjcqzzP9kEqN5JumyrbvGYJ6LLYNXMLxhyi5BNWTxL3xVDQ6aX7qAYvVW8IT+24fHibm1Ov
	  HFp2qLOielBuh5KAXfi6Qlt4hpSM2G3b9HGHx+pXvEQP9g==;
ARC-Authentication-Results: i=1; outgoing.instance-europe-west4-c9nw.prod.antispam.mailspamprotection.com; smtp.remote-ip=35.214.173.214;
	iprev=pass (214.173.214.35.bc.googleusercontent.com) smtp.remote-ip=35.214.173.214;
	auth=pass (LOGIN) smtp.auth=esm19.siteground.biz;
	dkim=pass header.d=valla.it header.s=default header.a=rsa-sha256;
	arc=none
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed; d=outgoing.instance-europe-west4-c9nw.prod.antispam.mailspamprotection.com; s=arckey; t=1795984359;
	bh=DtXle6oxISim079hmgTRHz6v96zb4iP6+YFEKPknpWY=;
	h=Cc:To:Message-ID:Content-Transfer-Encoding:Content-Type:MIME-Version:
	  Subject:Date:From:DKIM-Signature:DKIM-Signature;
	b=WP+D68UFySWzIPD1wKjKY9vQuVb8cg96PyZ8TpiNRioouI1maKjKOsIKvK8h7y6bjrS25ZSkKW
	  k+KbmQZQDeyVOlrtgtdHPpTCPoc3/AhU/5sWJVahphaSkP78lkqNWK3NgaAeV7//hTpdyx38KV
	  IrbtyzFD9G4uANSNW9kxeiArkO9hisvdugrhxO8KlwbW23bjgzpEVKnsrmt/k2JPaw05CycXso
	  8wmMZNr9VxoSs/cGaVnzH8rfWnUfbAa4MjLtigxhlK41HI6tX9UpIX+rbn8qalLuNDdXc0yoCJ
	  9092eCMXdxY6HBbmsBo+Ijo7quxJioqDUqSmGUONemXT1g==;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=antispam.mailspamprotection.com; s=default; h=CFBL-Feedback-ID:CFBL-Address
	:Cc:To:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject
	:Date:From:Reply-To:List-Unsubscribe;
	bh=gE0sc/ZC6oBeqeLcOKSDN3IJsO35Y9Sp7sEVzRZ9XnQ=; b=F0n4EK1C+CurImhBfwTDMukNEr
	H9v0nuXmzn7Pi3BRsngf7r5EkqEbd9jIEoUhosBVG6gzcczZP5wzsDRGLRsehnG73T+LsibyYrAEZ
	adgCEEyQ2+FVV9dSl7dadPMhJ0PjXdZlirjgyWXQohScmw4+LSvXnti1ut2TFr0aX76I=;
Received: from 214.173.214.35.bc.googleusercontent.com ([35.214.173.214] helo=esm19.siteground.biz)
	by instance-europe-west4-c9nw.prod.antispam.mailspamprotection.com with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.2)
	(envelope-from <francesco@valla.it>)
	id 1xXlZX-0000000Fo6Y-0c9h;
	Sun, 29 Nov 2026 20:32:31 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=valla.it;
	s=default; h=Cc:To:Subject:Date:From:list-help:list-unsubscribe:
	list-subscribe:list-post:list-owner:list-archive;
	bh=gE0sc/ZC6oBeqeLcOKSDN3IJsO35Y9Sp7sEVzRZ9XnQ=; b=REZRrjkCneTVy7s9C38/ggf4hs
	MA1G7apTWRaxDioXHcHUZkb/6tjh9hCtlFn8UV6FX4R4MBO/N7Kdl0UGVUkr4H2rffjCK+xem3K3a
	K6IyvAvRVsReZp6v4rnTSoQxmdw66XqIVs5zA1sEC5A92NNIO2IPxA5vM/GD3YlTw1y8=;
Received: from [79.28.115.6] (port=61315 helo=[192.168.178.175])
	by esm19.siteground.biz with essmtpa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.2)
	(envelope-from <francesco@valla.it>)
	id 1xXlZS-000000002q8-3I4C;
	Sun, 29 Nov 2026 20:32:26 +0000
From: Francesco Valla <francesco@valla.it>
Date: Sun, 29 Nov 2026 21:32:16 +0100
Subject: [PATCH] spi: virtio: fix mode bits propagation from device to
 driver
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
Message-Id: <20261129-spi-virtio-modebits-fix-v1-1-0a406aff25f7@valla.it>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXM0QqCQBCF4VeRuW7AWVOpV4kucp30BLmys0kgv
 nurXX4Hzr+SaYQaXYuVoi4whClDTgX58TENyuizyZWuEXEXthm8ICYEfodeOyTjJ74spW+rc13
 V0rSU33PUPB/l2/1v+3Qv9WnP0bb9AOuG1Ct7AAAA
X-Change-ID: 20261129-spi-virtio-modebits-fix-10c734535167
To: Mark Brown <broonie@kernel.org>
Cc: virtualization@lists.linux.dev, linux-spi@vger.kernel.org, 
 stable@vger.kernel.org, Francesco Valla <francesco@valla.it>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2187; i=francesco@valla.it;
 h=from:subject:message-id; bh=DtXle6oxISim079hmgTRHz6v96zb4iP6+YFEKPknpWY=;
 b=kA0DAAoW4q9sUlxIuQAByyZiAGsMi9qiJvvTNLq/fFfas5wIALR08olCZd7Ovt1S4eaNnuhbz
 Ih1BAAWCgAdFiEEVK7Y3rydN/ZmsAHi4q9sUlxIuQAFAmsMi9oACgkQ4q9sUlxIuQCF9AEAy3mI
 8B3zWhvrvPskJ3HSCEmOMC9iRqLidTr/HQXLSvwA+wXEj12T6XgTHetLYNiqmk+MtYVXY7lcqo5
 3cfuZv+sO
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
X-SGantispam-id: a260c73142df331fcb77fb4c815fbbc5
X-AntiAbuse: ID - a260c73142df331fcb77fb4c815fbbc5
AntiSpam-DLS: false
AntiSpam-DLSP: 
AntiSpam-DLSRS: 
AntiSpam-TS: 1.0
CFBL-Address: feedback@antispam.mailspamprotection.com; report=arf
CFBL-Feedback-ID: 1xXlZX-0000000Fo6Y-0c9h-feedback@antispam.mailspamprotection.com
Authentication-Results: outgoing.instance-europe-west4-c9nw.prod.antispam.mailspamprotection.com;
	iprev=pass (214.173.214.35.bc.googleusercontent.com) smtp.remote-ip=35.214.173.214;
	auth=pass (LOGIN) smtp.auth=esm19.siteground.biz;
	dkim=pass header.d=valla.it header.s=default header.a=rsa-sha256;
	arc=none

The initial value of the device's mode_bits is set with an incorrect
mask, because VIRTIO_SPI_CS_HIGH and VIRTIO_SPI_MODE_LSB_FIRST are not
meant for the propagation of device capabilities but for transfers.
This has the effect of:

  - setting SPI_CS_HIGH when the device advertises support for CPOL=0;
  - setting SPI_LSB_FIRST when the device advertises support for CPOL=1;
  - completely ignoring the CS_HIGH support advertised by the device.

Use the correct VIRTIO_SPI_MF_ macros instead.

While at it, use the correct macros also for the mode_bits assignments
that follow, selecting the ones from the spi namespace (no functional
change there, since their value is the same as the corresponding ones
from the virtio namespace).

Fixes: f98cabe3f6cf ("SPI: Add virtio SPI driver")
Cc: stable@vger.kernel.org
Signed-off-by: Francesco Valla <francesco@valla.it>
---
 drivers/spi/spi-virtio.c | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/drivers/spi/spi-virtio.c b/drivers/spi/spi-virtio.c
index 2eeb79ff5aa2..66edc4dae02a 100644
--- a/drivers/spi/spi-virtio.c
+++ b/drivers/spi/spi-virtio.c
@@ -265,12 +265,13 @@ static void virtio_spi_read_config(struct virtio_device *vdev)
 	mode_func_supported =
 		virtio_cread32(vdev, offsetof(struct virtio_spi_config,
 					      mode_func_supported));
-	ctrl->mode_bits = mode_func_supported &
-			  (VIRTIO_SPI_CS_HIGH | VIRTIO_SPI_MODE_LSB_FIRST);
+	ctrl->mode_bits = 0;
+	if (mode_func_supported & VIRTIO_SPI_MF_SUPPORT_CS_HIGH)
+		ctrl->mode_bits |= SPI_CS_HIGH;
 	if (mode_func_supported & VIRTIO_SPI_MF_SUPPORT_CPHA_1)
-		ctrl->mode_bits |= VIRTIO_SPI_CPHA;
+		ctrl->mode_bits |= SPI_CPHA;
 	if (mode_func_supported & VIRTIO_SPI_MF_SUPPORT_CPOL_1)
-		ctrl->mode_bits |= VIRTIO_SPI_CPOL;
+		ctrl->mode_bits |= SPI_CPOL;
 	if (mode_func_supported & VIRTIO_SPI_MF_SUPPORT_LSB_FIRST)
 		ctrl->mode_bits |= SPI_LSB_FIRST;
 	if (mode_func_supported & VIRTIO_SPI_MF_SUPPORT_LOOPBACK)

---
base-commit: ca20d5a011d35fc25e328fe31ac47f7aae557c5a
change-id: 20261129-spi-virtio-modebits-fix-10c734535167

Best regards,
--  
Francesco Valla <francesco@valla.it>

