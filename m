Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797598263;
	b=Rg3oEm0XDd0ENjlHSVQMSGmUe+V8ChL9o23YUil6UncfHHXevPPM94wlKKvhEt/+qTsU
	 EgKdByZ1FdXWYKddO4AjdLLjxiU1uM/quDMbHrnEiQ5zcAAMcW1q33/WO5kp3kuFF9M2O
	 cK/4BnVoyVAYkfp9tPgpV7RaOmU69nuWKc/pPjYdEv/Tj712SUaIk0OrI2dVV3pqy6DRE
	 PaxpU8yrtTFJu8Awizaf2w6f5vllxcycgHSJOMvm1fxqDoGTxV2VwI7ooCxyZcm2Vip6n
	 Y00bIm8nnCInqzUf8IA2dVgsT5llwVmA8Zs/lMuwEGma/BuOjeU6zngTflwY5XluPJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797598263;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=lzOi9pkIcZ2B/ebC4YrZquDpVA7i0gwOzmJcInmpTKE=;
	b=tFsIxihDUM4px/dohiJPAO6KDHl5fL4BU7uu7UZmmRUORFkfPj28f47CvypzAO6rnaJ/
	 cAXyfmLzqnsJhyo3xSSM1dktFrZTlVc8/Wcm2zUQhvtvb5qBBi7mEuBhWzG6fnXsWukTB
	 YO7nDtq+GFLzHdxXPbWt86DU7mcJpbbktFoxi5bm+VF4OISRWjqqViZFzDX77T4bmyB82
	 NNWMz4M4yEXXIWRadU5AAx13VLA+pn+EouAO6yGmICYeHHCkksbBPmH36a6kuYQ0FOuP9
	 KChygYMetz0V0e80wKR6EauS2nVcigilqsehQCc+QzfRih/771musrDYhc8t/1VXXJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=moDKqCIO;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCF1B606A6A7
	for <linux-spi@vger.kernel.org>; Fri, 18 Dec 2026 12:51:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DCF1B606A6A7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=moDKqCIO
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4ebd4ef7f83so269227f8f.2
        for <linux-spi@vger.kernel.org>; Fri, 18 Dec 2026 04:51:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797598261; x=1798203061; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=lzOi9pkIcZ2B/ebC4YrZquDpVA7i0gwOzmJcInmpTKE=;
        b=moDKqCIOGewDnxPzOvqK7uL6UFZHJTV1g49e0wybEi1xJvNe90YuEd9tY37YAjYE6u
         ALk9jTYqKaAi/51AIJOKN7fQ6g7H/I9TjA7M/3oSOJiLVCZTTxaOnYatxCgMTFqmHZfO
         XtjMkzaRLHnVmg/S3AwVWuansiAHQotN+p5itYUGU8omt/+MRmsUyrB/6pUNWGlzegPW
         RvyZRknTsGyn266vtp2ZvMzQGAMqeywpRp6FzC7A/UVS155u/WY4uGt3pN0N/YPqMxZQ
         Y84GI5azcmwQ3SD0EHa2hxj40rtr7eonBjf0DUKCTG6tP9bVxUAjTaw1W5/00bnkPsjB
         i1KA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797598261; x=1798203061;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lzOi9pkIcZ2B/ebC4YrZquDpVA7i0gwOzmJcInmpTKE=;
        b=bKCZTh6QcXH8YlXgCERSVs+yK1Uin27g8IF4JEfi55jwc1Kc+YqKqfJumMY37mrlbC
         o/G+43zWUNj++Pc3+SJOPjU5PNq/m26R7RIakdFb1QcW4pY3weE3lAfyW9QpnL7ZlAGv
         W6girIlfVHKgcsodbWZh9drwun9JGWNvM781s7rAEIdZxXiBEzJnkvxwWQXzterTYWwO
         R9EfXjKSexnQmRv11rq2penejemaVDmAnXHlIPXjm0iZKtG090jIZhINkpoGNtwYCrZq
         +1Jn7qBhZcEVQWw2cwmHfXdY4ZOMr9jlcR4Vao5NJ2AVuH8wcN+9F7sLKFGMpFlhbRh7
         hspw==
X-Forwarded-Encrypted: i=1; AL+hErFK/KIoRxy8ojEzurKjVM9zOrTnzr5R03cb2RXUld2FNBIRYBXU4fG+ma/sjHeWTRlTUGkHe++vkJI=@vger.kernel.org
X-Gm-Message-State: AB4q+uE/q7d7BNeiCd2ZV6zMLbOdiDhiIQDjIOmVN8uqe2CgSd2GmxME
	tGnicKpMosod4nTGIefasW+9fSTwBkcl2swAoXhpl6NqMB5BSVp2ALq/
X-Gm-Gg: AZFdTZft5dVkPXOx9W9HuDm+N7GtheaNbgpCj4tHHfTmr/fgNOBkDAtuxHEzVcer1uD
	O4wKh1fowg6HMsta9tuvVNbLKX04WozFhixsTc1xc351DEgQfurgBa9dNqLjf0F7C+GeqcxuzQ+
	engpu7LUtgAPSB8C6g0KwpSYm955mmy3CdrnqV0zK7DcYoxGxFtr16K0Vi+zZjH+jBJlztRB4IR
	WNdk53p7s+gSpzhSSiHGwuYjN8JOIgrgjaf4fXwQFBDBQkJtig1x7zopTlD73c2waJ+r7Ive2nG
	ORwYkk+xowr0BUsEekqUlkKofCHPvLrL0SnhJe8nlA5vLTYukexeWiwXsa+rji4AUXxbjePUXkf
	AnSdLwoy27dH8QBdEhICr4qO1DDDq9PxiUBDyI/scIvWgBxpYBFGXF5u8S+mW/Dab5Efi7etC9i
	CSzsfx+uALtsM9oamFlBgtNsmN49YWHtalAG04sKmZKZHrqddaExM6yrG1j6l8jwe3J0o4Xk1fy
	m8R3rMTcqyUVZLON6ieZDNYcE4tL+ygQCxfFwwtUvPfIGrBxlsYXv5QNq4F8Jv16b/aET6VurGt
	dvuMNponkPKgJset31FxXoOU3XQ8KQevxyaomzx693KVZnzvXxuE9ERVLTSG0ILwf7XErpYEf1z
	douk+NLy6VYu9M6Uw1zzx3tY+TEmuSfNyeF9at8ZO
X-Received: by 2002:a05:6000:184b:b0:4e0:37ef:334a with SMTP id ffacd0b85a97d-4ec1cfe60d6mr9837248f8f.3.1797598261089;
        Fri, 18 Dec 2026 04:51:01 -0800 (PST)
Received: from thomas-precision3591.paris.inria.fr (wifi-pro-83-006.paris.inria.fr. [128.93.83.6])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4ea5be5c6a1sm19664208f8f.23.2026.12.18.04.51.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 04:51:00 -0800 (PST)
From: Thomas Fourier <fourier.thomas@gmail.com>
To: 
Cc: Thomas Fourier <fourier.thomas@gmail.com>,
	Liang Yang <liang.yang@amlogic.com>,
	Feng Chen <feng.chen@amlogic.com>,
	Xianwei Zhao <xianwei.zhao@amlogic.com>,
	Mark Brown <broonie@kernel.org>,
	linux-amlogic@lists.infradead.org (open list:AMLOGIC SPIFC DRIVER),
	linux-spi@vger.kernel.org (open list:AMLOGIC SPIFC DRIVER)
Subject: [PATCH] spi: amlogic: spifc-a4: unmap the data buffer before freeing it
Date: Fri, 18 Dec 2026 13:50:38 +0100
Message-ID: <20261218125040.102979-1-fourier.thomas@gmail.com>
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

aml_sfc_raw_io_op() copies the bounce buffer of a read into
op->data.buf.in and frees it before calling aml_sfc_dma_buffer_release(),
which unmaps it. The CPU reads the buffer while it is still mapped for
DMA_FROM_DEVICE, so on non-coherent systems the data may be stale. When
the mapping goes through swiotlb, dma_unmap_single() also writes the
bounce data into the freed buffer.

Release the DMA mappings before copying and freeing the buffers.

Fixes: 4670db6f32e9 ("spi: amlogic: add driver for Amlogic SPI Flash Controller")
Signed-off-by: Thomas Fourier <fourier.thomas@gmail.com>
---
 drivers/spi/spi-amlogic-spifc-a4.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/spi/spi-amlogic-spifc-a4.c b/drivers/spi/spi-amlogic-spifc-a4.c
index 16346f50c7d9..4cbc8149d59e 100644
--- a/drivers/spi/spi-amlogic-spifc-a4.c
+++ b/drivers/spi/spi-amlogic-spifc-a4.c
@@ -613,15 +613,15 @@ static int aml_sfc_raw_io_op(struct aml_sfc *sfc, const struct spi_mem_op *op)
 	if (is_datain)
 		aml_sfc_check_ecc_pages_valid(sfc, 1);
 
+	aml_sfc_dma_buffer_release(sfc, op->data.nbytes,
+				   is_datain ? ECC_PER_INFO_BYTE : 0,
+				   is_datain ? DMA_FROM_DEVICE : DMA_TO_DEVICE);
+
 	if (op->data.dir == SPI_MEM_DATA_IN)
 		aml_sfc_put_dma_safe_input_buf(op, buf);
 	else if (op->data.dir == SPI_MEM_DATA_OUT)
 		aml_sfc_put_dma_safe_output_buf(op, buf);
 
-	aml_sfc_dma_buffer_release(sfc, op->data.nbytes,
-				   is_datain ? ECC_PER_INFO_BYTE : 0,
-				   is_datain ? DMA_FROM_DEVICE : DMA_TO_DEVICE);
-
 end_xfer:
 	return aml_sfc_end_transfer(sfc, CS_HOLD_CYCLE);
 
-- 
2.53.0

