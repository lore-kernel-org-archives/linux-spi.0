Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796107955;
	b=1fBZtlWHBnC84PwKs0ajT+GF6HYT1jJmsEeIRRoEKiwxPpZWX/JX/l4J5paD5Rmpnbfn
	 Pr6CrvMWAqUrWSwQg/AUg3HvIU0ZV1VY55PgQdhAuiZt+gZMqNskvv+3FBRISyAMcVPOR
	 vT4iyl8tuOfVyqQ6bTtyv3jonjw165DARwXz+JmrjMHu32mmmFAdguIdiwmKEFjGTMJFw
	 tWmcu3RWjLXDTAhonr0/th+g3MizRVrxGQPH4foIlOEZkUlhyc5DPRhi+AzTaRXLq3vHf
	 +X912q+A4L3A2rbeOrCIjLf5o8aDI3cqI8Rs7DjGuE+71+8DCKOBWaNQ6B4iIC4nkdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796107955;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:
	 X-Google-Original-From:Received:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=OeZCs3FEcbfTBbkBmvmIXBphq0Ky+8dAEhfXik1nZZY=;
	b=jOWpnpICEg3I2X5mdM8dZ+GE5zGz2niS5/lPDkmhe6IfVFxzATWTMl33RxNK06XrLFcK
	 K1OuRs457NlGQJt+G8w4GchULMkgwmeKsdFP/LLe6p7Z7SCTYa50a5d30qKUFwdK/pC9g
	 719PUcsALzqK2XvjZGfpf2czMzISbN8wOqUTZJQ8n51wckuDVz7UQja+vr7fXoMq9BQzM
	 qsr83PDlMfSDMGVfO2eUPNiJnR7cGoU3wfsm227cmx4OJasNJNuwXp6yEMR7tTjEJA0/h
	 lYgDaB4r/Yc8GIznQ1O9WtRmYZFCtLEFPieqWaOsEMdwlut4NGUq7gYnbVebdiRJsyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NW96LAkL;
	arc=none smtp.remote-ip=209.85.216.43
Received: from mail-pj1-f43.google.com (mail-pj1-f43.google.com [209.85.216.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D4DA606A688
	for <linux-spi@vger.kernel.org>; Tue,  1 Dec 2026 06:52:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D4DA606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NW96LAkL
Received: by mail-pj1-f43.google.com with SMTP id 98e67ed59e1d1-3b402824d07so7278854a91.1
        for <linux-spi@vger.kernel.org>; Mon, 30 Nov 2026 22:52:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796107954; x=1796712754; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=OeZCs3FEcbfTBbkBmvmIXBphq0Ky+8dAEhfXik1nZZY=;
        b=NW96LAkLMdvgw1tsF+PC+x/2Yy/RaKz/GsNWcUK4KKa/e0Y3TivdMFBN8vH9TyB/UC
         HDfr7qJeceu7GfXgisXZIKRnR/Szka4+Tk1uc4MC8NaU+gvdP3Lm/rUrjbwIg6b+fWKO
         dqjnHx3frXDLCtT4JaNxxkGFZcs5S1sO0n1NFbOkZlTd5o8uOdOJN0LeTS3jsI1pWyTU
         17NOyHhMEyh0FGPWCRr5EY1I10q7Vti54dNTxS8UuxCKn1nsnj0AHsMAYuM0Yx2x6qXv
         mNtQe6XgYsV20cpfzJ+i5jJ/Vqr/ynMPo8Mj2myOp4AK2WENlmt/gotW/qhhH6zrsL2E
         sQTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796107954; x=1796712754;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OeZCs3FEcbfTBbkBmvmIXBphq0Ky+8dAEhfXik1nZZY=;
        b=Z9OQESbiIrnaYZO/YWpSSaqDrZuB6Ivcgb7uWNR6XYCT9xy1rKW4qbNTNZ0gvaHbGy
         DHG/eteV36T5ol6iTMDoH2/EHCwt+6MQg6LcFJBzwZetcP5PWgz8UHlxbgYv4j2Kdf0V
         UWclj0J6uUyUGzV4vcs5ruA1gYc1dAULWEZ2TRy6so0NIEil7C7WtsZH2Qr+iPDDwJow
         RUHujJqGDj5Z4y5MhSQXcjUQBQQ4NHDs2Xi112UgFHrua3ZllTzYzDW5L9aqv8AvQX5r
         HkYzs+2jUNl7VR6QzrZ/sWaPVwhOgoeBB2ZdTKInwNT4Xucn42U4OiyBOaVHomx8d56a
         1WlQ==
X-Gm-Message-State: APuU4Z+mKoGkrmClp2ise/eM8AZ18r93hrKXhc2tg++WiPUqMr8gy9kE
	tD89MwCDtKH/1nH43mT7HwWNGmI27Ippa95IiBQkrQKEgwCoPzzorZ4W
X-Gm-Gg: AZFdTZeRg/YHmVP1mi8guwrT+3T45/9jS/XEI7wpUQ9FYalhPENNGQeGOFmR/LCH7va
	J10R80clNzq8UmW5mvhxKfcyJu3MBOmwMTUsm5VmsRAqJEWxX7gd7CUvdjwU4BVWggyIBbPY5X/
	jot7TqP7gCv8sDYfwZUQGUOiA2EEtrc2R3T30ke/CC0pUWdv8ME6SgTyy1bEV8VXtO+knI3gu+z
	0LWgvoOjnYatrK3ZAebMff5rGgmoLtUVC/2pIQ+sGN8EiXsPuQJc7dOTzUnWPBWyTRkWD3y6ner
	7CbzleVcBXBaGtu5tEJ/qyBhnnJQEpUQ3CBLtb3WcOmMsfoVW9Ye6Bv0qspt3I1oZzL7CukrK1x
	B/3Jh706XFRE35OFF+EncQFtYF66Y8yJxHsVsRI1W0Vz75Zag2A0UcVtpNjrwFLAB4LrV4f5Kmx
	oET85FZzkt6WY+dFePVlGNp4RJ+rs/5bEfWlzUBes1VEfQruXUC3JI6d+QSaLdkGa76wEdyqohY
	CXEsKvwYnfVece6vyaUtN8/sNBFLHzUFmRk140B0d7VdTc2T8jyvozUmC4I69aTFpPJGTCahR0U
	TkaBFZdCus4YCk4E6uvi7JhZWcG3MQohLwEoyYuN3vKY7zE9sDRzUCnMQOgNtU5Y+xEdNIg=
X-Received: by 2002:a17:90b:2c86:b0:3b0:a9de:9886 with SMTP id 98e67ed59e1d1-3b41c8d9179mr36501400a91.12.1796107953425;
        Mon, 30 Nov 2026 22:52:33 -0800 (PST)
Received: from twhmp6px (mxsmtp211.mxic.com.tw. [211.75.127.162])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b44b7d36bcsm25271611a91.3.2026.11.30.22.52.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 22:52:33 -0800 (PST)
From: Cheng Ming Lin <linchengming884@gmail.com>
X-Google-Original-From: Cheng Ming Lin <chengminglin@mxic.com.tw>
Received: from hqs-appsw-a2o.mp600.macronix.com (unknown [172.17.236.67])
	by twhmp6px (Postfix) with ESMTPS id BF85C4163B5E;
	Tue,  1 Dec 2026 14:52:30 +0800 (CST)
To: Mark Brown <broonie@kernel.org>
Cc: linux-spi@vger.kernel.org,
	linux-api@vger.kernel.org,
	Miquel Raynal <miquel.raynal@bootlin.com>,
	alvinzhou@mxic.com.tw
Subject: [PATCH v2 0/3] spi: spidev: Allow userspace to request DTR transfers
Date: Tue,  1 Dec 2026 14:51:59 +0800
Message-Id: <20261201065202.2667609-1-chengminglin@mxic.com.tw>
X-Mailer: git-send-email 2.25.1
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

The SPI core can perform Double Transfer Rate transfers through
spi_transfer.dtr_mode on controllers advertising dtr_caps, but there
is currently no way for userspace to request them through spidev.

The first patch reuses the last padding byte of struct spi_ioc_transfer
as a flags field, in an anonymous union with pad, and adds
SPI_IOC_XFER_DTR. As SPI_IOC_MESSAGE never checked that byte, flags are
only honoured by a new SPI_IOC_MESSAGE_FLAGS ioctl (number 6), which
older kernels reject with -ENOTTY instead of silently performing a
regular transfer. SPI_IOC_MESSAGE is unchanged. The struct size and
layout are unchanged as well.

The second patch adds a matching -x/--dtr option to spidev_test, which
uses the new ioctl, and the third one documents the new request in
spidev.rst.

I am happy to change the name or number of the new ioctl if something
else is preferred.

Tested in QEMU with a dummy controller, with and without dtr_caps, from
64-bit and 32-bit userspace, and on a kernel without this series.

Changes in v2:
- Add SPI_IOC_MESSAGE_FLAGS instead of interpreting the padding byte in
  SPI_IOC_MESSAGE, which older kernels silently ignore and existing
  users may not initialise (Mark)
- Make flags an anonymous union with pad so that existing users setting
  pad still build (Mark)
- spidev_test: send -x requests with SPI_IOC_MESSAGE_FLAGS and report
  missing kernel support
- Document SPI_IOC_MESSAGE_FLAGS in spidev.rst
- Drop Miquel's Reviewed-by because of the redesign
- Link to v1: https://lore.kernel.org/r/20261130054931.2441438-1-chengminglin@mxic.com.tw

Cheng Ming Lin (3):
  spi: spidev: Allow userspace to request DTR transfers
  spi: spidev_test: Add an option to request DTR transfers
  spi: spidev: Document SPI_IOC_MESSAGE_FLAGS

 Documentation/spi/spidev.rst    | 10 +++++++-
 drivers/spi/spidev.c            | 43 +++++++++++++++++++++++++--------
 include/uapi/linux/spi/spidev.h | 21 ++++++++++++++--
 tools/spi/spidev_test.c         | 20 ++++++++++++---
 4 files changed, 78 insertions(+), 16 deletions(-)


base-commit: 543bc7b4337302ae75119059bdeff6df8eb34b56
-- 
2.25.1

