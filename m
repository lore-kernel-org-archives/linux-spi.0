Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795981256;
	b=KEBzGeWCLi35linWVttvoKINrXA41MwlUe7Zrr5ixfgNLwYbQ6r4T1w+SiC/kZ2Nmax1
	 zSY2YCDjGG7f/pUGJB5jF8Gw2ZXxIcupC1cflWRvDaAYOtxsLDe4Tjtl7X80va5t37M3m
	 f3TAcOfg3OZXIgJBAy/DTyP2BrqfnOXBP/blMOyNKl4I9XyxS0/Sq4FXlMTVHT/8RjU74
	 FjiHmHLWjPfni219ec7s6oD1l0Z6LULw1/BtIiZo7jR6ixm9L1I3A7Ye0VpeeevsSHCe+
	 feladTv1a0E0yLiMtW4nakYOC1XLl6AHKICN2gkl9zF3QknbbljUV4q8ByF0qocVTGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795981256;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=YtAKKY7tsaa+jY9u5MgnYwgn3k3SGQqq7QXLc0G5z8U=;
	b=G2JaP7kgKZLB5vPTW/kV4w1DXg/5HEAV5gqy5LJd7xetMHcV7aN0TBHyKQ8X0A22GBXa
	 gYYTFtHKKz95VaqcQy+eAeWk2Mu68PDx9cRoiDj8bJlLEPx+K6b5N3wR9xfLivsDrXEB2
	 oBRPIXPN5Mhj2XbbQ0T/9jiQS4wC1PkjASl4itgvA0xIS/kb1tivLZO5Or+EH/Ynzpj2U
	 +tKfM5tDz3sFHALmkgXBe93ZDNAtY4GcDWAmfUGnlse1FCJbs7ThsegGU2kW+aadj4DJz
	 8TaXdsLc6cXDI7egEQclxmxWk8iAHm8wU4ggqIHS+VsUXhYP/X9ZYl5g//EuuVpyHpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B5M1oXQz;
	arc=none smtp.remote-ip=209.85.167.49
Received: from mail-lf1-f49.google.com (mail-lf1-f49.google.com [209.85.167.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DDD7606A31C
	for <linux-spi@vger.kernel.org>; Sun, 29 Nov 2026 19:40:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3DDD7606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B5M1oXQz
Received: by mail-lf1-f49.google.com with SMTP id 2adb3069b0e04-5c10dc41270so10082066e87.2
        for <linux-spi@vger.kernel.org>; Sun, 29 Nov 2026 11:40:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795981254; x=1796586054; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YtAKKY7tsaa+jY9u5MgnYwgn3k3SGQqq7QXLc0G5z8U=;
        b=B5M1oXQz0shwetdGpfXyWTYJLrUdjSipg7zHHdzCpJqumYcM3ROaxqdMPMYni5RHlf
         gfaPcEJS+mnxxFihtwd0OmOR+phrlgIo8JmhHkRR6EheBeyz8cWtwopbPwcQC+jDpE2Z
         ZX7e+Npnh9kwGUNS0wB9nxrZJhJE8CZr7SBP39n3RDIrvvuv6TB+xo8DSaSm6VZrYEVU
         MQGeu7M6Zty8Y6m/o9qcEscV4rmU0tVh9g+j5Cz/pUF5pDO1fGpJiYJYyWOpZtZAHEKG
         8KITw9vNAeyYTyosgh4NE8q2NOJKutAYAXMX7jL5FpZ/zE3l+qTOVZXGw4EZJ7/nfNtp
         1IFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795981254; x=1796586054;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YtAKKY7tsaa+jY9u5MgnYwgn3k3SGQqq7QXLc0G5z8U=;
        b=n/id8MXW5rmKmWCqB2/twAZuXsLstl6tfYGAYjopXAvUoGgkVo1jwCRi9kvNxEiOvU
         w8pLS1OYcJLcbluaNFhBi7OyqAvY8RvdJlkEtiHPeAaSlBX/fdsRrVV5698ltzv4MIp8
         Pghv5KxzL1UeyRA3RMLmqFVcVRgBRQxJsDDMBMaotAiL8ZMfabd8UKaCbFH5pPcZnMED
         pIMrI2wBcvLy2CcPNW4g/O4nZ/DChNXoGhedMPZD0RXa0l0n2r1LQ/ZlUtejywZzVekk
         1dRxgbSFurgYRS7MAfuXN1A59PPOsHKGm3PhGSg5hzXQGBwa7U+tiUcbRzFtCB38RnzG
         bqaQ==
X-Gm-Message-State: APuU4Z+L+MTuSygs8lgVcR2IIdjHT6+D3DNi9u5cyk9Je4RSC4opbyIY
	BCsx/dJ/lQc1hCYkraGv55lOO52jIl6e7s/Q0dJiLMxgf2eG82VM+Uhg
X-Gm-Gg: AZFdTZdgCgz4xACgifiwxQJpveMkHZCUeZ1XqKE4fuVk20AWqhXQnO5eOEoBe4Qrg3c
	i+7njJECOx8jjYWgSOUe3j7TIMXe/eabqYAM1wcCQqzGgn+kxpPsbzaCzCVEr4X5EUdbx4gZ2Sd
	PRlPxzpOr8pnXjiZitetrNS/LUTo+qo3c0bR6Eicwpbwlxhu1mM31IBDS7djDzrHgd/rbGae7QH
	a56krWPQbZ4aGjtr89hcEUSivF3/ZIQX/x/Rj/uaFAWcpWxcUF1BIiCcewk/3bfuZuvXOGiT+JX
	LwtvbwyRf9sx886yo3D/vwLHs0ejCnnPrAu8IrC7o37lYug2oDMQ35/WqFzLBloxOIHNq3GFnY2
	QBzXfEwUy7HSkbDoj/EQTF1R7+WlLqmDglgqwyGm6vohnVr9aG/x/Shh0h9XC6eumeE3NnssySv
	lXVvRHQCxkIoK7yQXUNH3Lsl2Sug9+bD8dWPwdLLWAeE3voHaLILtP0xQpAGebg4AtacQ3VEUG+
	L/rdD/PrpjBhRwbWuD+f1f87MSDjUZK7zsPRtPZXsiWAs5S4RmdTidTS0ghxj9c/dG5iTbgPlD9
	I/cNaxAfnf23rBdxrCCXNkLx6i+neg==
X-Received: by 2002:a05:6512:33ce:b0:5c3:4a63:c4a6 with SMTP id 2adb3069b0e04-5c34a63cc6amr1336751e87.42.1795981254303;
        Sun, 29 Nov 2026 11:40:54 -0800 (PST)
Received: from [127.0.1.1] ([5.195.0.150])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c1bd043420sm7561895e87.57.2026.11.29.11.40.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 11:40:53 -0800 (PST)
From: Jiawen Liu <liu1298662399@gmail.com>
To: Mark Brown <broonie@kernel.org>
Cc: linux-spi@vger.kernel.org
Subject: [PATCH] spi: cadence: Fail probe when reset deassertion fails
Date: Sun, 29 Nov 2026 19:25:33 +0000
Message-ID: <179598034413.2.7277099477406023893.pattern-ext-148.27@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-spi@vger.kernel.org
List-Id: <linux-spi.vger.kernel.org>
List-Post: <mailto:linux-spi@vger.kernel.org>
List-Help: <mailto:linux-spi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-spi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-spi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-spi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

A Cadence SPI device with a named "spi" reset can receive an error from
its reset provider when releasing the line. For example, the ZynqMP
reset provider propagates firmware errors. Probe currently ignores the
error and can register a controller still held in reset, causing host
transfers to time out.

Return the original error via dev_err_probe() before accessing the SPI
registers. The resources acquired up to that point are managed and
released on probe failure.

Verification
covered source control flow and cleanup, checkpatch, and x86-64 driver
object builds with CONFIG_RESET_CONTROLLER enabled and disabled.
Runtime or hardware reproduction was not performed.

Fixes: 6cf3c0f84d40 ("spi: spi-cadence: Add optional reset control support")
Signed-off-by: Jiawen Liu <liu1298662399@gmail.com>
---
 drivers/spi/spi-cadence.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/spi/spi-cadence.c b/drivers/spi/spi-cadence.c
index 50ef3a7871c22..0b9ce70dd0321 100644
--- a/drivers/spi/spi-cadence.c
+++ b/drivers/spi/spi-cadence.c
@@ -676,7 +676,10 @@ static int cdns_spi_probe(struct platform_device *pdev)
 	}
 
 	reset_control_assert(xspi->rstc);
-	reset_control_deassert(xspi->rstc);
+	ret = reset_control_deassert(xspi->rstc);
+	if (ret)
+		return dev_err_probe(&pdev->dev, ret,
+				     "Cannot deassert SPI reset.\n");
 
 	xspi->ref_clk = devm_clk_get_enabled(&pdev->dev, "ref_clk");
 	if (IS_ERR(xspi->ref_clk)) {
-- 
2.34.1
