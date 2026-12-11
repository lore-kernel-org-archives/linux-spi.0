Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797022147;
	b=dyVLZ5zBlEyqSUaUXHmXcfVeRQlqbjsZDBvKkEgYBlmAzfszOsPBx6DgGJTtqQwr/TA+
	 r/6HtMhgRpda0w/ZpB4okkTa2UnXQdJbdvAoetBPX8aHM92gJT7m3byChV4r+jVwyGG+M
	 FGlt5G8TMnpuFd45l7Gh4bc6Wk9Utx3kxRVfZKV4FNFmLj0x0SKhwPEdpTVU0biioJhaX
	 pqeJlecr7SdEE5zeo5dyjcNzhhiGM4s6EGTiUnquXFXLPj741syJhSrS6E/N1qJq4+/qw
	 37A+05SXvLFZpNmtScgMS2ljz5Bdmo2WVxhWEOpAdrXxyX15D+RrqKatyjnzNv8Vgjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797022147;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=YsuZp7u9AnYG/8askYsxv54R5n8vbjaTDLNb5ASvVfA=;
	b=B1jwdOu9pxO/PUaE+7V0qe5kXUbVM20beQjM5T1VibvvnQVSZBAOlohuqIDulaGygnT4
	 7NMo+wB9ArIT96DhIDGqDYrvuZ29nLxAp5OTf3Ahai0mDeXaJmPgqoyx7ri9A6HSMnIsq
	 gsFTyVfeqjsMTLHmooCpakE983S78K8eIgseXNC7kRZK5J+61jhsS6x6bsJqJJosgBvil
	 TYzZFx0UNduFTP3HrRunbKUX7vyRWEtiY0dCtfOtoHPVH0xU1/ByWiLmVv23KeGBSBGid
	 Gm/260KBgCn8p7bRJX0f8GWovYPPSrNjJ3U1jB4GsInEnVKLIO57idme0HPM0G29wHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jBDh8Wla;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38964606A31A
	for <linux-spi@vger.kernel.org>; Fri, 11 Dec 2026 20:49:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38964606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jBDh8Wla
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bc20334795so13209015e9.3
        for <linux-spi@vger.kernel.org>; Fri, 11 Dec 2026 12:49:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797022144; x=1797626944; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=YsuZp7u9AnYG/8askYsxv54R5n8vbjaTDLNb5ASvVfA=;
        b=jBDh8WlaYPOyo/DRtpEaUY8c5fETbGSBdMWCfFeySZcvDOz2h4RdNCl8hbjM55DaLr
         cZEMP15SHOFSUrWbsuvMcvWEhiSNosShJoYvD/QX16UA+V9TfUxD3SWTCRyRKKCm7fg3
         Vshm+x7mk3ck7un2nqruTbWv4frP9EaDApI8yrmlKex49LzPS90FakYLuY45GVxFHJXy
         xHED8SFLbl+aTPzueCrFqNKpgKCwRxSQGsPWtgCKnFo3JoiugL2RdM7Fey5dL0Hbi8MS
         VtEHL4tlnkNfhu3mh8L1FuyxSe9t29rQH9kb1c4gQ682RoEhgzMWjP+sksFIyDgTAvVK
         t3xg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797022144; x=1797626944;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YsuZp7u9AnYG/8askYsxv54R5n8vbjaTDLNb5ASvVfA=;
        b=IbLVpc3ameO/SBuuHGEz4RaviPzmAqiptcHlGGq/MijcRn1MMahsGSOiyyj3fhiuyp
         g+OUt8axeN6HccKafPXHclJ1YKFqK3uXmp1qGtIzJmfYCyKg4cov5JK0Nu2tEIV82+d1
         hp/vwCXCCr0Tg6viy3Awfk2e4fK409nFaJm/clPfN/+SXtESJxYfFBYgTQyFaaAKjDeG
         atCn2kEbpEJi4u7bvL4rT8Z4cpvDFptHh1TITr2KgwM6DwfgA04jIR+IB5+tBgaxxd/N
         hFMZJLBvRnGZJTCVgHYda5TUyCMdWOJiXeBk4wt7a/NCimZ66aT1xVlVQGtUPkX8vbL9
         Qsiw==
X-Forwarded-Encrypted: i=1; AL+hErEwdTpilsUmL5vl4LAYzdAZYpEjjs2GMUFK12ZzCZ5wa0HvSjrwXyxdQbpQzzi3ohzNhFHWcStBD04=@vger.kernel.org
X-Gm-Message-State: APuU4Z+KzYwgqji8V8pVxQoliSWNVT7cXijZ6xoMSuNoOMW2vwG4JUjd
	R/cABK+ObuY+fhXvOQMPARebj7kISiQLaERhU7ZmdkBKKFfX8I01ampN
X-Gm-Gg: AZFdTZdl+demu89wjZKlil46Iebxx4SEcG8b9J/SJzjV8vllVVyhh6qrpsTYLyrPdmx
	pBJErVzGdt6xSJemdU3nhzlMP5AosSBwoN9QwyjEe4xhgjuPlp8H6Cye6xG5CftWWnx7jSRMV/W
	w7U9WoqNUnBP60gkMHyqDcttdiZsMY/JI08itdrCVnCI3M3V3T724UhZOl2ShfD51jyfYKZxpXi
	0UCfUx+zCz8Qu9n/8fGcWBeECL8pouQhdb0VPpz4idtjicdijy5lVLuTTh0FxWVWG/JgPiwj752
	1mTRmB8pvYE3v34n4MQYJJUWPH1Tt9w5IZv9b1qQ4ZeAsrS+RWoKAC6ajGXWyFAJovo23NYHDIh
	yZfg8K3Q2l9MN1HUfloRN905YWIzo8NXQkrEzeAJJxO3lk8Dc3Tw5woDs5E492pf3bZcTrbdWSx
	EcAD9tbaI/4ljmcCVqSYq0AkdSC6dNdC7+wcs1dVpvUj6ip/TovmWco0Fd3gffOyd0cIhefaK5n
	5ucWKfUp+sGtm+Qi7H16JwHYQTOFyCsX05IsPZ8oQgDbeJ1PcsCYkvY12VmV4zgvlkHE4+wRt/E
	5PwQVTFlNN9ywwJ0pP1+b9p7sXv1MkkVLz2w2M4F7/MVrcUUi98=
X-Received: by 2002:a05:600c:a00b:b0:4bb:d924:fc00 with SMTP id 5b1f17b1804b1-4bc27babde4mr76802355e9.33.1797022144406;
        Fri, 11 Dec 2026 12:49:04 -0800 (PST)
Received: from angelo-Precision-7550 ([2.58.136.216])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a460e3bsm71566955e9.0.2026.12.11.12.49.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 12:49:04 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Mark Brown <broonie@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Daniel Palmer <daniel@thingy.jp>,
	Romain Perier <romain.perier@gmail.com>,
	linux-spi@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/2] spi: Add MStar/SigmaStar SPI flash controller
Date: Fri, 11 Dec 2026 21:49:00 +0100
Message-ID: <20261211204902.2497797-1-angelo.compagnucci@gmail.com>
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

This series adds a spi-mem driver for the controller of the boot SPI
flash of the SigmaStar SSD201 and SSD202D. No driver for this
controller is in mainline or was posted before.

The controller has two parts that the driver uses:
- FSP, a command engine: up to 15 bytes out, then up to 10 bytes in,
  per command. The driver uses it on one line.
- A memory-mapped window for reads. The read opcode, the address length
  and the data bus width (1, 2 or 4 lines) are set in the QSPI
  registers.

Commands and writes go through FSP, split to the buffer sizes. The SPI
NAND core already splits page writes into random program loads (84h),
so the small buffer is enough. Reads that fit the window go through it.

The older ISP block of these SoCs, which sends one byte at a time, is
not used. The vendor kernel does not use it either.

Sources:
- The datasheet [1], table "QSPI Register (Bank = 17)", documents the
  read opcodes, the modes and the function settings.
- The FSP registers are not in the datasheet. Their layout comes from
  the SPI NAND driver of the vendor kernel [2].

Tested on the Industio Purple Pi R1 (SSD202D, Foresee FS35ND02G-S3Y2
SPI NAND; the chip entry is in a series sent to linux-mtd [3]):
- The vendor UBI root filesystem attaches read-only (0 corrupted PEBs)
  and mounts read-only. The md5 of several files matches the running
  vendor system.
- Every partition gives the same md5 with spi-rx-bus-width 1, 2 and 4.
  Reading 235 MiB takes 68, 49 and 40 s.
- Erase, write and read back of 13 MiB of free blocks, two passes,
  pseudo-random data: no errors. Write about 1.3 MiB/s, read about
  6.6 MiB/s.
- A warm reboot after quad reads boots normally.

Only SPI NAND was tested. I have no board with SPI NOR on this
controller.

The controller has two clock inputs. I checked each one on the board by
turning it off and by halving its rate:
- The SPI clock, from the PM domain, is the flash clock (SCK). With it
  off, FSP commands time out. At half rate, reads take 44% longer.
- The clock of the read window, from CLKGEN. With it off, FSP commands
  still work, but a read from the window hangs the bus. At half rate,
  reads take 8% longer.

Neither clock has a provider in mainline yet. The DT node will go to the
soc tree together with them.

[1] https://eaw.app/Downloads/SSD202D_Reference_v04.pdf
[2] https://github.com/OpenIPC/linux/tree/sigmastar-infinity2m
[3] https://lore.kernel.org/linux-mtd/20261211103629.353092-1-angelo.compagnucci@gmail.com/

Angelo Compagnucci (2):
  dt-bindings: spi: Add SigmaStar SSD20xD QSPI
  spi: Add MStar/SigmaStar SPI flash controller driver

 .../bindings/spi/sstar,ssd20xd-qspi.yaml      |  70 ++++
 MAINTAINERS                                   |   2 +
 drivers/spi/Kconfig                           |  11 +
 drivers/spi/Makefile                          |   1 +
 drivers/spi/spi-msc313-qspi.c                 | 391 ++++++++++++++++++
 5 files changed, 475 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/spi/sstar,ssd20xd-qspi.yaml
 create mode 100644 drivers/spi/spi-msc313-qspi.c


base-commit: 10eb184050eeae1661a69eb59b8094633d1a9e94
-- 
2.53.0

