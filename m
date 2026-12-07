Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796637389;
	b=SdkotfDiAhb8qkWkXEwpJx/iG6kmI7/5UwKOL3oJhDmngfUzT6POW/SXbp85YpMZRMCM
	 RNiKO+L6WW5oZlDfqVn40qNP0fOKuGAO+wdHydalc87a81jr4W997vdYe/fRBfbiEzYxL
	 4H6mu9tdMbz9O6rhL4y2b1q8KzW+PrnVpyqImOVIklNlSQPK7HRW4Nv+kdqMCSlmv/xtn
	 fyuLNK5aHD3srLy7SD+BbZ9zSyAQIpHdT32Y7P3AmPV4DM8m3F97UWvw7AL9HedoETzeE
	 2Jc8BHwYIzFUyg6CgA6PGLBvdQrqBRwrup5T2/hk3hAEnEqIXFjUhUvuKdPwUUwx1pQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796637389;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=6caIUrXGmBd0S+qqxxX2oGXHRmpkSCRQH4F31I/WiNE=;
	b=qTfEhtIbGboklJKl7isuTqn/wXst1pYxXec6a/hSVzP62epwAoNYgLfJu/dKhPIDJmvy
	 ZBHSau5d1e40DHG0Hma1Aa0oyEoIBIZqmt8I+Ahfd8WTrJxgOoVfn1rz/6IB72fki2Fr4
	 hKpWj/pfxMxyeDdVlV8W8YgIwVPma+80g6m7KliafoYB71NgPjkH+Da9cu4Tdt/0pJ0Ul
	 bXMQ8f2Fgls30kpXVTD4I0RbTQVCjeTcpMwjGxtdRiaihyU+UTGbBYN+g01lwEadgfvRU
	 HgjgvVtsGVxHWAV0RIVDSLVMCg8/ITYSKZd3ii53rBOZwbwjpXRxxWqEyxWV/x3xG/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JbOEnnMd;
	arc=none smtp.remote-ip=209.85.210.174
Received: from mail-pf1-f174.google.com (mail-pf1-f174.google.com [209.85.210.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34811606A31F
	for <linux-spi@vger.kernel.org>; Mon,  7 Dec 2026 09:56:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34811606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JbOEnnMd
Received: by mail-pf1-f174.google.com with SMTP id d2e1a72fcca58-8e1e3569cf9so321104b3a.1
        for <linux-spi@vger.kernel.org>; Mon, 07 Dec 2026 01:56:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796637388; x=1797242188; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6caIUrXGmBd0S+qqxxX2oGXHRmpkSCRQH4F31I/WiNE=;
        b=JbOEnnMdETQFqkyNRRUHGjKTDKfe2IErWyxi+k2usOHNowgUMYXorj9WvyiwCmeAF7
         WIWFUJjx6R2ATcx7fmctyDHuQnonXRxCZZdvurvNgvqwk9bb+c4vO6ID7oKqNwWgkfbw
         JVIl4acX6rk10MgGVkrAiZPVZK/ccG1SrpEpJeH/Ww9ttuVk88fT+3UmCPlS3l5xD6SX
         8MQ3RHTjP805DTUvTAWD0LXQHkvyxySI2/kOAt+CPgsDXssYpmH/GhPwBykLtcImwTG8
         Zn15CIlfXfcsc4g9uIIGx2xzUwmB9lKPfweyGhN0NTvEYdnFWbkfJPN5W1v4ENB37Mfi
         lsaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796637388; x=1797242188;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=6caIUrXGmBd0S+qqxxX2oGXHRmpkSCRQH4F31I/WiNE=;
        b=EjQ8tt3C9XezVmOT88u4uZilOjcEdigFMTUp1aqgwCFlvioKc1LHx+uG8pJcZ3gan5
         5VS1ZpmZU1J6i8603WwapOv6KIpuUNNepU2tST386yiAxwp9LZe5UdZJZBUJMWAPi3q+
         pVZaTpUv+P4O4dfepid6AGVcmneD7xANi56iJWjTuo3HV2ssXNlYW/glK2r2uCvFcPfD
         UBMcKaGvDLQHX9y6pTjXRmN2CXV3irH0FAHcUgKMo6CzDAz4vvDOEIGCmA9SzBNoYZ0U
         ySSnkcLI/WVKH4IyL2UNX65v0iscE5Dug/VZvZHHHqvbItxkz7o4lJFCYS9bgreag+Yi
         ep6Q==
X-Gm-Message-State: APuU4Z8muKeBuEaukrCHlfdqNHcJ6MTca13oplYNjbhndyaSqrD3oLXr
	T2m+FRPs8sEa9L0bPnhp+aPloBbk+Gr4F9MD89Y2hGfg2VhFVhVxRPtb
X-Gm-Gg: AZFdTZcMZM3Fl5h8iclWy8FLOsCv0IhiazIyx2ZSzhPPnfJiQECWif3Y2VEgTrFTXmZ
	3BKl5CtxGLgtb3w2jQ5DJ+70e1aMfF4lfaG5mHWMHiTC9N278vE8YvdEeifOfEgi53WY2m2YnWc
	ITLQjC59Zb4aUNX7iEWaQxoOwdgMtu2aaZLtVJB8cErVbv6am/xCBDyfy9bvliWQrS+pdcYTOs6
	giK5F2OA0lzIGOa0+jU/b0gUC52nYfYG5Dzf05N6dMmcU+5x3Ma9EzghQ95j07yrhPNF9jsYFlB
	VB1kpGgtOehPSU3QNkYr6kCbRDf6HRquaqyCV20ftdITSjheVVpBgUThgEUwyQBhT5eVY064WbU
	OoBk8jfRywpmF86ZO918evbfQLvKgTZdjXjuhH2gJI+GHdR1UcaZSKRmyJ6JbyslqIxeo877ZoL
	NjVzJB0M39zy7RIANXIh6WeK4UHvNiOxXnN9ekFElc4ziVXyKdXf98UvXVexeH/7w9S8hPAQmW8
	u1LKX/w4GDCUmg0lmDj4Gc/nInw4r0Ws4eOEWBrqmFV/tpVV1Ho8yKsyjVA+tg1pwUdeMmqsZli
	Gb+e3Qt1H4wG7TI0IZKG/2mo5vAeWPDCcvW7wpAMdEha
X-Received: by 2002:a05:6a00:aa08:b0:8e1:40a4:f0f6 with SMTP id d2e1a72fcca58-8e140a517c1mr3190549b3a.31.1796637388192;
        Mon, 07 Dec 2026 01:56:28 -0800 (PST)
Received: from spi_pic32_v3_final.eml ([177.2.22.192])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de13391da3sm5610896b3a.43.2026.12.07.01.56.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 01:56:27 -0800 (PST)
From: Wang Haoran <haoranwangsec@gmail.com>
To: Mark Brown <broonie@kernel.org>
Cc: linux-spi@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH v3] spi: pic32-sqi: guard against empty BD list in pic32_sqi_one_message()
Date: Mon, 07 Dec 2026 17:56:21 +0800
Message-ID: <179663738118.15136.12114142617536965279@gmail.com>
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

pic32_sqi_one_message() calls list_last_entry() and list_first_entry()
on sqi->bd_list_used. These return a wild pointer instead of NULL when
the list is empty.

The SPI core accepts a transfer that has neither tx_buf nor rx_buf.
Such transfers queue no buffer descriptor, leaving the BD list empty,
so the wild pointer is dereferenced. Bail out with -EINVAL when the
list is empty, setting msg->status like the timeout path below does.

This issue was found by static analysis. It has not been triggered at
runtime.

Fixes: 3270ac230f660 ("spi: pic32-sqi: add SPI driver for PIC32 SQI controller.")
Signed-off-by: Wang Haoran <haoranwangsec@gmail.com>
Signed-off-by: Li Ximo <lixicaicai@gmail.com>
---
v1: https://lore.kernel.org/r/20261026115219.3528114-1-lixicaicai@gmail.com
v2: set msg->status on the error path as the timeout path does, and
correct the description of how the empty list is reached (the core
rejects transfer-less messages but accepts buffer-less transfers), per
Mark Brown's review.
v3: add the submitter's Signed-off-by, as Mark Brown requested.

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
