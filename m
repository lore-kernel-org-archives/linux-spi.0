Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.56.87.1
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797024027;
	b=oBcJ3CrdAr20dmmOngyTHXh+WyY6ApRtAUK9QEqSmHEqEEYVBRAW4SRxawW2x3FSJwHu
	 zAl5O+bPljJkPauIlyfcy4lkrwiGl5PyTy7zYkPp2DO8RvQtPIKJ1+lRO2W0M+tvQjgOS
	 KQ6DmZSHoc2RVIz4gYJ2VVECA8JnmtUhUifRFWySfJ/nWjylXqW5u7Vh1dALnpbs9l6SX
	 8RlHBPwYwlouVDU8rWWhdF4i3ytaHAPbydorbvPViqYgRmnL7iLdtr+44xfMqXqjjczB7
	 ib29ovp+miiFPoBo7BsOsDa9vbzAgnC1kua7QKbGqfYUHUtajX4vNYrW5jgjMoet8hQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797024027;
	h=DMARC-Filter:DKIM-Signature:Received:DKIM-Signature:Received:From:
	 Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-Source:X-Source-Args:
	 X-Source-Dir:X-SGantispam-id:X-AntiAbuse:AntiSpam-DLS:AntiSpam-DLSP:
	 AntiSpam-DLSRS:AntiSpam-TS:CFBL-Address:CFBL-Feedback-ID;
	bh=Tys7J7j+jd3tiinOH/Msr6BeQn2b86XgYJSqGCcYlQI=;
	b=xsXQ5nO9STTMcn3RqGSivFCdgD1Zf1QqY0Zy3mAT37qiQIJefwPQon+qeWKGr1fS2c5y
	 uQbE+nGkUp2g6VzvJqn+8yeEwnFcltyUIxU8SshBpks72iVoWD2AsBnyAkf9IKU2P6o9F
	 T6wf2jifrnf3sbzcNrJ6EDSYcSShY8MMLzVeU+NzPP/g9MpRrZ0QI0LA8jwl3yrAEH9iD
	 dlzEWQjUnwPBQ6alsNiYBlMrqmxLk1h08bUv5gvt9RIPPLSPsTFAwCq9obgEdwIcGNvgR
	 lC57XIhylFxZ0gSenwPVzw+aiyvznHoT5WD0mjCPWgKpJ9cPSflpucYz5Asc8IVEEng==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=valla.it;
	spf=pass smtp.mailfrom=valla.it;
	dkim=pass header.d=antispam.mailspamprotection.com header.i=@antispam.mailspamprotection.com header.a=rsa-sha256 header.s=default header.b=AE47YdCQ;
	dkim=pass header.d=valla.it header.i=@valla.it header.a=rsa-sha256 header.s=default header.b=WWNZ+47d;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.56.87.1
Received: from delivery.antispam.mailspamprotection.com (delivery.antispam.mailspamprotection.com [185.56.87.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0216606A32D
	for <linux-spi@vger.kernel.org>; Fri, 11 Dec 2026 21:20:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0216606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=valla.it
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=valla.it
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=antispam.mailspamprotection.com header.i=@antispam.mailspamprotection.com header.a=rsa-sha256 header.s=default header.b=AE47YdCQ;
	dkim=pass (1024-bit key, unprotected) header.d=valla.it header.i=@valla.it header.a=rsa-sha256 header.s=default header.b=WWNZ+47d
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=outgoing.instance-europe-west4-c9nw.prod.antispam.mailspamprotection.com; s=arckey; t=1797024026;
	 b=hdU9E57VAF2NchIRIfB4WB7IZiligSvFuVLrH2AtDzkdezW7rhPGK2Yj6ifg6u27UvuQeV2Jne
	  nyiMt0w++8KImK7wM+K5aXJIgJ0KOKr8jdHxzoNk/GIawaZpBXRnVWsb5H0k1p9fBU2WTnSNdz
	  ian/wgDqZfXAB0A8UgufYcFxSTUedl1OVnytkgmiqYKNbsA5H6t9kY+And788V1WUGY7am/gLJ
	  x1t0enb000eHoLC3o2zZ4anVjrfA23rTg/ZO1UaVAUF08N63UTQFGCBeopssKH09gHQVprJU8J
	  LXRfdugU0ISshepWojBF3om/0nXawEUuB8QUTwqYqyLcLg==;
ARC-Authentication-Results: i=1; outgoing.instance-europe-west4-c9nw.prod.antispam.mailspamprotection.com; smtp.remote-ip=35.214.173.214;
	iprev=pass (214.173.214.35.bc.googleusercontent.com) smtp.remote-ip=35.214.173.214;
	auth=pass (LOGIN) smtp.auth=esm19.siteground.biz;
	dkim=pass header.d=valla.it header.s=default header.a=rsa-sha256;
	arc=none
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed; d=outgoing.instance-europe-west4-c9nw.prod.antispam.mailspamprotection.com; s=arckey; t=1797024026;
	bh=K/+uXxYf+tTm11+m0CGzKK7GMwSCdzQ3Ab+IWqyeYXM=;
	h=Cc:To:In-Reply-To:References:Message-ID:Content-Transfer-Encoding:
	  Content-Type:MIME-Version:Subject:Date:From:DKIM-Signature:DKIM-Signature;
	b=IKcmHarUPZVt1XT7Nuc94loLJ+as9dzq5AYbSjVG2Z5bxTCNoQcRwV/7nkJhDOS+EdozVwNYj8
	  s2vwPurkL7PWf4Y2oXXqcgyEPdJM91wCK6jr97OjjyfiJouVwElJNHvkHpXIUq73waquMjk0YT
	  AK/deFT5OqLa7kRASoV71x17fTm0SRLSPblrepN6GBWn9uf2PXpoTa7dVLxi3IgvcvpOWc5KvH
	  dMasq6GUvx/9F5voYKiku/ALHXYJ1DRlO+7cDFbkvVP6fIc2Tdp3j8ky8Necarj7UQ84ApQ7Jw
	  383TJD5R22w1HuvZ7vv+lHv2BCyXxsEWiTIulwi9ItBruQ==;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=antispam.mailspamprotection.com; s=default; h=CFBL-Feedback-ID:CFBL-Address
	:Cc:To:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject
	:Date:From:Reply-To:List-Unsubscribe;
	bh=Tys7J7j+jd3tiinOH/Msr6BeQn2b86XgYJSqGCcYlQI=; b=AE47YdCQweq1aTzpQtCsYpPjgR
	9rJCvSbh6yHRVhVfte510rKSY20ISjs1oVRir18CQ94LiBrWjucWbj8Mg/0c/JCdGucKNw/si5vGN
	NyGazf9z90JSkMDfFX0zndnkH52GeAl0G2aRAc5bW3oy55ylGlgvMlepx9TS6/UiJtAY=;
Received: from 214.173.214.35.bc.googleusercontent.com ([35.214.173.214] helo=esm19.siteground.biz)
	by instance-europe-west4-c9nw.prod.antispam.mailspamprotection.com with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <francesco@valla.it>)
	id 1xc82N-00000006j1z-0P6G
	for linux-spi@vger.kernel.org;
	Fri, 11 Dec 2026 21:20:19 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=valla.it;
	s=default; h=Cc:To:Subject:Date:From:list-help:list-unsubscribe:
	list-subscribe:list-post:list-owner:list-archive;
	bh=Tys7J7j+jd3tiinOH/Msr6BeQn2b86XgYJSqGCcYlQI=; b=WWNZ+47d0D+Rv5Te+qpXJJbWl+
	DjjWQwBIO64SK8+nP8RMynUa+b0sko+Q/eS27sm+lCDTPvJ+EBNOveEIZ8nE9M6dJyU4IeY9ko+AB
	sD6+T8PvVk/CEhenPbxEkfPxiL8lCBvdiv8obxYI3n5OW6t0eL0ZIMj0YckyPhobkinU=;
Received: from [79.28.115.6] (port=62438 helo=[192.168.178.175])
	by esm19.siteground.biz with essmtpa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <francesco@valla.it>)
	id 1xc82J-00000000AG6-0BS6;
	Fri, 11 Dec 2026 21:20:15 +0000
From: Francesco Valla <francesco@valla.it>
Date: Fri, 11 Dec 2026 22:19:57 +0100
Subject: [PATCH 2/9] spi: virtio: mark virtio_device_id array as const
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
Message-Id: <20261211-b4-spi-virtio-cleanup-v1-2-5b7c0a4d6e0e@valla.it>
References: <20261211-b4-spi-virtio-cleanup-v1-0-5b7c0a4d6e0e@valla.it>
In-Reply-To: <20261211-b4-spi-virtio-cleanup-v1-0-5b7c0a4d6e0e@valla.it>
To: Mark Brown <broonie@kernel.org>
Cc: virtualization@lists.linux.dev, linux-spi@vger.kernel.org, 
 "Michael S. Tsirkin" <mst@redhat.com>, Francesco Valla <francesco@valla.it>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=706; i=francesco@valla.it;
 h=from:subject:message-id; bh=K/+uXxYf+tTm11+m0CGzKK7GMwSCdzQ3Ab+IWqyeYXM=;
 b=owGbwMvMwCX2aH1OUIzHTgbG02pJDNkymTwHhG+cuFiY+FP9+G/9+juZAQcnafPGzzqb8W2Zm
 pZsfLhdRykLgxgXg6yYIkvIuhv39sw1/5a2gfERzBxWJpAhDFycAjARjpeMDPvCXL4fyTfXTxaW
 EBLp8rU+nyC28SyPr/skRsnWoylLVzEyPF+se8zuqNg2vsl6mtXNPxTkVHpa7MPO6Wy+f0BpqoM
 bKwA=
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
X-SGantispam-id: 8e06237f7423962938ed5f8dabf0c74a
X-AntiAbuse: ID - 8e06237f7423962938ed5f8dabf0c74a
AntiSpam-DLS: false
AntiSpam-DLSP: 
AntiSpam-DLSRS: 
AntiSpam-TS: 1.0
CFBL-Address: feedback@antispam.mailspamprotection.com; report=arf
CFBL-Feedback-ID: 1xc82N-00000006j1z-0P6G-feedback@antispam.mailspamprotection.com
Authentication-Results: outgoing.instance-europe-west4-c9nw.prod.antispam.mailspamprotection.com;
	iprev=pass (214.173.214.35.bc.googleusercontent.com) smtp.remote-ip=35.214.173.214;
	auth=pass (LOGIN) smtp.auth=esm19.siteground.biz;
	dkim=pass header.d=valla.it header.s=default header.a=rsa-sha256;
	arc=none

The virtio_device_id array for the driver can be const as it is
never modified, mark it as such.

Signed-off-by: Francesco Valla <francesco@valla.it>
---
 drivers/spi/spi-virtio.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/spi/spi-virtio.c b/drivers/spi/spi-virtio.c
index aba278cf849b..84cca2ef6e73 100644
--- a/drivers/spi/spi-virtio.c
+++ b/drivers/spi/spi-virtio.c
@@ -415,7 +415,7 @@ static int virtio_spi_restore(struct virtio_device *vdev)
 	return ret;
 }
 
-static struct virtio_device_id virtio_spi_id_table[] = {
+static const struct virtio_device_id virtio_spi_id_table[] = {
 	{ VIRTIO_ID_SPI, VIRTIO_DEV_ANY_ID },
 	{}
 };

-- 
2.56.1

