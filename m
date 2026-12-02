Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796244058;
	b=bPZd15b/VtiDBglYo/l7v67mbQVEyCohxfPolg3QKLHLqoO/6+1boOcjFQG09wUirBhb
	 god/+bfVlRN7/xGQGzYEeREU2CdtjBbqK8+oZ466r/48TOlGUdTBWeTMbCvxLMjewAUeD
	 +1xrwartjunbhoc79qcVlzt6SlppzLhyvqn8xuGKWjG/2+M4fsM/IR6eLbD3pW8+czqvc
	 tfnYl2hXoXfhM5GdBkZhF0CMB07pQiFUmicTyV3iuCTw3jEmIm+6CR3LwvVk/RyLIdh15
	 8sDBrQD+esTOF9JrH0xeVb3SMbp2Y60pA66YxTMOtOyoddxKRTr9dCMJcrUitY08z3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796244058;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=InzdEDuX6T7s7C7NL7eBAzuOyu7K5rLpQUKqCvwbsfE=;
	b=FMTGO25spclmBWai36m3hxi7muhjqF3ioCJKEcTWrfWl9NBQ+/M53Q9xDeenHOD3hstw
	 pJVGo6R0vCFBk5IvQf0om+PuYm6Op5C9Wnced9kL6m0JWxhsqDrxKCx1RhIwl9ekdZ0dy
	 dXJO1gggv+2JKjevbPAqRBHh/rB9sSwG6yBAxW+yrSkEVwpv3K89o+gFz8Va4doFwB8yf
	 eF7jfnCI3Dh0OA1IdbYyw3E9WvaGBelVSiN+4DrHW+7pa8Z+usS7cC+qSDYcXWPy9af6c
	 9LQlHnmwdUsINf0ZoVAlwkp0+6Jt9b2W2SRYdjKlzAZMMQo3ZGHmu1scq4JFnHhWNwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YdjhwjIS;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EC48606A6A1
	for <linux-spi@vger.kernel.org>; Wed,  2 Dec 2026 20:40:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7EC48606A6A1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YdjhwjIS
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4b79502c27aso137826145e9.1
        for <linux-spi@vger.kernel.org>; Wed, 02 Dec 2026 12:40:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796244057; x=1796848857; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=InzdEDuX6T7s7C7NL7eBAzuOyu7K5rLpQUKqCvwbsfE=;
        b=YdjhwjISUr4rb4o1dIrXKOLuEUjUy3AWUnSxzJEBTPi8sRBqef2qWvWyAvaoLQl7h+
         otwT931WAYmc4rnbdbsV9I9iK5PGQg7Fkmo0MH9OV4Wg3o7IZQv5ZbQ6sx79K0aed6qH
         g8Raz0nbSgF7wLU281aXuEqCxPq9Rk7vVGvYblOspbGXP923oefizBqNjRQSyiJFlOCk
         mjOwxt12vorQFmtap+w9Me9ZY18ZJ1UJ7cYZBqNBe1hXIWXsJZof8WRrL9Xz5u2M04ft
         uKB/vWIXNDj2h0igiPIhZrOUYMVXWZG78wEZyRPd//Lq4BcRxTqJMtQpiWS6kPaEEQIC
         FNxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796244057; x=1796848857;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=InzdEDuX6T7s7C7NL7eBAzuOyu7K5rLpQUKqCvwbsfE=;
        b=K686sf9BPmTmWny5fmJHhegobWdi6FATvcD6Azw79Vo3/1cb9epGm6F4yPZckK/Hrb
         wFydVDQWou4Gp/tnQv9pBE4nNv3jL/Vq/6K8LkfVAwtHJPWVRbDHSXFc+leBgKB28eC5
         hKTkLyBZYlmNqYNdi18C1/uBUH0ZmHywJoY2j2Yr1pe/tEJxbLhLOpy9b+xSxav3/Jrx
         I8gYQA0fSBa7hMIpm42whoA5bQszWYJUgm+uyDGw4JbK2NP889eE5prQe3sYEhwkZF1y
         R+5IIo23E6HCEHi1R8G1zvny8YmT2K0L+6pj1cH/pHyqyGgSuGK0KsTGxd+5ZUmrN5T5
         lqgQ==
X-Forwarded-Encrypted: i=1; AL+hErFBOxQFjz7ZrScdRxNQ62zl+Bpuv0rSYhhK8RU8klisyxHZ37jka/5wn2Qn99fcWV0qDlIfe/c6J28=@vger.kernel.org
X-Gm-Message-State: APuU4Z88dXiu1letGzkG/Eay9T3b/LzdUy9co7VZUgN/IG+ZZuHk1xFr
	OD7ADhBscb0Rdji9O9hutIBkBzGJHmqYgaw9nB5CRQC8sptkS2afYj6e
X-Gm-Gg: AZFdTZf+8sLFaH6OTxE3q0xub8/kJIVGj0HYUyk8iZS+c9nPyKLyU8gz2LSNaXU6nUx
	+I67tK/ZwuqmEJyRf+l5EXkMprHq+WawPiMVqBf/sPjyBw6hOXkWHysxKx5OEp7Ewu+WcsNXCSk
	GrXo/+lie8kMcPBN1/5Ior9qOjAidCma/oRqJR6v7zO+dp3W8O2rlvZHGVItvfNjA9A2drEDAfC
	legPk6lVYZVlPgeUmSETn4vAmETgWeHLGg0rdnS0Jl7spxWeLcTxXDhcTGplwXwgJX2il6IcZex
	zaz5XUlvC3WyfMa8y32paQVnWcPBSokD2rOGP6mc+i5V31m9i+3Llj4zD+NurcXy5UwzrVjL15Q
	MM+xhMVNhlhw/DOIERUAcXT69Tc0Hgvp28alv+MIzQQWzfSMEylDdH8viOU83ealMv8qQ5haw+p
	Az1AYa5LIhLpLRYhgHbnLiuQhR+M+5L9zUvygDjqC3xePIUtad/WeT3ZrH2S9Z+PN/DTu7wK7Ux
	UL44ZUyF1yO9enEUeFeHlEfyg+TVY9bvMX+TB3PGPkMWVmalWC/V5Qft7ljXoXqBn2kTVnJYwOP
	V5O6p/D0Q0aWqywN/3eCSUzHJXoDglxtjR0hm6/zy8u/l5AK7slY5uhjqVM=
X-Received: by 2002:a05:600c:a55:b0:49f:ce78:356d with SMTP id 5b1f17b1804b1-4bb88827db0mr878731725e9.30.1796244056811;
        Wed, 02 Dec 2026 12:40:56 -0800 (PST)
Received: from [192.168.0.253] (3EC96E3B.catv.pool.telekom.hu. [62.201.110.59])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bb90655f5asm803940625e9.1.2026.12.02.12.40.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 12:40:55 -0800 (PST)
From: Gabor Juhos <j4g8y7@gmail.com>
Date: Wed, 02 Dec 2026 21:40:39 +0100
Subject: [PATCH v2 4/7] spi: spi-qpic-snand: use the common
 qcom_nandc_config_cw_write() function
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
Message-Id: <20261202-qpic-snand-use-common-functions-v2-4-5dab26aeb815@gmail.com>
References: <20261202-qpic-snand-use-common-functions-v2-0-5dab26aeb815@gmail.com>
In-Reply-To: <20261202-qpic-snand-use-common-functions-v2-0-5dab26aeb815@gmail.com>
To: Mark Brown <broonie@kernel.org>
Cc: Md Sadre Alam <md.alam@oss.qualcomm.com>, 
 Sricharan Ramabadhran <quic_srichara@quicinc.com>, 
 Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>, 
 linux-spi@vger.kernel.org, linux-mtd@lists.infradead.org, 
 linux-kernel@vger.kernel.org, Gabor Juhos <j4g8y7@gmail.com>
X-Mailer: b4 0.14.3

The common function from the 'qpic_common' module provides the same
functionality as the locally implemented counterpart.

Use the common function and remove the local one in order to reduce
code duplication.

No functional changes intended.

Signed-off-by: Gabor Juhos <j4g8y7@gmail.com>
---
Changes in v2:
- No change.
---
 drivers/spi/spi-qpic-snand.c | 17 +++--------------
 1 file changed, 3 insertions(+), 14 deletions(-)

diff --git a/drivers/spi/spi-qpic-snand.c b/drivers/spi/spi-qpic-snand.c
index a3c921f4ff146..e9c1acc328eff 100644
--- a/drivers/spi/spi-qpic-snand.c
+++ b/drivers/spi/spi-qpic-snand.c
@@ -1074,17 +1074,6 @@ static int qcom_spi_read_page(struct qcom_nand_controller *snandc,
 	return 0;
 }
 
-static void qcom_spi_config_cw_write(struct qcom_nand_controller *snandc)
-{
-	qcom_write_reg_dma(snandc, &snandc->regs->cmd, NAND_FLASH_CMD, 1, NAND_BAM_NEXT_SGL);
-	qcom_write_reg_dma(snandc, &snandc->regs->exec, NAND_EXEC_CMD, 1, NAND_BAM_NEXT_SGL);
-	qcom_read_reg_dma(snandc, NAND_FLASH_STATUS, 1, NAND_BAM_NEXT_SGL);
-
-	qcom_write_reg_dma(snandc, &snandc->regs->clrflashstatus, NAND_FLASH_STATUS, 1, 0);
-	qcom_write_reg_dma(snandc, &snandc->regs->clrreadstatus, NAND_READ_STATUS, 1,
-			   NAND_BAM_NEXT_SGL);
-}
-
 static int qcom_spi_program_raw(struct qcom_nand_controller *snandc,
 				const struct spi_mem_op *op)
 {
@@ -1155,7 +1144,7 @@ static int qcom_spi_program_raw(struct qcom_nand_controller *snandc,
 		qcom_write_data_dma(snandc, reg_off, oob_buf, oob_size2, 0);
 		oob_buf += oob_size2;
 
-		qcom_spi_config_cw_write(snandc);
+		qcom_nandc_config_cw_write(snandc);
 	}
 
 	ret = qcom_submit_descs(snandc);
@@ -1225,7 +1214,7 @@ static int qcom_spi_program_ecc(struct qcom_nand_controller *snandc,
 			}
 		}
 
-		qcom_spi_config_cw_write(snandc);
+		qcom_nandc_config_cw_write(snandc);
 
 		if (data_buf)
 			data_buf += data_size;
@@ -1282,7 +1271,7 @@ static int qcom_spi_program_oob(struct qcom_nand_controller *snandc,
 				    oob_buf, 0, snandc->qspi->mtd->oobavail);
 	qcom_nandc_config_page_write(snandc);
 	qcom_write_data_dma(snandc, FLASH_BUF_ACC, snandc->data_buffer, data_size + oob_size, 0);
-	qcom_spi_config_cw_write(snandc);
+	qcom_nandc_config_cw_write(snandc);
 
 	ret = qcom_submit_descs(snandc);
 	if (ret) {

-- 
2.56.1

