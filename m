Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796107957;
	b=RXDOsOYQB+imdYCpu34PiBu9HOgBTSdp6TliB8StqYuuKGwEgXpjFNKi4pIkljHwuhVg
	 huWQRc1osLO6Ay5Ug7BxPpcalAtRe2VTtLGcXLDmrv7+4AquACfhIUwGMtHP3+smvdJcu
	 03lX0I8nZkL/WWSjbo6/wbbhI2tZ4Ke8RO7GXUo/l7DCjTnz2vO2tUNDB9qRVN8y7pDnJ
	 8ZYTqUqvOSu419qWCyLFa/p3y4d17/3p2saGr17pdWQJzpl9BYSc38tMITdurnSZjb8Fk
	 BDR9SGihBns3QPrL1xYOzBcZ0GXV72mZxtnJ4rJII+Ri3sHBfrVMuOkwtEYQvtyR6FA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796107957;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:
	 X-Google-Original-From:Received:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=m+U5cWCJUIVKYCbZ7f9frGv22lJpZ1FSkHbQki+Cg0U=;
	b=z1V6UoBPRaiWsZsQ34Ewjgl2ug1AgaeGsQn7bzkrY/Q/j3innLqOc09sAh2wMmVdKTmO
	 iBFMgu7NrVK12GJh6FpCH+L6luQ03mMVA6eqQOjgnh6WjWqjcIih2QFjD9d5jWN2p83aN
	 bEI3eiLX+O++B37hbGjgdS/ivr9Zdhl8d2kO5rO/S/YN79omoHiQe/Um52VpbI5GNJEXq
	 Tsojj2u8qfuVUXfwiVnvtBZr26yobmQSLu6/18Z/Rwof/BmVaC1g6uVetybjfwC4QmuQw
	 hZtjhWHnpAVX1Fra/RJYblB2jEVA+Lv/6cRq+JIlWL+zAccw/vG/SI9dDzPd6rGkFAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=alw2LhCU;
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E4B4606A689
	for <linux-spi@vger.kernel.org>; Tue,  1 Dec 2026 06:52:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E4B4606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=alw2LhCU
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f02ee04378so88751865ad.1
        for <linux-spi@vger.kernel.org>; Mon, 30 Nov 2026 22:52:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796107954; x=1796712754; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=m+U5cWCJUIVKYCbZ7f9frGv22lJpZ1FSkHbQki+Cg0U=;
        b=alw2LhCUFkmk//KGuoYvWWOatYF3+pvW/TT8mSsaClukyQT66H5PFTr2ptdoRMl2cc
         cMItsHy7ytT0UetfckHFgd4yFIqVLunKVyi0zcwcPm4RoSoM0Bqt+NJgc83ULEWXGiPX
         8CP74PyvIXcS7/mFpyHBv3QvOPvt1m818cHMzAGl4Vl9fVnQThzXpQ2hvRueyMrak50N
         cf01RMKLJv0D0WWQwQ5DLMpvKaBFhOwUGTquz06Os0Yv/yCq17UNTszLcOT1X4k2qZXN
         zcjj2fhOKNB1tzHEqmBxEuZysM4B9DFdTfosbv6UbyclfWbLaUG7N4fmFmiy6OKkqUwv
         ZDmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796107954; x=1796712754;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=m+U5cWCJUIVKYCbZ7f9frGv22lJpZ1FSkHbQki+Cg0U=;
        b=uG2OSLgh08n/kXmLFus75NxWiIFC9ftk/hmLNot4B/1hlWP8TmoLKVgw3G/h+K9xT6
         QI+9YRO72F2meejOoJZhQnf8WifflZOQqtOScLB+mcxUnMnGOqi0z7xZRsix1UpO/h1O
         1xgaYMf/v9zEkTuHNTuRrHdl6uN20Dad+XcukM0pWeQMQs3KM/zFt45HRK6/186oyQJM
         G9CvrwJ7lXMVm8RK4tt/yWHC2FyvbvrULqijnnMkxWaWkJOElKL2xwgStjZQF1OF9+ZZ
         n7fBRmr/tIl1AR93q/ZreutlQ6Mb7URxF7hJ77siKxsp2Wl7AUyD8iGOiDoX3byYY3F+
         asQw==
X-Gm-Message-State: APuU4Z/AvqcUVEdNyseuD1Pla8yWM1wiryF/WnWQCeEK2gYPZPFDgXTG
	EkNY/tokgoFAtNqA2O0q/USVtsTp7FNSOUvGkuR2mmpqtSAUexoxnKZr
X-Gm-Gg: AZFdTZciEIs1rLAODa/iptUQpcgDnA07HANz4z3+CJ95uTZyF2ODX0Ywbkxg8KfX6tk
	/MrbPSkh4/b/oSfDQlRWQ+1eCf8xNTE2onv8Qtf3Fi9j9tyrbOWmcMr00wE620ecAkguQejo270
	A3nusex8fF1/HiSes/NXykPC8sq5hK58+RsoirC2xhEuaJBREEuqjUt4Hy4CDYSDAhjY5z7890g
	mloH1O4jX1ck5j7Z9a9VX/BcWpxm9V8vDQg/TFSBoa0Fff0RNjnKa+kLQv9teT2PkxmG1mXYWwV
	4eSlpQAtaB74z/RGoqus/a5VNrPo+/UC061NUfWxkvuWX6t78l5RB2aeVYoQIv6WNLCJur2JGZO
	JTiOE3H9bJ4Bf+PqrTz6OnWJqDCTvzhHJ9xgbt4CrZr/W1bgg9Sn788UKgas7+rHXGFF+a1iFJg
	v7HH26MGZ88DR6f1os1qHhb5+B/gN2nHx2JQR7DYwRiOcA/dU7wuk/dQj1G2yT65kNhAIW3xdX0
	1lYGl6yjsVb/yfWzODdQd2SoIKdGZ3xb0swlZfDSCobbRBwG7Rm3NOqO5tn1EbMOoT8ZnqDD4vT
	4POt1ffBaiJGZzCjpjSy/xHmDVf1BL7jMIgcZey2ST506Lp6NQ==
X-Received: by 2002:a17:902:ea01:b0:2e5:98d7:8202 with SMTP id d9443c01a7336-2f03f1cf4f1mr383216995ad.13.1796107954270;
        Mon, 30 Nov 2026 22:52:34 -0800 (PST)
Received: from twhmp6px (mxsmtp211.mxic.com.tw. [211.75.127.162])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f0c1430b9bsm120801615ad.0.2026.11.30.22.52.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 22:52:33 -0800 (PST)
From: Cheng Ming Lin <linchengming884@gmail.com>
X-Google-Original-From: Cheng Ming Lin <chengminglin@mxic.com.tw>
Received: from hqs-appsw-a2o.mp600.macronix.com (unknown [172.17.236.67])
	by twhmp6px (Postfix) with ESMTPS id CF7324168D44;
	Tue,  1 Dec 2026 14:52:30 +0800 (CST)
To: Mark Brown <broonie@kernel.org>
Cc: linux-spi@vger.kernel.org,
	linux-api@vger.kernel.org,
	Miquel Raynal <miquel.raynal@bootlin.com>,
	alvinzhou@mxic.com.tw
Subject: [PATCH v2 3/3] spi: spidev: Document SPI_IOC_MESSAGE_FLAGS
Date: Tue,  1 Dec 2026 14:52:02 +0800
Message-Id: <20261201065202.2667609-4-chengminglin@mxic.com.tw>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261201065202.2667609-1-chengminglin@mxic.com.tw>
References: <20261201065202.2667609-1-chengminglin@mxic.com.tw>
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

Describe the flags field of struct spi_ioc_transfer, SPI_IOC_XFER_DTR
and the SPI_IOC_MESSAGE_FLAGS request, including how it differs from
SPI_IOC_MESSAGE and how it fails on unsupported controllers and older
kernels.

Signed-off-by: Cheng Ming Lin <chengminglin@mxic.com.tw>
---
 Documentation/spi/spidev.rst | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/Documentation/spi/spidev.rst b/Documentation/spi/spidev.rst
index e08b301ad..5595629c2 100644
--- a/Documentation/spi/spidev.rst
+++ b/Documentation/spi/spidev.rst
@@ -112,7 +112,7 @@ would expect.
 Standard read() and write() operations are obviously only half-duplex, and
 the chipselect is deactivated between those operations.  Full-duplex access,
 and composite operation without chipselect de-activation, is available using
-the SPI_IOC_MESSAGE(N) request.
+the SPI_IOC_MESSAGE(N) and SPI_IOC_MESSAGE_FLAGS(N) requests.
 
 Several ioctl() requests let your driver read or override the device's current
 settings for data transfer parameters:
@@ -189,3 +189,11 @@ and bitrate for each transfer segment.)
 
 To make a full duplex request, provide both rx_buf and tx_buf for the
 same transfer.  It's even OK if those are the same buffer.
+
+Each transfer can also request a Double Transfer Rate (DTR) transfer by
+setting SPI_IOC_XFER_DTR in the flags field of struct spi_ioc_transfer.
+The flags field is only honoured by the SPI_IOC_MESSAGE_FLAGS(N) request,
+which otherwise behaves like SPI_IOC_MESSAGE(N); SPI_IOC_MESSAGE(N) ignores
+it.  SPI_IOC_MESSAGE_FLAGS(N) fails with EINVAL if a transfer sets an
+unknown flag or requests DTR from a controller that does not support it,
+and with ENOTTY on kernels that do not support the request.
-- 
2.25.1

