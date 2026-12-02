Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796244063;
	b=bcA5kgQHzIM8Gscc1mlnkTfI3VttIW+m52hjylQep6JuCY3Kf6ulNJ4r9tOYK181WD9E
	 38PRbIWb5wKvIk4CIXtviyZhSJYjmxjjFs6Dhvx6pIYo719PpoLJ4vuYMrmcuS48xP5gG
	 9DH/OJw+dGW1iXbc/MKi/GXZYm6vVUX/4RlJM8Jk9qXv9WevLiyXSz2db/w8hbcgaIFOW
	 Q9NcyZ5b9xPTZOOAn3XKDV1hStg51S1AS55Cd/3KKrkB+Ijla+5h1VoqzgH03KnMSvned
	 oBTz0HwlU3JT8/9I0tUqXOrWKtrIVB0v4X6Cx/MDSdC5i1KgriWC1ZJGD72Z/AgZCNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796244063;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=2QIGB7RyM1ItL0t7wd3epQPp5qf/UlpAqAOavq34XuY=;
	b=N45tQZfrQN7zQMg89pK2NEj8w8kbXsdJH7iujPD1BZ6JsjWPgv8Xau4kZZh+pdojqgFm
	 9RLa9SqkDwJfVzO2PA6NcqlsxaryYMeMM+qtPO6kDYthq0eK+09jGk1QnbznJmoq3zU1I
	 I9jblDJI67jJoYnDKB3ZXBu2Ka/gxAbSPSHrVtaOjPdFSQgEY2K/DPHCGJDi2u3TnZGHy
	 iKb9v2EeGsSD0dZdwht8rMJyggD3hzjDZBo86GwHUyhAyAkWwBCy95/leM2OswqRCHIQ3
	 3gtiTjFZANbvLLLIY0kKRKz3oUPD5G92UdukoV7baR1l4JZVk6VNiA4kfSJaoWqVvPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BiK+c6Nm;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBA5B606A69D
	for <linux-spi@vger.kernel.org>; Wed,  2 Dec 2026 20:41:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CBA5B606A69D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BiK+c6Nm
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bb55cda775so1531295e9.0
        for <linux-spi@vger.kernel.org>; Wed, 02 Dec 2026 12:41:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796244060; x=1796848860; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2QIGB7RyM1ItL0t7wd3epQPp5qf/UlpAqAOavq34XuY=;
        b=BiK+c6NmxCIwr7IG8VwB/FuY2udZTd6Wg9BYBvLNsemBwLKjsv+1Usz9aPmLb+9ncd
         3rwskyyY3riBSy4sQ9AUrwMAWdJvNHDocW1EIpXpwDuzE7YEQfFlUGIPxKzO+JEcUB+j
         Ar057+v6ZzL1jKK8DtlKAm0TZeDJq+zXqKWhxgxz7BL8W31MuTPm+bjfWeYfxrv7NZ7b
         OXiITviU9xJolC5k/Yno8DyKahQUBnEqc4gavhdB9RsR1Rplp3cU45m+wup7bJlCZN65
         S5BvrM0IwQA7yeR9XJIhkFKnWY4CbEaqeHHUdbI1M3LkUMsN4/XJpdQ7oLrSPblLwebN
         MZPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796244060; x=1796848860;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2QIGB7RyM1ItL0t7wd3epQPp5qf/UlpAqAOavq34XuY=;
        b=1zAK4lkZjtGHdjXIgG1w50nJgzPD4Gqy0WqS71R8PFUEq80wCg4aySpmdCIFM925pY
         YK38LhqzTvfYYNqr3KI+RgHORFdCzQy/hHuBHEmYVBjHPSXjNx+cAg/uXHDdNdt2z9M0
         lY3lOA7tEg3/4Zfq9n1PrL/6fE85VUhrlOa6adox8RxEFHvu92k3I4GBCsolsttc5e5t
         Ni0LW9C9w8zE7T+FgQgz4fTIPaPGtm/nwCTR01VOKbuTV8fOF7f/P/QXk364l77bMy+x
         t3mpED3MzIk5RvoVDDznXLuiug9O9dqgoVIbTTL0l0R2SggbSBsJWfMohTDdPv64PZL1
         SBgQ==
X-Forwarded-Encrypted: i=1; AL+hErHIbWBuO/FMNSz64Ah/ZCdwylN1UKWkKJsuYtBhBrwI+qwrGZW6Z7wu/6DIqC91lCAb7bS3U08o4Ec=@vger.kernel.org
X-Gm-Message-State: APuU4Z9zvFXniDYybwCzfxgziLlxnZpDioPj30sVyJldWc7TncsBtaTm
	cEfVtg0KVqKjnwJQL8GBOaV2eFRS/sDhCQddwBYGaAfveLLwvayPaDr5
X-Gm-Gg: AZFdTZdp/ePPZKn6TCZZR0Z0BH0qGFq6hkx8zWp07K85CRNwyWSXLTuGRkmaqB334Qa
	49/t2flFxPZCNqj8GIhFj4IweCbfIgbZVdQiZw93Q+h7mIa4h2VEGQCUCVXN11PLMrpE8q6HYK1
	fMCqxgNmaHxf49MrcVdC5sF67/ATdgL24+1uJLeblHr265mXPgvktBo+o7jTinisBoRUveFtGUe
	YuDcW2+cyXrdMalAN3iAfs+lvl/RP9F/WVTpj7awgFSquhm6sZJZUWrGJYDZasCtE3lPJgWYbxK
	p+/Iuck0kNqlcAUOclVLi4wNHodjNsHpOENoHPy56HwLPAAUURnOZ4b24WZhc58RPoC4oJpAd1F
	MUtETFocWdEhN8JvvjSmUinRrM2wy5OFb7xkX4i4vHaZA0R/m3PBUady+n9kMjMAFfYeWF3/F9O
	OGk6txp0fqR3CkG/kb2U+kdskffEEAA+uzMgaORyFwVhlqqnoBQekxz6swpORJ/jAqNZxZqZa9e
	mtIGnLvnMdrcR0sgDBxf026dyY3FmddcMcNQJ5VljeI/Jdx5odb+LyCWa6XF3c5vfjJjAbj0n4K
	V9Qx5Ldal1SZRCUfEF60kGmekOZToiz75zgHYbja+J6mU0DH1KK15cbttYs+CR2WEc1B9tJXIfk
	m51WS
X-Received: by 2002:a05:600c:828e:b0:4a2:526b:d40f with SMTP id 5b1f17b1804b1-4bb88785898mr829415235e9.0.1796244060276;
        Wed, 02 Dec 2026 12:41:00 -0800 (PST)
Received: from [192.168.0.253] (3EC96E3B.catv.pool.telekom.hu. [62.201.110.59])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bb90655f5asm803940625e9.1.2026.12.02.12.40.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 12:40:59 -0800 (PST)
From: Gabor Juhos <j4g8y7@gmail.com>
Date: Wed, 02 Dec 2026 21:40:41 +0100
Subject: [PATCH v2 6/7] spi: spi-qpic-snand: use the common
 qcom_nandc_set_read_loc_last() function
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
Message-Id: <20261202-qpic-snand-use-common-functions-v2-6-5dab26aeb815@gmail.com>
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
 drivers/spi/spi-qpic-snand.c | 26 +++-----------------------
 1 file changed, 3 insertions(+), 23 deletions(-)

diff --git a/drivers/spi/spi-qpic-snand.c b/drivers/spi/spi-qpic-snand.c
index 67e8062107a51..12a0f0bdcfdf6 100644
--- a/drivers/spi/spi-qpic-snand.c
+++ b/drivers/spi/spi-qpic-snand.c
@@ -122,27 +122,6 @@ struct qpic_spi_nand {
 	bool quad_mode;
 };
 
-static void qcom_spi_set_read_loc_last(struct qcom_nand_controller *snandc,
-				       int reg, int cw_offset, int read_size,
-				       int is_last_read_loc)
-{
-	__le32 locreg_val;
-	u32 val = FIELD_PREP(READ_LOCATION_OFFSET_MASK, cw_offset) |
-		  FIELD_PREP(READ_LOCATION_SIZE_MASK, read_size) |
-		  FIELD_PREP(READ_LOCATION_LAST_MASK, is_last_read_loc);
-
-	locreg_val = cpu_to_le32(val);
-
-	if (reg == NAND_READ_LOCATION_LAST_CW_0)
-		snandc->regs->read_location_last0 = locreg_val;
-	else if (reg == NAND_READ_LOCATION_LAST_CW_1)
-		snandc->regs->read_location_last1 = locreg_val;
-	else if (reg == NAND_READ_LOCATION_LAST_CW_2)
-		snandc->regs->read_location_last2 = locreg_val;
-	else if (reg == NAND_READ_LOCATION_LAST_CW_3)
-		snandc->regs->read_location_last3 = locreg_val;
-}
-
 static struct qcom_nand_controller *nand_to_qcom_snand(struct nand_device *nand)
 {
 	struct nand_ecc_engine *eng = nand->ecc.engine;
@@ -490,8 +469,9 @@ static void qcom_spi_set_read_loc(struct qcom_nand_controller *snandc, int cw, i
 	reg_base += reg * 4;
 
 	if (cw == (num_cw - 1))
-		return qcom_spi_set_read_loc_last(snandc, reg_base, cw_offset,
-						  read_size, is_last_read_loc);
+		return qcom_nandc_set_read_loc_last(snandc, reg_base, cw_offset,
+						    read_size,
+						    is_last_read_loc);
 	else
 		return qcom_nandc_set_read_loc_first(snandc, reg_base,
 						     cw_offset,

-- 
2.56.1

