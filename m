Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798014789;
	b=xkV8z/RvIK8671SU62MImtPU1rVqlA7j/uTrtnMRdQwLpkbu+7Z4PmIDSUXDKFGrIs+E
	 1S6NxGFx19urWaUHoQ+TeLhHhngn8HXqEFEzxu1QQHLZvkdBcjxZB3Hjz+EbQq26Ht6yP
	 7Z6oDq/+SkAhSItfAs2ZCAxSJgEM1co18Duejfz3GzJYCg095JktUEUjqsUyzKR6F9wI7
	 jrCMah9v72TS4fh5gbGdyBjv16vnl3gU/0GRYBqOknjKLg+3Cpx/ySoLPmod/EI3cxtjm
	 p1HiCxdZCkmQSGFKFWulk4tsVAtysX8yPdf4QpFiWV1io5bhFsr4AWnqs9EiDgT7xaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798014789;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=sVKCR49QaFz1VhCFNwgbaAoxjJe+l48qXr3lVVN057g=;
	b=VShSReFuLlEVfKIBh4JK8KO4djKPsnPXFLGdhA/LVXuAIbf8ewFKaVUhGL1HcJHAJ73A
	 gwyajGY0ukLmBkdB1Ij9+/rhPAPJp4MPgqcfbIovuxdogyhAqYI7t2L1WUh61VTLKSYoy
	 6UDYvtTsWvA6ZpLKTlsAdiEKR+aV85qCdZd5OEZpVIVoy9wcaztSfgiqoVb7vfTcKvC2g
	 G3EEl48/UVmEsX3JPVk3VPUVPeJPSGC2UIyRhXgmScTzRELP2wKGBILfJeN2wnb+oRpWP
	 rX2bnWVbl0kFdUA1RrtmU73Iwk0l0YeW93Vd2ktwcaRLO6sGkGNhCuJEittrpy1V4yQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nyJJEOTn;
	arc=none smtp.remote-ip=209.85.214.176
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DC36606A31A
	for <linux-spi@vger.kernel.org>; Wed, 23 Dec 2026 08:33:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7DC36606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nyJJEOTn
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2f3f8e00920so9648885ad.1
        for <linux-spi@vger.kernel.org>; Wed, 23 Dec 2026 00:33:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798014789; x=1798619589; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=sVKCR49QaFz1VhCFNwgbaAoxjJe+l48qXr3lVVN057g=;
        b=nyJJEOTnuPSFEUIiso7/wk/fkOcjwmX6ml2EpY7Bh/reo0201zUvC0no6vBoZLpDqC
         2wyaa66onR7jMQ7V/hgpF5fsAOOJqA/ZxBExKbFtfPsS5rmhQyijAoz7qusORnjXZ201
         wk787lYz66tOcM1yg5oSUdqnxtect/KTCkVZfPrx6Bah8hwT5nfTwVct+1yffIehEMBc
         sN85PjYr1gS12n59iF2GCH/HGM415vBH8Kx6U/NQZzpDuFx7a66SBgs1wFP/d1FFejDx
         J9X/Kcbd39UNbU7/PVvqk02q75Myoh95uDMe9ZcpHuZleP8uNzR/EFHUhAVu0Fzes/9V
         erHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798014789; x=1798619589;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sVKCR49QaFz1VhCFNwgbaAoxjJe+l48qXr3lVVN057g=;
        b=d7tnA8m/fs3NUgFWorc76LC7+CsmCRmY7iA7LtZml+WUEUWC1yZy2dq3gKLhjGMx/H
         vr7YJXifXSq60/IrRBL3VHQFlX2Fzot2Tz9fcYfkdT1TtwAftLDjiNAFpnYLBbPBl7eY
         PS2+y+NwA17tzbozqxnzxegPcB21pkSLTK98JceK/0Ax/5D7zyeqUMh1nf7KVgVEvckT
         MTbaWvbqz8UH7kUo//OtkOpArgvzezIDjxTlVZiUzQek6eao4wXvtP+pcMSYy3wKlW5G
         LJI0506q8SXUpLKqAYlW5lHmqNF6y+Jefy0QKCPBQXoEXpaQlGF7Y5oREp3Ped7JvN9u
         PQMA==
X-Gm-Message-State: AB4q+uFM+rHItWW+rqWcSzVVFPDSHMe3zOG5D13JcBagMi0Sg53dDUim
	SUa/6Ig2k3gjSAb4lEfa08kHw5lfkxmKg14XTg1FtWIfNoGbLTEEP+itvqEblgbK
X-Gm-Gg: AZFdTZdQXVX4LgzhRVRwR8tqLx4yVc8LSo8dcKIRVq56PDuMNI6bUMynqRPAJZtFD1C
	++C8fD2GlqaPoaf8KqjqF9/1RSPbtPXIYd0y3ArNl/jSPrG6ybae8cGnXJ6Bky5EzCJHEpuITFU
	l5y06VSVxwJJLMK31Afx4Sg3yg5LPp6sfo/jj18AatbRKWU0HBeJuwD98duKtY889zE/X/YBXAN
	NWDvzdDJsZhPylnyokgdI0IfKdJg7hpMeN+yOpCjQTgYHqz9gCqE7EaisYuX9thmhI3p6j8RIN0
	bJOnVHARY4a+/0D/LlU24azY+iwqyKxOWhadeKWN9rZ3OH1+PxJl6yco14/+5031a2JO+nZ8xyv
	SAdyRYcukHEnfYywMpOd1tevc+GlDtuijapWB3BKfiVGsmHB1wXULDeMYCj3mBvusRraeWv1DE8
	cTRG7wcAjQ2cqQ01s1SU8uJP6oSHmydAldg+cDxYragXOtPg5I6L23+yyPFZ3n8yOPOdNdOug3J
	fn4VzSzVfwzp8j+8cQ+enVYtcmQcgWKFTaakiph0CxayJDAgGVjG713MRgzOw+HbZWFuRxFHTN7
	5n9i+juLb6ab9iYGWP7CMcVtVRauXB1aXWlexcHQgHesVvUbSnWu3N4XCLiq+MdWXOXITNFyGw1
	JzLlhgfAbe3mF
X-Received: by 2002:a17:903:32c3:b0:2f5:a1c5:bdf5 with SMTP id d9443c01a7336-2f76549dc4fmr43973775ad.2.1798014788700;
        Wed, 23 Dec 2026 00:33:08 -0800 (PST)
Received: from BIH-L-56496.youdao.internal ([103.135.240.82])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a51bf4dsm88282325ad.66.2026.12.23.00.33.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 00:33:08 -0800 (PST)
From: Wendi Mao <maowendi230@gmail.com>
To: Mark Brown <broonie@kernel.org>
Cc: linux-spi@vger.kernel.org,
	Wendi Mao <maowendi230@gmail.com>
Subject: [PATCH 0/2] spi: oc-tiny: Fix mode/CS ordering and drop shared setup state
Date: Wed, 23 Dec 2026 16:32:53 +0800
Message-ID: <20261223083256.1807-1-maowendi230@gmail.com>
X-Mailer: git-send-email 2.56.1.windows.1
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

This two-patch series fixes mode programming order and removes
controller-wide mutable setup state in the OpenCores tiny SPI driver
(drivers/spi/spi-oc-tiny.c):

1. Move programming of TINY_SPI_CONTROL into a new ->prepare_message()
   callback so CPOL/CPHA is configured before the SPI core asserts the
   GPIO chip select, preventing a spurious clock edge on CPOL=1
   devices (similar to commit 3abac122d4a1 ("spi: gpio: Move SCK to
   its idle level before chip select")), and drop the shared hw->mode
   field that caused devices on a shared bus to overwrite each other.

2. Compute the baud divider directly in tiny_spi_setup_transfer() from
   the transfer/device speed (guarding against hz == 0) and remove the
   shared hw->speed_hz/hw->baud cache along with tiny_spi_setup(),
   which previously violated the SPI controller ->setup() contract.

These patches were verified against the OpenCores tiny_spi RTL and
compile-tested only (arm cross-compile with W=1, 0 warnings); no
OpenCores FPGA hardware is available for runtime testing.

Wendi Mao (2):
  spi: oc-tiny: Set SPI mode in prepare_message before asserting CS
  spi: oc-tiny: Compute baud divider per transfer instead of caching in
    setup

 drivers/spi/spi-oc-tiny.c | 30 ++++++++++--------------------
 1 file changed, 10 insertions(+), 20 deletions(-)

-- 
2.17.1

