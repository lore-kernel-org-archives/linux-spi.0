Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797411908;
	b=kbhN0wr63xzOTSshhCPwc+nERlcE7rb8HsMj06ILoOFVZMW/TSioWrgbxDyytUjw+IK0
	 FjGFh0aOV0chz3Lmk+2XOQI5ZAuFK8rnOqqfwT7phXXc4LQ+uT1IeF2iityCDfYg2ZoUq
	 wB0bfAVst21oiunpTo56yDt27mgavpl8ScxqF1jhymNRHzQAtC+b6hJtnIJ98awQTdUVw
	 9YwVUXFnNT2NuvMOpJDR8jROiw8VCB0k36aGob0u3+LS9j5aGeVr21eCt73IWhtnSENot
	 1515Z8F4MmHHomnXuvkwasCkUFwAMRDZMY279np6c/iDkOn1Z8mdjMTygNVDkEsIyKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797411908;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=x1AwWGOF4gULa2GM+y9oR/h72xr+rYn0AyVXoT7eBuo=;
	b=W0jeVC4gRIuyFLD9z2+SLa1NUv+5kkuqA5mCGvK/b3BHllRmzBBDlLdkwpM6gn97IA6e
	 ow83hFFap/wxq+0Y2QkmCP9mpt9S/DVTeKQN4t2dOCelwFaoJtCJs/r1J6r4/Y7jCX69r
	 sRbdHnPpR6BODUP05q7PlQIQoUwNdKfqzHDbUXx5XOGhmHPDLPD10gBisQ/sQ4ADvANY5
	 NYma14Xhh2UlRY3HVj13NMgg/BKEOYkxUPz0SEElXy1edLOpF5Bq2FLHxNG7oWbcHy7O5
	 yC24xMl5Q+TFYJEZ0fkEucAZuP9P6jmDYRD2psDUSsJ2SeHZr2AFZqQSvaf25Ryzryg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IixoFZtA;
	arc=none smtp.remote-ip=209.85.208.54
Received: from mail-ed1-f54.google.com (mail-ed1-f54.google.com [209.85.208.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40250606A31F
	for <linux-spi@vger.kernel.org>; Wed, 16 Dec 2026 09:05:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40250606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IixoFZtA
Received: by mail-ed1-f54.google.com with SMTP id 4fb4d7f45d1cf-6b8815693e2so1921173a12.0
        for <linux-spi@vger.kernel.org>; Wed, 16 Dec 2026 01:05:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797411907; x=1798016707; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=x1AwWGOF4gULa2GM+y9oR/h72xr+rYn0AyVXoT7eBuo=;
        b=IixoFZtAn7NrF5g4o1i8lY18j4ufJTXdDKOsEa8zUT7oTjjCeEAtlDBZKDFQiW+AAS
         RoYZrntnpTfID5NHMunkoT/GU8olD58xyn2NsAWLmFr8I9ocE3nuu3wYiG4F/wveDTRU
         o789OVnsbyzzA894mX1TFCowa7HjuzCpbZyUlQmV9XT6XHVYAVVv9PbHd8FK8aDwGMxj
         l0QZKBehSHnm+o9/xOBmmSXs+uGbFBEvJAKhCuaM87CUbd1EomqAQlBIqsV9p6B969wl
         pcBgyYxB07Sha75Yp1qEiJz+op/6gCe4xz3nvy1qLBwQpC/YOKzZqI/CZ2b3BUPhTSF0
         8VyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797411907; x=1798016707;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=x1AwWGOF4gULa2GM+y9oR/h72xr+rYn0AyVXoT7eBuo=;
        b=aGCiO/64ZW0qPTSjqnbOtozvDWKs0liZ6/FXx8H2AwmXwtLQW2Xzecwe2IL/BAMOq0
         6/plVVh2jMDMovXdZ+PH4bdb6ob5QalDBlVD03eioifFesZh835c799yPwVe2ak2Yfk+
         x/fJ8iGYOe7QFYqyMcbyaFxo+axVvinpW5UqQ7iRiWR70DFEMV5ARU8G0SLoM2ypqtAc
         llKr+74rw45cD83wOJcZaJYpQpIm9HP8uH5ae8YXXidAJAJht6YwNqPocbc9Fqnb+yNl
         XRIxjy817PAPC75VLEcWAimFaGYziB7H7FZmIfjh2rzEkhtP/rfFQeO9LQKze57b/oQc
         pQoA==
X-Forwarded-Encrypted: i=1; AL+hErEkhGg59hJEUoFCTkFz+RYRsHS4l2OO0xzbZvQMDyb6ykgeRvis7Brx+kiscD8f93FN2BJnCc/LLH8=@vger.kernel.org
X-Gm-Message-State: AB4q+uETOuM4z9dQNcrACsIAk04AnFILDc+LcXBYgrznme21MEriq+SX
	hoGFzKqlZJ1LiM6x7+Yl3bp5nEctly98wiQxLa2EAxobRD9xB2aC2ua+
X-Gm-Gg: AZFdTZcFxR5EQ07iJGeangDzG/G1ddj/838wNDLSLefrpnpXmzW7/A9m+6AHAFOzgQw
	v5Ge0h7aMNeG5dCmp9npT4hG1LjkKC9/ElAFBfN5KuYxiRBdsH6Zh/8kkR3yDnPmzlfyX6d9K8Y
	i8HJURnafMF8gW1ML9xfCK3aNBQ7Heua6Q9Fby+sS3DSQd3QTVb65NynHdvW6AI0iasN1iSzhjk
	tBRedPm67p/xxJAS9hSV4SMVMzGwClTnZLX79B0DrarOAVf26FpUp7eV14Ir1INemBfCWZtqoIY
	2GzNiXRGAi57E9VqX6JhigFgL9qFtKyn45vVrVCtmRVFp1cgEcvazupXGaikyF1hBV0Wdef68lr
	gH3MvEYxTslBFUd+X4p8GUazR3kYs/sTwcAZ8sO+1HYcdpM358SBPGmPt/Y9UuH/F4a2mxaTIt/
	cIjAIouIqJBWyMmtqD5Y0mm40IBd69vEgXs7zqwnWLm/jY8galoJFgtn44RFxmgqdDAmyiDeG+T
	XMnVv5hAb47l4c4FhnciwwkjtHBjo2IP8NhFKldFeh1uIhEvirH0BMX3eHTmu7L9+2f6gNjglTk
	9IdrNtulpeDtRojE52DiWwWIQT4hD+WGZ7E2qMY+DNCJuDrD87T51s4vF/Y1kNG+3wfE2jRCcJI
	=
X-Received: by 2002:a05:6402:4416:b0:6b7:1d67:eeec with SMTP id 4fb4d7f45d1cf-6c9615e164bmr1018131a12.14.1797411906283;
        Wed, 16 Dec 2026 01:05:06 -0800 (PST)
Received: from angelo-Precision-7550 ([45.139.101.255])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c7f27bbsm4013218f8f.48.2026.12.16.01.05.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 01:05:05 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Mark Brown <broonie@kernel.org>
Cc: =?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>,
	Daniel Palmer <daniel@thingy.jp>,
	Romain Perier <romain.perier@gmail.com>,
	linux-spi@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Angelo Compagnucci <angelo.compagnucci@gmail.com>
Subject: [PATCH 0/4] spi: msc313-qspi: Fixes for the FSP and the window
Date: Wed, 16 Dec 2026 10:04:59 +0100
Message-ID: <20261216090503.1033030-1-angelo.compagnucci@gmail.com>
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

Patches 1 to 3 fix three problems I found in the MStar/SigmaStar SPI
flash controller driver after it was applied. They were in my local
tree, but not in the version that went in. Patch 4 drops an include that
the driver does not need, as Uwe suggested.

Patch 1 resets the FSP when a command times out, so that it cannot end
later and make the next command return before it has run. Patch 2
reads back the window setup before reading the window. Patch 3 makes
supports_op() refuse dual and quad reads that the window cannot do, so
that the core picks a single line read op at probe instead of failing
reads later.

I tested patches 1 to 3 on a Purple Pi R1 (SSD202D) with a Foresee
FS35ND02G SPI NAND. With the full 16 MiB window, the driver reads the
NAND as before, and UBI attaches. With a 1 KiB window in the DT, reads
fail with -EOPNOTSUPP before patch 3, and give the same data as the
full window after it. With a test hook that reports a timeout right
after the trigger, the done flag is set when the next command starts
before patch 1, and clear after it. I could not reproduce the problem
of patch 2. Patch 4 is build-tested only.

Angelo Compagnucci (4):
  spi: msc313-qspi: Stop the FSP command on timeout
  spi: msc313-qspi: Read back the window setup before using the window
  spi: msc313-qspi: Refuse dual and quad reads the window cannot do
  spi: msc313-qspi: Drop the include of mod_devicetable.h

 drivers/spi/spi-msc313-qspi.c | 54 ++++++++++++++++++++++++++---------
 1 file changed, 41 insertions(+), 13 deletions(-)


base-commit: ee56c7448f7b745bfb97eedd199f10e0db95154a
-- 
2.53.0

