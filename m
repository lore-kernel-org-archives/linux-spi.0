Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796740970;
	b=Kq+TIcS9U7wCBfLPB9NB0K9Q2XCQJW6IemM/G/0PY0TX08cTxKJ7jvCE6XlS9fyUtOww
	 zOezRgUXB/W8lyrrWutYvdYkq3bRtdJLEwJOeK5xDWcqrIeZ2Wacye7C3yjO/OqfAofcp
	 s8KnVcIkISgy0TBxbX+ZjVavoh+BRsS1wg5BdL2JxMSSDP3I1JBocu9mnvm4pHLiFR53M
	 nrSEohghADVDXENaM+UEtOyHjX6mn2mgq2h8nGsWG+rjTFJdYqI/oDieiRb0iIe/56EXB
	 5xVbfjCiSWwhaD1uKxyymJ1NY03P07m9BxjWV4Lq0wEnBkNhQlAErxUz1IPQ+tr/3aA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796740970;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=HXjgsvqZi/bCGAirkLc3Ncg9xxCYkQ8PIy6s24RAp1k=;
	b=toZ6P7h90Ffa0r/b6ZJq7A5N+fVFSNh7mj/L9KKup3sYNV/B4bqTDJDVnVV7ge9OJxKV
	 kUV2bBQtiXBJiYUmRD/QccGPF0GsHoIgePUkYYixkfg2lMCwLniT/euaTDDVcpUp9to0G
	 hFQAFhmmHAQYs6AAniZ7/e62ADaJTNuFxZoTfgDvRB3w1ZrZeRa14OVchK4K7WWS6O7Ym
	 VGW2qDIyl0cSbxbz+HoD7MQoa4oEbo/4KbZJDyD/nqw+ufalqZG8x178eyUWLGWO+91qP
	 P4TdaxlLsKMkmgYpmOm7i6bezm5mSX+I7gJiJ4yxE8iaWl1+qTcPQSU3qTbVWDZDPZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pgzemCKb;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6263B606A31D
	for <linux-spi@vger.kernel.org>; Tue,  8 Dec 2026 14:42:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6263B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pgzemCKb
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bc0b0c5eefso4617685e9.1
        for <linux-spi@vger.kernel.org>; Tue, 08 Dec 2026 06:42:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796740969; x=1797345769; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=HXjgsvqZi/bCGAirkLc3Ncg9xxCYkQ8PIy6s24RAp1k=;
        b=pgzemCKbQms5FHgEIXOa1IFDL1emrrWTsk0fml3BmT5sq+VwYTQhWM1tQ3BimWRn9O
         6fz8YnDWA4+hR/DixvTw6CTZvXz9U5bqedHdksI1Lv5V/68YypHa5fkLFIIX0lgonmrq
         EQAcbDfseZOg5Ds9AtxSnXAS2gje9V3R+EyBkCu8SHNuFqN7Qf52ZCHQzExodQ64d20u
         Wc/220TmInWgOFdGgfm3Yyh0KJCk5KEtQOy8FXE0NsckfL9VFxINDUL5yfSd4VPdJYKl
         hJFAcevHJCTXMchcCgxLyDEShcZife5UrXINBpMn/rLRk1pI4NE+JWgV0dHN3qm8H0GQ
         Ddvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796740969; x=1797345769;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HXjgsvqZi/bCGAirkLc3Ncg9xxCYkQ8PIy6s24RAp1k=;
        b=ksHNY7dJoREaDcCDvp/1V0n/S7frqrlChvZvHPeY0S4/BC3BKUWusLnkh8Qy3fDMbK
         yPs9DYjMjIaV81LgnkhiWv97D90AyrGwlOPccQfWFXtS+Vnduc7gESanv1kz/YS6wUq7
         MDXtXbV2bEYiqp8Ftmw6rryWaXrzawz1+C0s5scqPfo1lakpiMGyMPstEuIXhV3re2+A
         AwLD7VJvcU0seiylWsCkwP5Ehw5ZmM2Mf0Jpxu+UiEJemnsZSOa/Fia7rHoDRzW2uA56
         2LHQMS2eC1RVVJaMhKck6z+wcAzGIvzBLPSQTAa9acpQax5mIqtEEbZ+hUIloE4Yvqv5
         3eJA==
X-Forwarded-Encrypted: i=1; AL+hErHZBGLwLOEjYSecFNJ/oQYUx6m2vdqyK2zW1YCaR0ubtx8cybGzjg7i1M52mGvagpN8r/CaCg3F8LM=@vger.kernel.org
X-Gm-Message-State: APuU4Z8etKdmnpUd/IreljpMEJlb3ZLhWLXxq7ZaGBX5M5Zu5R36PhBk
	4c0y8FXQ49Z4Jm4NhA+rnLJB82h2Fo1NnsLJfVLTq57mvSklTZafyftW
X-Gm-Gg: AZFdTZewXlvp59EUr/IN/uEiw6we59WW/gP17/5jgpnIOr56UlwDUzqjF69YnOxqSGp
	swPZmMDaQESn85y6zeusGb1XHhr0SwWsTz25CddaBBD/v8DJUQc69vEJSPiNBBy4j3nlntP5trP
	N27JuAXwzMO0ThgzwUmm9yydym0uYp2pLhb0kUchKc9UB8oC4F8iGhWr0amppqVGaaGLZuMcxmR
	BuePqy+Jmq8zDVIYZzoGe8h5krEzeFx84r1SArBLQQjeEtYeATpgKiqXCiJIzh/YWhehgZVdGbV
	pzbmEh8qSS95x6YiaL3vT1lIz/orhSl3878O/70zbEahtoSSTF7IbODdUGH2j9PJypq62ChqV83
	z5sOH7d+ywKhZBzU4Zb2B7Zcw0doqimgbIE3VADslx+aDrwL+pMGIV9gM9X6IzVt60D6otvVojB
	v+GhdVwuYxgf9HAHu7B+UqlT9VjI9uC9EmoVnMyOcxpiQRIgcC+YAFOWqYGoSAsY/oTTj2Pu3Vu
	bEI3Fk6Nf5hEJm0ziQc+Ps9RTFYCH4q3VB2WXsWkCHg+FJDBzykSNNRriHYk2/zRFePqbf+aSxR
	81SDP2kdf7G+6eqCsemmzEbyUTMSDJvLcWwouJke3yjt4VyZmGU=
X-Received: by 2002:a05:600c:8907:b0:4bb:6de4:2f7c with SMTP id 5b1f17b1804b1-4bbeb8d50d3mr222039385e9.20.1796740968625;
        Tue, 08 Dec 2026 06:42:48 -0800 (PST)
Received: from angelo-Precision-7550 ([2.58.136.216])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc06c51f77sm134635775e9.12.2026.12.08.06.42.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 06:42:48 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Mark Brown <broonie@kernel.org>,
	linux-spi@vger.kernel.org
Cc: Ryan Wanner <ryan.wanner@microchip.com>,
	Nicolas Ferre <nicolas.ferre@microchip.com>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Claudiu Beznea <claudiu.beznea@tuxon.dev>,
	Radu Pirea <radu.pirea@microchip.com>,
	Angelo Compagnucci <angelo.compagnucci@gmail.com>
Subject: [PATCH v3 0/3] spi: atmel: fix the transfers of MIPI DBI panels
Date: Tue,  8 Dec 2026 15:42:43 +0100
Message-ID: <20261208144246.2309050-1-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Mailing-List: linux-spi@vger.kernel.org
List-Id: <linux-spi.vger.kernel.org>
List-Post: <mailto:linux-spi@vger.kernel.org>
List-Help: <mailto:linux-spi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-spi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-spi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-spi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

The MIPI DBI panel drivers send the commands in 8 bit words and the
pixels in 16 bit words, straight from the framebuffer, a vmalloc buffer.
With an ILI9341 panel on an Arietta G25 (SAM9G25), the Atmel SPI driver
fails on that in three ways. Each patch fixes one:

1. The driver cuts the DMA and PDC transfers into chunks of 65535
   bytes, an odd size, which splits a 16 bit word. The chunks become
   65534 bytes.

2. On SAM9, a transfer from a vmalloc buffer is copied in a bounce
   buffer, whatever its length: a frame overflows the buffer, and the
   kernel oopses. The driver now reports its maximum transfer size, so
   that longer transfers are split.

3. A transfer whose word size differs from the one of setup() fails
   with -ENOPROTOOPT. The driver now updates the word size for each
   transfer.

Changes v2 -> v3:
  - Add this cover letter; the patches are unchanged
  - Rebased on spi/for-next

Changes v1 -> v2:
  - New patch 1: make SPI_MAX_DMA_XFER even, so that the transfers and
    DMA chunks cut at that size keep whole 16 bit words [Mark Brown]
  - Rebased on spi/for-next

Angelo Compagnucci (3):
  spi: atmel: keep DMA chunks to whole 16 bit words
  spi: atmel: limit transfers to the bounce buffer size
  spi: atmel: allow changing bits_per_word between transfers

 drivers/spi/spi-atmel.c | 25 +++++++++++++++++++++----
 1 file changed, 21 insertions(+), 4 deletions(-)

base-commit: db6be2a90c4d3f52e87d75236ba493d087ce1ebf
-- 
2.53.0

