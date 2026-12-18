Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797587645;
	b=V6k4oUigBXdaViz/NF6LG7SfImqXjBeW1o2kTb+kebcRFDa4xn+lM0oo5Nc3s4Hga8Iq
	 T3MCuRAnVT3Wu19j/bw8/D/DRDmTqD0xCu+OE+euYinZHYj1vxN6PcpqQGB66cvGl7dxz
	 WUdGqeht6SUyP8tG+P3Ni8f2DCLNxqHUUf99O85nhrFePcdhRSQCfPBtg7+ceC2EVY/qD
	 p1Lur+l6WHrl0lSPj7CoGWm3yEf43us9QWuGIzkiGXBLMcxHbyMWl2vZgq/J5a3+Q5EZI
	 d1L1iDNZUXBhYAlZZil7Zz09rsEyIl3RFL5nnT8RrWTs8XRFQgTMSRIAw+RfYzDrb6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797587645;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=+I2Ju61BGp4IrMZh1GLHqtwG7KDfSHE4ldKvmeXqGsY=;
	b=y7FKvrvykitSNDrsT+Sz01WXK5RQhQrSNJF/RtwY+yqHqFsiU76MKbtD6UMgeh7AoqK/
	 XRVXXNVEFzWTvXeOlOxCNh6IM/5iBCDU1UIF7v+66E0atJVsORUajqANuhvXRIY9EwxsZ
	 5z3Zah0vX2Pmye9o77GsgVtDiwFBYW6Aq4NkjXBXPM6MNQgW0Gyd4gsu45VeNvtSg3Hxb
	 rx33d6BNO+UOEAyihcFffur76Vhpp7XibIJze3soPdWNzeBU7Ugn+0sEqMS6FMudBap3Q
	 88WYEGJYYYVDTeNF6DML2gg68LZgK8VIcMfMSx7yGEcSNDH6FfxeKlxylylH2jbU0HQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wkennington.com;
	spf=pass smtp.mailfrom=wkennington.com;
	dkim=pass header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=JxkaIRxK;
	arc=none smtp.remote-ip=209.85.214.173
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73E5F606A687
	for <linux-spi@vger.kernel.org>; Fri, 18 Dec 2026 09:54:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73E5F606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=wkennington.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wkennington.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=JxkaIRxK
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f55eda5cfbso5261105ad.3
        for <linux-spi@vger.kernel.org>; Fri, 18 Dec 2026 01:54:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1797587645; x=1798192445; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=+I2Ju61BGp4IrMZh1GLHqtwG7KDfSHE4ldKvmeXqGsY=;
        b=JxkaIRxKMLgFcu0yae0omfS+z+cdbImXw8jnwXhfj/aVLnOUU4HaI8Oyrg18p4+TxD
         5CYslRCmeI7Rt2ogIDW3uIyfH9qALayTfXX9aJA55gQNUuJOeClJUGsC+QaupyPHuzki
         tKDzfVw3d6A04R5LGdNChmRK4vxHFcCBQGTlH7HW5lme0gVIGaFiTzZxAVmqFl/Iz44T
         AckIM7x+iUesIzt3Doo0YvGNuSE7/DklMMlDnuCjaCQpX8aGLKX2S35GELdjCust/6q+
         dPqqU9Rdj3zi8vtX+v+VeF5WqiO/KWRjkAIDw5bToTt9Hfuyfxj6VPmmZA7rAmuTwtbw
         2RFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797587645; x=1798192445;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+I2Ju61BGp4IrMZh1GLHqtwG7KDfSHE4ldKvmeXqGsY=;
        b=ks0imww+FgIFAeiO/9kZ+jAJ/spVu6aRw+jxuTMHmX/XtHcZlY8xuJ5/TVUNokJ+VX
         6AjYnwW472q2q5WyIi0cEJ+DKbrTeebN7HTv/SBOkvbHHybzKycQSbGPTqgJSj1uB958
         UgRftaC/gkrCNx6SLtznq3EnA1GBjv/VlvA65Wsmf4GPPsDR8gzONfOMCFjuXfzqK9iw
         UdGDckDLIur5FgRhLNBT9IeDzmO8L7bhHH7ow2xRIj6E0RSSjGOud97NEUccwe/xdxBm
         1HJz2ksgcXDKykk3ITVB1G0e6SB2D13jctRNg9J8jOIhVxXtEsgUYSrndxkapEcDgRAq
         Mg+w==
X-Forwarded-Encrypted: i=1; AL+hErH1/pLbiDwmfGWdPWSofX57tyERt3Jg2Ujk8eIKbfHH6n6cZJak/EZ312wq91L1MCVj/oEN6i7Wbz4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHkIM4a/eujOtWpPaFm+Fs6I3zxnC3uUlY3CeJVWHrPKVn9v/xS
	c4kqlDULvHp//o09/BVASAc1JuSRkFy6Qn/oZ1T9RHmzp/EEnQut4Fm4mW8EpkKP7Tk=
X-Gm-Gg: AZFdTZe/48FMJNHrT8YsZrQobaap0btm10+Ay1SMwklrYJm742OVuCZ6ciKcbr//9Wv
	+4IcrNg02e6c0VCC3Am4B+cbgQGAd+UP+rPXXtk00/DP8bdKfWO12WvdI33UQmcEIBK1WxjEnXw
	C1bPJIACO1qj4vGXIMiEuhC3elRs8eoIDsXLNoc33S95eCgHsOEtRvl7GsnyWdm09duAvIseRA2
	rm/hLTZzJ7xq6tKgsInmg3Y9pqXt6u9KSd4JXj2+2+x3+TqHZ1peddlO7J3GwVB68xdkOn65RpV
	VDqCJbY4e3WF3lg/xtgLMwjWPMUkFy+w9lEaSQnymUjr4jlNEY2vt51lyJ3RKqYybfmh7Cf/9RP
	3BnqYIMzObgJqU4Lh058Nmo4Jl7sLir9GwMoy+x014JeN460fqlCNYWegk6h9lO9iLU7eYmes8B
	Q/Uyh5+cZ2hwqjVtRqboDE6fwDQbmU40C77H38RfjnuE6v+WRWbno5aYTcIQlyLxqLzDMLX42aw
	Plz7+QCQ79NX3lwMBIkD8SzdBhW5oNmEP+rbD13UYrELuMRk7PAeHbsPYrGF85+KGa8gZh88yKj
	tTSXWe30koDAmmj1NKG2+fhe8E0sApRVhnwW3ZvC2Q7hhrk98JxyyLOuU+GZwnnkEvgeOBtbisi
	uWbD78P5ny4XulLpANzUziZw93trte8qlcV4T
X-Received: by 2002:a17:902:ce0c:b0:2ef:ef0e:df69 with SMTP id d9443c01a7336-2f56b65f831mr13726265ad.36.1797587644681;
        Fri, 18 Dec 2026 01:54:04 -0800 (PST)
Received: from wak.c.googlers.com.com (115.163.82.34.bc.googleusercontent.com. [34.82.163.115])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509b9adbdsm92605955ad.49.2026.12.18.01.54.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 01:54:04 -0800 (PST)
From: "William A. Kennington III" <william@wkennington.com>
To: Mark Brown <broonie@kernel.org>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Avi Fishman <avifishman70@gmail.com>,
	Tomer Maimon <tmaimon77@gmail.com>,
	Tali Perry <tali.perry1@gmail.com>
Cc: Patrick Venture <venture@google.com>,
	Nancy Yuen <yuenn@google.com>,
	Benjamin Fair <benjaminfair@google.com>,
	openbmc@lists.ozlabs.org,
	linux-spi@vger.kernel.org
Subject: [RFC PATCH 0/2] spi: npcm-fiu: speed up and bound addressed UMA reads
Date: Fri, 18 Dec 2026 09:54:01 +0000
Message-ID: <20261218095403.4156599-1-william@wkennington.com>
X-Mailer: git-send-email 2.56.0.567.gdb80ae8cd5-goog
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

This two-patch RFC reduces per-chunk overhead and bounds lock-hold
duration for addressed UMA reads in spi-npcm-fiu, without changing
direct-mapped reads, SPIX mode, or SW_CS behavior:

  1. Hoist invariant UMA register setup out of the 16-byte loop in
     npcm_fiu_read(), access the uncached MMIO registers directly via
     helpers under spi_mem_access_start(), and defer ktime_get() polling
     to every 64 spins.
  2. Implement adjust_op_size() to cap addressed non-SPIX UMA reads to
     4 KiB so SPI controller locks drop between chunks and upper layers
     loop across smaller ops.

Sending as RFC ahead of the v7.5 merge window for early review.
Feedback is welcome on whether 4 KiB is a sensible default UMA read cap
and whether the direct MMIO polling helper is acceptable under
spi_mem_access_start().

Target tree: broonie/spi.git for-next (base-commit below;
drivers/spi/spi-npcm-fiu.c is identical between v7.4-rc7 and
spi/for-next).

Runtime testing: tested this exact two-patch revision (without any extra
spi_nor_read() yield patch) on an ARMv7 NPCM7xx board running v7.4-rc7
(CONFIG_PREEMPT_VOLUNTARY=y, SMP) in single-wire addressed UMA mode
(direct read disabled). Verified npcm_fiu_adjust_op_size() ran 1/1/16
times for bs=512/4096/65536 and passed 5/5 SPI-NOR SHA-256 slice checks
against the raw image (64 KiB at 0, 17 bytes at 65539, 65537 bytes at
65539, 131073 bytes at 7012359, and the full 44,630,016-byte rootfs at
5963776), with no ETIMEDOUT or kernel warnings. An earlier pre-split
revision of patch 1/2 paired with the identical patch 2/2 diff also
passed 256 KiB at 5963776 and direct 17-byte reads at bs=1 and bs=17
(8/8 SHA-256 checks) plus kprobe argument traces (addrn=4, dir=1,
nbytes stepping down from 65536 to 4096 by 4096). Not exercised:
zero-length addressed reads, -ETIMEDOUT timeout path, SPIX mode,
direct-mapped reads, SW_CS, and multi-wire UMA reads.

Build testing: compiled drivers/spi/spi-npcm-fiu.o on spi/for-next after
patch 1/2 alone and after patch 2/2 with ARCH=i386 W=1 KCFLAGS="-Werror"
COMPILE_TEST=y CONFIG_OF=y CONFIG_SPI_NPCM_FIU=y under both CONFIG_PM=y
and CONFIG_PM=n (0 warnings), and cross-compiled/booted the full kernel
for ARMv7 (NPCM7xx) on v7.4-rc7 with 0 warnings in touched files. Not
compiled for ARCH=x86_64 or ARCH=arm64.

Tool-assisted preparation: Gemini assisted in porting the downstream
changes, splitting the patch 1/2 helpers, drafting the commit messages
and cover letter, and running checkpatch.pl and the compile checks.

William A. Kennington III (2):
  spi: npcm-fiu: hoist UMA read setup and poll MMIO directly
  spi: npcm-fiu: cap addressed UMA reads to 4 KiB

 drivers/spi/spi-npcm-fiu.c | 165 +++++++++++++++++++++++++++++--------
 1 file changed, 131 insertions(+), 34 deletions(-)


base-commit: 7127d054230cd6f1a73cff7a229bd3cb086f8fde
-- 
2.98.0.rc1.299.g237ac43ce3-goog

