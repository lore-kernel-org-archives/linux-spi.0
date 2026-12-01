Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796124142;
	b=hi8A/8LQTuygVAgIFM7o81fa9l4x9W6DvVIUHehY4JeIVw05t5D8YOHP0YNkIRt7o6d0
	 wDFtkhRDxJlTebHymHEANerAiMh3lk6ys6hGKgMpk2h6A5Rkqj0TdxV2UfHrzanAAb57w
	 la3sishtzTh7umTE9gkeDbSYgxBK66M3hcCiTMesck/Rx/Ic1KRu6+0SE12zSKxHdmP5e
	 LP/GN1pF3+8Ur502zGwaM6B71Y8MZV9DbgoaJguOYjnO9hyLe91tJccwyEDRvQKxkPepl
	 SsccbKILKwKYUwrH9x1ESqRTKA59MpXxCHCFLtwMZPqYVGJcG2G+dBtXB2WBVuYQpbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796124142;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=+c/+spyfA8XC1K+ixJlKCT6ZljaW8jbxmAckOTjfnA8=;
	b=x3QE3QYXTGJacVLee+JJn4hdqLceG3PBrRD7VIfUkhzPWOB0AfgH+HC6YUsN0YNzOuf6
	 oWUGpSDxNlHqmnrVaFqFFBSSVpTGKhDx4XwwWMcF8UNQ59Cfa1vjcfXuVdxwUt9xN+bxM
	 84LFJlYyPXeMn5QUYQZ+Z3y56TtriUKYHj6p4/wm20G3jf/R8f22TtbwDHrrdouu5oyYQ
	 vsA3EoJpwI+S0rcoq9NwWjKF91pu7a04YIIBbwsf4QZjvI6LBHP1VfqWqMFTvKbE0jAHn
	 U6Etm+F1XSgxlEPR0ROKJO7wkfogs85dRm9v7LDM1QduF9GRXs2PLzy1Tz/8yuoRxzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FkaBkq4R;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90A2F606A329
	for <linux-spi@vger.kernel.org>; Tue,  1 Dec 2026 11:22:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90A2F606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FkaBkq4R
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4a207b02a2cso83253125e9.1
        for <linux-spi@vger.kernel.org>; Tue, 01 Dec 2026 03:22:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796124141; x=1796728941; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=+c/+spyfA8XC1K+ixJlKCT6ZljaW8jbxmAckOTjfnA8=;
        b=FkaBkq4R/tuIN0igib2ZCHRK8g18h12EMZHOgmLQSCBlsyg4oO/PRFbqBzatezs4/m
         O7kvsuawPM6/jCAvS+Y/AHPV5KHn5XWApfG3oKWA3W0Hol8xJzlax99pUUxehvJyIG5y
         w/X0KHmwXRE3Sn1Ds2k+SiPR0PsZZKOtfdveE+sHvTHy4sjIfPC8dg1mKDzka3cEcqbU
         VJNeikJ5ybNyMyauCbF/gLjjk//UpLTYyq/rGDgHBNbpRfrp1R70k48VyBnuHPT3yc05
         OkrCytmxXgv3/lfNG8vznLuupcw8Y33ODShcOf+K4B3noxEA0uZiK79GZICJ6S6m7+0r
         a+1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796124141; x=1796728941;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+c/+spyfA8XC1K+ixJlKCT6ZljaW8jbxmAckOTjfnA8=;
        b=nwrSU3wz0w2CCju7MMezD8UyZ8TXHFVIFqyNgUGGmmvtVpsitwsYAjfz0rl0bP1uGX
         MzR30J9pU55m453hhxpKiKtCtNV0X36+urcGfQmhyiQeeqBYpSMWpoyu1XSsNwZhLVGU
         xVeYVdezjP+4u1Tfm+ITa6F+NngjYPe7zT6WurkiPt3Es7CKH2uhdpIV/XoOsiQ3Ggw5
         3d0JTYVEhaHCCeyBOd2hbJYO3in0l3pVyVlsq6+xjVMNUbGJwzxLqf7HljVUj6bSuVjw
         GQKRmCqm0oP6jtZeAfgPEgXmzKKpOUBjYFXNfQuP34idsOzR+Uf0j3klGPpnKK8grz+e
         oifg==
X-Forwarded-Encrypted: i=1; AL+hErFtkxipDCdIlZfD7KPNveAqXP5txEQUWhjgfEAARr+hOT0RjUFjwnGLKQ/MnF74w49He6oNye9/jEM=@vger.kernel.org
X-Gm-Message-State: APuU4Z+GvX1gIqPvlE3xDJ9a35gB2o7h4sd/ZYDHzf17OkLxYGjjkus9
	2kg9GYW2LOOXGEgl7i0hsozwRlLi/zN+xTz6JkXNjB6YmKuuUbGe9bpV
X-Gm-Gg: AZFdTZclbpffFxdfg6PqEn4jU6QKKkAmtIjlPo1DdCNjsN3Zn1XShotWkDPGQh49aWR
	cDJxzvrUVU7+wAVP1LGCnIj1i6aRHE6+xo/qC9OXMAm0Jebpxo24itKO11uTdG9C6pa3nlWFo5f
	8cBWP7ysjHghl8cz70ldyMvdItz09Tk/8JaBmM6qZNmitJaZIbztdkZYah3M4Sas+pjjASNWFeq
	YYftzLOJvPcq+ygM0gvfVkQ9fT6x7YYoA/h2Hn4/fvKzdQ6wILWBXoypp4w35v2Tn+KS1Mhfwj1
	O2M9lqAf0l1HBQt2l4hVWvnT5Eg7hwPHs9ItUKukVB7UjNbAHd2Td419pptmsBRc8sUYu66JQ7y
	HyauaJfdDQS4ord8A5FebzX7wsYpsSOQ1W+PZEJZx5E0ia1pvalvPThXhCGDV+fWH/gx/Obg9bX
	AWyr2a2SYj2/WCAwqWQ1Ta+DVLUrgPePDuPq7dez504JvjZky9KI0MpbtQtY2rv4wXfWKYxmL9X
	UMcrqldL2RmtacyHS964g9wpYqqmYEMPw2SlfTn0Ulsp27gY3c4QGAr28gPKwrB1GZ5aHfH1hl5
	e89QS2EyEdgj0/TFDGCXTbmL/JzVWX/1pFMf6S3pVYHp1w8=
X-Received: by 2002:a05:600c:4f4c:b0:4bb:8503:69f4 with SMTP id 5b1f17b1804b1-4bb888097a2mr887926765e9.5.1796124140901;
        Tue, 01 Dec 2026 03:22:20 -0800 (PST)
Received: from localhost.localdomain ([2a04:ee41:4:b2de:1ac0:4dff:fe0f:3782])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884911e3sm1240269485e9.6.2026.12.01.03.22.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 03:22:20 -0800 (PST)
From: Anton Protopopov <a.s.protopopov@gmail.com>
To: =?UTF-8?q?Jonathan=20Neusch=C3=A4fer?= <j.neuschaefer@gmx.net>,
	Mark Brown <broonie@kernel.org>,
	openbmc@lists.ozlabs.org,
	linux-spi@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Anton Protopopov <a.s.protopopov@gmail.com>,
	Bjorn Helgaas <bhelgaas@google.com>
Subject: [PATCH] spi: wpcm-fiu: Check the error of the SHM syscon lookup
Date: Tue,  1 Dec 2026 11:34:05 +0000
Message-ID: <20261201113408.342584-1-a.s.protopopov@gmail.com>
X-Mailer: git-send-email 2.43.0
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

The syscon_regmap_lookup_by_phandle_optional() function returns NULL
only when the property is missing (-ENODEV). On other errors it
returns an error pointer. The wpcm_fiu_probe() function stores it in
fiu->shm_regmap and wpcm_fiu_stall_host() checks only for NULL. It
passes the error pointer to regmap_update_bits(), which leads to an
oops on the first operation.

The lookup may fail with a correct device tree too: it returns
-EPROBE_DEFER when the hwspinlock of the syscon or the driver which
registers its regmap is not probed yet. Return the error from the
probe, so that it is retried.

Fixes: 1f8811a2613e ("spi: wpcm-fiu: Add driver for Nuvoton WPCM450 Flash Interface Unit (FIU)")
Suggested-by: Bjorn Helgaas <bhelgaas@google.com>
Signed-off-by: Anton Protopopov <a.s.protopopov@gmail.com>
---

It's one of three related changes, but for different trees.
See https://lore.kernel.org/linux-pci/20261127101915.1348807-1-a.s.protopopov@gmail.com/

This applies to the for-next and for-linus branches of
git://git.kernel.org/pub/scm/linux/kernel/git/broonie/spi.git

 drivers/spi/spi-wpcm-fiu.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/spi/spi-wpcm-fiu.c b/drivers/spi/spi-wpcm-fiu.c
index 884e5042bad5..6dd77a8de00b 100644
--- a/drivers/spi/spi-wpcm-fiu.c
+++ b/drivers/spi/spi-wpcm-fiu.c
@@ -464,6 +464,9 @@ static int wpcm_fiu_probe(struct platform_device *pdev)
 
 	fiu->memory_size = min_t(size_t, resource_size(res), MAX_MEMORY_SIZE_TOTAL);
 	fiu->shm_regmap = syscon_regmap_lookup_by_phandle_optional(dev->of_node, "nuvoton,shm");
+	if (IS_ERR(fiu->shm_regmap))
+		return dev_err_probe(dev, PTR_ERR(fiu->shm_regmap),
+				     "Failed to look up SHM syscon\n");
 
 	wpcm_fiu_hw_init(fiu);
 
