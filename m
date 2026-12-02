Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796244056;
	b=VnUDr5QM22NmDa4r9qpHf1EiCWHJAPxPyHmsJnTWmLEegX36nPQ9NJZ+IXvWM6g3QhF7
	 u2l2lgaPWZ6Vf6w+w0/KYZgnPMQzhrUr7BBoli4cmMrlBiX94s2c1dRtOMHvw7tGUWGIX
	 FqJNwHJoQAXM0j6OuBf0akXPn8bevGB9osIpUFmfOql9kATcUiFhqs4xXLC6otjZ/nHIF
	 9dl7TRsprzuY6vCi1v7aI1FzPIfYi4vn/PYDYwAYh+eS60R6XOBBMU27qYPfR0Mn+IDeg
	 U2SO2/2GIQeXPs/9OG4/9XrB7iMJcOzlEsomAcWjUsSxjsDlC/gGy51UCnLR4OwBZZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796244056;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=KEj23K3Zm/FUcPLxtc7v9hmWP/Fx8LrDIZcE93PRaVo=;
	b=mLXlxd4aVl++sSNmVtgkTI7grO7KfCNIQO/FhnWYdduAy9QBOlNbEqow7Fu4NmfLa/CY
	 HfjNR6NhlOoha3PsGM/VQewlhVm1mCaSSh9/z7HGFrNomxbPXJY8TedwqdUxMgZH7++HP
	 IsH+O3ehwu3gsRp6rXobC+XIY3tXBV1nu/MgdqvWWPvs6xauj2aALK+xP7E64cf8+7mkR
	 Hx1ZuqsOlY4T43S5i5c1zItTld6rNndga1cI8/PmY4zZHhJhjcYe1RUECxBE1E6agL4yG
	 XFvKFz+R6k+pFxGjpFyK+ToPE6WFuyTIUPhde8lAN4pX46Rf8x0a/mAZQIqV2XkQglA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="x+M5/muj";
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E500C606A33A
	for <linux-spi@vger.kernel.org>; Wed,  2 Dec 2026 20:40:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E500C606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x+M5/muj
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so108816135e9.3
        for <linux-spi@vger.kernel.org>; Wed, 02 Dec 2026 12:40:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796244052; x=1796848852; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KEj23K3Zm/FUcPLxtc7v9hmWP/Fx8LrDIZcE93PRaVo=;
        b=x+M5/mujtAX/hvnbTuWd/YJdmnZWNTlJg7wxfatTzVyQfM3SRN9Ad38V2ASImDW3Xt
         QCGti/CqByYxfc1LDOHQFmNE3kdbjT5uxIx1fKVwQy0cvH+MJkayI/4xbyMJ70WSmO3K
         yYO6iK+2LMkkNa6uZdq+3W44OmHSRKL/xumBYnp8g4HYU5meZeJ8ImDfj9R7uGlsbpMO
         wGZ7u9FLMMkP60kbkOgndqT9rrEYdRHcOfiMiZ1TqWVykSaBEmJpb+siqmRflb+6M07r
         pRZmBnnSuJ4H51CdPlSK7zRB15hbOJFr22naGXVnR9kXwib+gm6SqC5C7czxtxzT6dYM
         DFEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796244052; x=1796848852;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KEj23K3Zm/FUcPLxtc7v9hmWP/Fx8LrDIZcE93PRaVo=;
        b=mGGeaOlzAas4+H+5D0GjtNKauAH4R5ZUcl8h6I4yZXtJrf2iMNQ9JdqRsjmff15qkC
         xTynEcU8HbX6LZpOp4IQ1r5ZWiz8PVxtNCiso6Y0MWgBZKJvoqEeN1YH4kfci/8ecKCg
         w6lISlb6izPLLp3yDZbZcR6lZGUacyEbKoW70pXFgmHyHZe2kFTzeC5Dg/XPOiGq1O9h
         7THGzhH7p9Fp8NJuy+TVd0eGoXmER1sQyaYofZvYCJfWpCRhtL6HrFX1QFEucQtpJmhE
         03/lz+FUbVuFIpJbw0p6REH8mfWdAkZCngbo8ERn4eMEimyFupycmGMIWm6SQFGHhweC
         ASDQ==
X-Forwarded-Encrypted: i=1; AL+hErEtMpGL3f6TVsgRJikkD1sZSm7hM7O9qGedh/ZWEtwR91Kqb/fwSUAuvAAMdDfMl3Y1mw+QhATpUcU=@vger.kernel.org
X-Gm-Message-State: APuU4Z9MiP6aABpTDTQ5x3L4Y18O9tBiJs4lBwvODIcu+cU+ihpZc1KF
	Z+yRIGsrE47pqug1KyIKO6kpXopJJFuSSkxC/ZoRYrb2mU4zRBHbFXrO
X-Gm-Gg: AZFdTZd0tozKvxCN/KqPeD83vjPa+2dpGACQHgRNITvCXiN7qD/hBCOxx1sPU60XCIE
	1akVz5Q3bgE5Tqb3AYDtdZHQ2bmpamGHIA/QITNAp+rGqxrWt5NPbSCc9I32/MyhZBvfoMvBWgf
	qsFct5K5+dQQBN0wxJYbylI9hSbUcStLZGVnqlteeZjNsoSk9AmuGkhPz/7YFCnVjEMoAl3k71R
	UMht89wBpctxV5qgUdQi4Tazb0f3wq0uZ47boFI8A5nJAhu98qPTmgCIkh79tuVgcipSAOaYGwQ
	ADMreJFPEJIN781P2zwi8y/rS3C8NatPMmlzH71/aoIrqG8uk1Ec61nlTiCL+McsXuuYY9MvBJM
	5infntMi8M45ai5djBYChEY5SaKYp0bQbuepqjH0ZKLcChyAtx8LiKtxVXHPWWvT2F37RxTtorO
	pbqfjGLMGE+yqMOllHFXRu6q+ME4wEVuFM9ODiu4oiv0UmEjCWFKRKRIiWno1GExn7V7seAbr4o
	8TZOlqA/JmXOYPVFhIhyG2qjUB+fvzhUZ+vKOxsfV167Eoa2u8Z3GC8Bv8JiNhJHa36osCnkOAk
	4q0UBJ/dwRxF9osmd72yUFDdgfVFBMTTLhb/9jZCAvT6xxUbhdik3n2uj0NE8jth2AhBK5FFsZG
	r5mfJ
X-Received: by 2002:a05:600d:82e4:b0:4bb:6847:7927 with SMTP id 5b1f17b1804b1-4bb8882677cmr845372235e9.7.1796244052362;
        Wed, 02 Dec 2026 12:40:52 -0800 (PST)
Received: from [192.168.0.253] (3EC96E3B.catv.pool.telekom.hu. [62.201.110.59])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bb90655f5asm803940625e9.1.2026.12.02.12.40.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 12:40:51 -0800 (PST)
From: Gabor Juhos <j4g8y7@gmail.com>
Date: Wed, 02 Dec 2026 21:40:36 +0100
Subject: [PATCH v2 1/7] spi: spi-qpic-snand: use the common
 qcom_nandc_check_flash_errors() function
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
Message-Id: <20261202-qpic-snand-use-common-functions-v2-1-5dab26aeb815@gmail.com>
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
 drivers/spi/spi-qpic-snand.c | 20 ++------------------
 1 file changed, 2 insertions(+), 18 deletions(-)

diff --git a/drivers/spi/spi-qpic-snand.c b/drivers/spi/spi-qpic-snand.c
index 6cb6e02d2498b..1f5d67c9be36d 100644
--- a/drivers/spi/spi-qpic-snand.c
+++ b/drivers/spi/spi-qpic-snand.c
@@ -603,22 +603,6 @@ static void qcom_spi_config_single_cw_page_read(struct qcom_nand_controller *sna
 	qcom_read_reg_dma(snandc, NAND_FLASH_STATUS, 1, 0);
 }
 
-static int qcom_spi_check_raw_flash_errors(struct qcom_nand_controller *snandc, int cw_cnt)
-{
-	int i;
-
-	qcom_nandc_dev_to_mem(snandc, true);
-
-	for (i = 0; i < cw_cnt; i++) {
-		u32 flash = le32_to_cpu(snandc->reg_read_buf[i]);
-
-		if (flash & (FS_OP_ERR | FS_MPU_ERR))
-			return -EIO;
-	}
-
-	return 0;
-}
-
 static int qcom_spi_read_last_cw(struct qcom_nand_controller *snandc,
 				 const struct spi_mem_op *op)
 {
@@ -662,7 +646,7 @@ static int qcom_spi_read_last_cw(struct qcom_nand_controller *snandc,
 		return ret;
 	}
 
-	ret = qcom_spi_check_raw_flash_errors(snandc, 1);
+	ret = qcom_nandc_check_flash_errors(snandc, 1);
 	if (ret)
 		return ret;
 
@@ -830,7 +814,7 @@ static int qcom_spi_read_cw_raw(struct qcom_nand_controller *snandc, u8 *data_bu
 		return ret;
 	}
 
-	return qcom_spi_check_raw_flash_errors(snandc, 1);
+	return qcom_nandc_check_flash_errors(snandc, 1);
 }
 
 static int qcom_spi_read_page_raw(struct qcom_nand_controller *snandc,

-- 
2.56.1

