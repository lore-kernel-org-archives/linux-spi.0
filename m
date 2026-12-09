Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796798764;
	b=SgDMH8rqwB4BaTCwDV3AdZn4fuMffETJt+vwCr30LT2F6hFfSfrTn0W4RCi8h4t71P7O
	 YqxTRPiaFYrBVvZaKJ13xbsL2EkfTTZApmqhULnHVKZsyJrehuJ063zXVvP7PqyWUMSzF
	 FcwH9DoDTdeBYCGojIZUhOev9RIewjuAe7ai84+M/HgPlHh6BkkEfXqQNqR7GoecYZEOr
	 nRGAFUHx4dAK7estyKoBsWC6D1xRnxSEveZzKLWEkTbX1j2lQXM4AWAwqjLlw4gVhlDXG
	 Tv+RpJgdyIwr3TIoJcff/DhrU0QU84ZDeKA+tf15GhHV3Vu9673kEUxZU5k3K7j5vAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796798764;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=CrhuP4jA6ck0h2PCTYUOwMSNRUc8QP4ej107mtEndxU=;
	b=sOeC2V/CJxIEXSd9a0+cDH1G7JivOwNKgnS3qYyH8fJPpJEiWS/ZYu8eUAekDDCBEo5W
	 6vbgFW33DX0kmnPHbQftnPiYKo3zNcNCAteqW0jeAs2zWiebgRKTtJKrdGyZrU8UjDaqo
	 Km0ej3ska6mvttOOsM+1tgXGz78595EXdK57kbJKAeWOkXWv8TZL9C+o29SjWw55818CX
	 OdTgqoMvIOoy+cfQo3sGF2B+AlXw2xjaPIFvJARahjue6U2VhViVE4tNe/JHVAPYHiqCa
	 QPMQnWjTKhs8HAZScC6QwwLn0xlSrz12AOkTIhUaZjK+BFGwIKGEfzxSKUCsuqSLmtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BGEN96OF;
	arc=none smtp.remote-ip=209.85.214.177
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E9CE606A335
	for <linux-spi@vger.kernel.org>; Wed,  9 Dec 2026 06:46:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E9CE606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BGEN96OF
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2f04fab527eso5909315ad.0
        for <linux-spi@vger.kernel.org>; Tue, 08 Dec 2026 22:46:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796798763; x=1797403563; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CrhuP4jA6ck0h2PCTYUOwMSNRUc8QP4ej107mtEndxU=;
        b=BGEN96OFQHL5PCyL2dafE+Uo9pqtJm4QdZh2816G7w5bPH0Z+bj5SzwclAG22E43HK
         XZ6Prw/e8DcVFjipwV/KSsA/j1pRlgXCinJljIOOJSvv9gAIHsniPAZoKSYjmCJREn0b
         5Vk9WIsSIYTXbwWXhTEho0vSEGnpXDtcrCqmdCvxCztPViH8CApAOMzVtM9iWGEx6Wb2
         QI6drR4clh5WGzP4E3brn40qCoLiJT+6tBwEIrxlrYkXs6MEWGILRYJ/Amck3JDQzewg
         xHvBHXi/vf4RILQ1s/kBpGTQP+BWp7WACaV5hGwLm+yvX1Vab+q9nJK222ZmXLYY3XMZ
         4GtQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796798763; x=1797403563;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=CrhuP4jA6ck0h2PCTYUOwMSNRUc8QP4ej107mtEndxU=;
        b=ur58RXtYQlc52L1rQ8MDKeAw+67tpZLuGusw7G7k0b31P0CbNTECJ4yIgUpOdtFcn3
         pFuv9ySnM7bzxPNomzof8ZayHeIu0PF+F0he0gkoNsMhfEh8Bem3pWNWzxYe4M1B67nW
         sxNZ/2YMQvmlHCrFrO7CaCK1kgMdpNOtsj0A/RJUIeq+/LfsbN9SX+MoXXOYycBrxP1b
         bbU3zmVtLpnK8xzD63l2QbAcVcKm6KVD9cE5fGpeGEvYbNDYYxqGzauYRI5akKV1xOi9
         SDX4qUMt0/DLuSkzhGzN18GoyFYqLbo6Y1ehWGY42cFz5bWk+M1imB73VI1lWHsVdw3X
         RtWw==
X-Gm-Message-State: AB4q+uEu4j7GQMIaE8VO3JFCd/IiZ/ErAWnVDSmE7DXIjo8koTjqeSBe
	CF2iMAarqIEvkFvj7dVWMobZuCvfJwy81D6Iry/R/hM6ny+L2PpuKeohTCA4Rw==
X-Gm-Gg: AZFdTZctj2LUTepUg82daehuGWHOn/NTz1KBvHgNOLHQvARhuhlCbyIODr0Is7olAyt
	nHsN15nHR9roe/JOmm0TiWdHe23vMO3fJwK2pMSgPGBHEdNK3Ca47IBzW7FMGF3wnqkb73xNpLC
	3pbuY7NM33MVeMoMX9kNMbahee5uT5ZnXdKww0HyUdYma0WDZ+xbs0+i/b6qwNQnSVPSWZ/ZnBN
	vvqRXE+gVeYO3p3wbS4rbmGiwreHHBo8pxoNKDOIXdf0P/gTLMD0O6OHxZvMPHCCI2zu+uxN6vC
	5p7Sq0/ye1vNWJhmbeTwxzzVQTjhFzyNID2+K0Yrz33Vks2D8DHDwljbE0WJecwCwPsUchet6yV
	BkwB84ek6mq3Fyi3FMto7KGTnW47owya+z/kIkhrVBhBBlLXkUfYCWIIhJpSPUFKkjY40SXfqI9
	ZV8q8rZfbP0AAHQpAJhkW+FO6c8P6M8Q7pk5w37Q6WvK0Vil+gG82UKqAeFdXTJcpFXf2QgUKDj
	VZzEdmwsCsBafhXGLSVo3U797uC/yOd+Aiyh/25s8C4WAzZMKDjmJFZ0KzSWslhHtij0FdV9Qdr
	XlP16Gy/wFaOGbHA2XEwZjPcUSGI2+iXluqIMG974DPs8TDSpJ6/5Gl2htR5RGSg4aQ=
X-Received: by 2002:a17:903:985:b0:2e2:d77b:e587 with SMTP id d9443c01a7336-2f42c3f9a66mr20121755ad.18.1796798762906;
        Tue, 08 Dec 2026 22:46:02 -0800 (PST)
Received: from spi_pic32_v4_final.eml ([177.2.22.201])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3f6b08sm9218615ad.64.2026.12.08.22.46.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 22:46:02 -0800 (PST)
From: Wang Haoran <haoranwangsec@gmail.com>
To: Mark Brown <broonie@kernel.org>
Cc: linux-spi@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH v4] spi: pic32-sqi: guard against empty BD list in pic32_sqi_one_message()
Date: Wed, 09 Dec 2026 14:45:33 +0800
Message-ID: <179679873339.12260.8134949414161423878@gmail.com>
X-Mailing-List: linux-spi@vger.kernel.org
List-Id: <linux-spi.vger.kernel.org>
List-Post: <mailto:linux-spi@vger.kernel.org>
List-Help: <mailto:linux-spi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-spi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-spi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-spi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit

From: Li Ximo <lixicaicai@gmail.com>

pic32_sqi_one_message() calls list_last_entry() and list_first_entry()
on sqi->bd_list_used. These return a wild pointer instead of NULL when
the list is empty.

The SPI core accepts a transfer that has neither tx_buf nor rx_buf.
Such transfers queue no buffer descriptor, leaving the BD list empty,
so the wild pointer is dereferenced. Bail out with -EINVAL when the
list is empty, setting msg->status like the timeout path below does.

This issue was found by static analysis. It has not been triggered at
runtime.

Fixes: 3270ac230f66 ("spi: pic32-sqi: add SPI driver for PIC32 SQI controller.")
Signed-off-by: Li Ximo <lixicaicai@gmail.com>
Signed-off-by: Wang Haoran <haoranwangsec@gmail.com>
---
v1: https://lore.kernel.org/r/20261026115219.3528114-1-lixicaicai@gmail.com
v2: set msg->status on the error path as the timeout path does, and
correct the description of how the empty list is reached (the core
rejects transfer-less messages but accepts buffer-less transfers), per
Mark Brown's review.
v3: add the submitter's Signed-off-by, as Mark Brown requested.
v4: add the From: line crediting the author, reorder the Signed-off-by
lines so the submitter's is last, and use a 12-char Fixes hash, per
Mark Brown's review.

 drivers/spi/spi-pic32-sqi.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/drivers/spi/spi-pic32-sqi.c b/drivers/spi/spi-pic32-sqi.c
index 35f0c60a31d6..33cd0ab63181 100644
--- a/drivers/spi/spi-pic32-sqi.c
+++ b/drivers/spi/spi-pic32-sqi.c
@@ -392,6 +392,17 @@ static int pic32_sqi_one_message(struct spi_controller *host,
 		}
 	}
 
+	/*
+	 * A message whose transfers all have neither tx_buf nor rx_buf
+	 * leaves the BD list empty. Fail the message like the timeout
+	 * path does, before chaining the BDs.
+	 */
+	if (list_empty(&sqi->bd_list_used)) {
+		ret = -EINVAL;
+		msg->status = ret;
+		goto xfer_out;
+	}
+
 	/* BDs are prepared and chained. Now mark LAST_BD, CS_DEASSERT at last
 	 * element of the list.
 	 */
