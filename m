Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796381275;
	b=Y24DHDIOMykBJsjYt5KmzrIsEnL8gk06E+BIx0m3ZM7neEAP91B8MUEZMPgoHjNFHgAj
	 76b7vPM/DH6WW0m6PdOpdTBrPybHK8xN8SBKN0x6EA0z68Lonk+S984bl3XpREc1gd52y
	 +SnAzg/oVtNBUE4fUZog99F/I/w//xa9Fht0AbdPTwr2x4GrcHweqLykam+Yr/lqtRWdD
	 rrUhdI5ftSiQRzVYPPecrzDMq4sP0EM2FIpDHIvWVSZzLnjkhUEdvqzGDj+EtBP6I3qIK
	 BUDJhNpNFTekl7olR8wJX/jUPBBl4m/VaKx/0nDPuiCtoCIzbFX3rqRKsv3DKa7hNoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796381275;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:X-Developer-Signature:X-Developer-Key:
	 Content-Transfer-Encoding;
	bh=NqwJ1YLreV5Tx8EpFdfYwgAja+QEcWuox1B+0UKWVZg=;
	b=iBS+J4Prm+fI+w1LeL3U1HVT0aTUpAygNkDab0kDVGD4YKwZnJWQeF/MhQen4n6g9oso
	 PxdffPInYtpNOPXNPfIpI3rlEZu5imc4HhGk5TxASSBnF5RR6uGaR6rHc15g+5WkAGDD2
	 G615VpguiZ0OpNAOzvJ1LEkda1so26GNNQncJ14jrXIShhLwu1MZkA44TuoAHDTu6mCI/
	 hU+wySX6izA465i/1KqjNgMKEnfOI66+njJSvjQwMH+Q6nWOiH3trFRxVkyeDrN4eDNYJ
	 AC5Fx5riDpXwsD7ms7LIC/hg6IZCfIQKV0yn+fr8FMMtHo2OMgqm4tUvDV56QmTKGhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=PaWPAgtl;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94B34606A6AC
	for <linux-spi@vger.kernel.org>; Fri,  4 Dec 2026 10:47:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94B34606A6AC
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=PaWPAgtl
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4a357b1c649so435538f8f.3
        for <linux-spi@vger.kernel.org>; Fri, 04 Dec 2026 02:47:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796381273; x=1796986073; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=NqwJ1YLreV5Tx8EpFdfYwgAja+QEcWuox1B+0UKWVZg=;
        b=PaWPAgtl1cFzABBYEbo6tXzExlM/VKMyFSB/zU0gesX/H145jsU6QEH7lgV4Zt+20l
         WP9QmA4+u0Y0AtJpwNdDhJf9QA356fLrvrd1jdHJLDac1qHOpbNmkyPOc8YdkdULC5S2
         x5L8w1ubhTlyE9KMnNcCXEU5mImu7OS+gGcVj6PEhhvnFESo2MX2ap43X7c6/LAR6oqT
         Ra7WOom+eb2R5sJD9vN6aPyZixv+b2LSVhwlpCfg+dfWW3NhZUg+r/6Mvi2fCvamEmok
         wjjcVrnqmHDUSzaJ+ss3zbpreAqU0jjj74rohAdtWGuaL3sKVecKtiLixgHQGuv3xN1Y
         Fe1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796381273; x=1796986073;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NqwJ1YLreV5Tx8EpFdfYwgAja+QEcWuox1B+0UKWVZg=;
        b=J1+IA7xqNSbtd3Q8Q8ntbTx9b1lnthpgsNX78juKmeyRjgQiIP2AVJ4X1dNPU2iC5g
         knamFY5VM3Oyu1YPjmcH84BATO4ygVHyvDoIk1nM8OkfSHOLCUwbUggOmE/366YK6uff
         cSyZY3htYFkJO4/HU9/acn6urKF5Em/7cFqrWW2xPsjxoJOkU0n60cQ6jzF7ORlNW1dA
         wlX1ED/xYAGNj6fjAuzqHLAkbS7q1TjQjmXxg7NofN+jauU7qGHre++tyBpj/hG8oqTl
         85Qnr76F11QJpdwsdlEoRP3U5UxwuDJ7Olf0dpsKbu5Z8nSz271KdhtfnUjKr3bqKm17
         pj1Q==
X-Forwarded-Encrypted: i=1; AL+hErFXxj2d6AdPeQe80vC8e0aeEc0DsNHwIUomoxiTxm7VFPsuiOhsHMRO+D271GmdhfDqoVKc2akzxlg=@vger.kernel.org
X-Gm-Message-State: APuU4Z8sqf/oevqII1lj+Dzr+nqIJa5xmyn0bhJhk8pqxykZpXNAllSS
	kxrRhnevR2HfzoLkGIn0MG0tcwXVM7zEsKw+NELkoSfcE+Zm4FsTgLMdUXlAiCef1hI=
X-Gm-Gg: AZFdTZeS6+RGSN1kBlNdtmpUl5zLmsFFBdzRJPi1008D48XGsvDMIsGfw7cOA35F0Ce
	EoSrFnEiglWK/FkmrSZWfZMtTxBUtN38stAVSr63YwlQNBv8RdHJkHA8IQDqcC0bvnre4KvZHX3
	WYTNfQcF5Alrj4Zc7OBytUao2hBpFyCe430QIM9nLr7qk3M/P3VvLjlr3rOpB4ZXCaHrK+mp6QR
	vjNMV4U0YFPtump3cP9zyk+YlIc0xc0BfiKncDVhSZvjawrTqNUMJXOoH5yMi15JRbKk7oyo0CR
	VLb+Wp/oC5GOx7vm2sl+3qH9xL3k2K6ix58fme84csG+xFEBWh8oe9IPL/6x9LjRHYusgYaNVU7
	M7bZgcT2FtgLhsNm3sclecJ1XYy6Pou2SdhNAA/X5+Om1ECGXv/04AaeWPdc6v9Y8m+OG/dHLwb
	z0jl0EywaE7MwAmA01BlCL+T4iXLKr2TPLfQRTPMME7xuTJfz9onhtv2BAmvluIRW/D/uajez7g
	lQjFn5n47L3H2TiVf37T/ZkSsed3SMMjmMgbCqm3XcEaYkZNEe+ZdAzA0B7bvoHfc7syWlovACD
	+oNCqml1kqe5tBx3TGMe529Q5nfbGlFEbv0tdYDK+JF6MkOmcfv3LGHSZMbx2XEsL+ptpzR1yDX
	s7vOEPqC5oBWqPGsz
X-Received: by 2002:a5d:5f85:0:b0:48e:66d0:664c with SMTP id ffacd0b85a97d-4d1e8dbcf2dmr3053660f8f.15.1796381273163;
        Fri, 04 Dec 2026 02:47:53 -0800 (PST)
Received: from localhost (p200300f65f125a08416a865ccfdfa883.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:416a:865c:cfdf:a883])
        by smtp.gmail.com with UTF8SMTPSA id ffacd0b85a97d-4d172e41d76sm4555921f8f.23.2026.12.04.02.47.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 02:47:52 -0800 (PST)
From: =?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Danilo Krummrich <dakr@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Mark Brown <broonie@kernel.org>,
	linux-spi@vger.kernel.org
Subject: [PATCH v3 02/11] spi: spidev: Allow untainted use of driver_override
Date: Fri,  4 Dec 2026 11:47:20 +0100
Message-ID:  <f4dd92be4ea1efd7bfb732834ba1d8e5732959ca.1796376468.git.u.kleine-koenig@baylibre.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1796376468.git.u.kleine-koenig@baylibre.com>
References: <cover.1796376468.git.u.kleine-koenig@baylibre.com>
X-Mailing-List: linux-spi@vger.kernel.org
List-Id: <linux-spi.vger.kernel.org>
List-Post: <mailto:linux-spi@vger.kernel.org>
List-Help: <mailto:linux-spi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-spi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-spi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-spi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
X-Developer-Signature: v=1; a=openpgp-sha256; l=817; i=u.kleine-koenig@baylibre.com; h=from:subject:message-id; bh=eIIhl8LBlRGS/ayg1W+KwYgfJ1MJOVaZPnfGzAgl7GY=; b=owEBbQGS/pANAwAKAY+A+1h9Ev5OAcsmYgBrEpo7MboH2h49E0SG8qkSSP0jakjGslnA89cA1 GeRhuBrtqiJATMEAAEKAB0WIQQ/gaxpOnoeWYmt/tOPgPtYfRL+TgUCaxKaOwAKCRCPgPtYfRL+ TuFrB/9X/1JmgRjxJ8fkgytAF5ey9s7FtokGQgE8/cbq9/d9WLTsmMJqv0FeO+dAx3+JvHL4P8R 7kdXL4NGtY75ygu5jWWwYU6s+sfzTtISeAN3xKBBH9kaeLszJhsVOCFIU5Z4PNgB3oC9vPT+vwl 66XJAbX9mBFU5+5OZOWYNEHRCAqbflsuPJ9IP9ymMaC45jvbHwBbU7ckzxdFejk6I6gzs8dAboS ZXmY+MbLMnutLEVA6ETipiFKe5xVcjnqIVA3eCsWnmOOBgdT/ycg7uUveyQ/E4RQXN+fZiX4/mP xhGNMuGCr/eEzJEs9FdXpsEfqsR9K4WGjTeeIYKB2PdDjrAP
X-Developer-Key: i=u.kleine-koenig@baylibre.com; a=openpgp; fpr=0D2511F322BFAB1C1580266BE2DCDD9132669BD6
Content-Transfer-Encoding: 8bit

The spidev driver is designed to be bound to devices using the
driver_override mechanism. Set .support_driver_override = true to
continue having this mechanism work for it without tainting the kernel.

Acked-by: Mark Brown <broonie@kernel.org>
Signed-off-by: Uwe Kleine-König <u.kleine-koenig@baylibre.com>
---
 drivers/spi/spidev.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/spi/spidev.c b/drivers/spi/spidev.c
index 15d2aaeb08e9..0b50474ab20b 100644
--- a/drivers/spi/spidev.c
+++ b/drivers/spi/spidev.c
@@ -843,6 +843,7 @@ static struct spi_driver spidev_spi_driver = {
 		.name =		"spidev",
 		.of_match_table = spidev_dt_ids,
 		.acpi_match_table = spidev_acpi_ids,
+		.support_driver_override = true,
 	},
 	.probe =	spidev_probe,
 	.remove =	spidev_remove,
-- 
2.47.3

