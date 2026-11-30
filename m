Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796017801;
	b=sI6X2XX83aqrFgzvn5gRuKMRGj0iKe91YfCOmLwOcaC1yOtlGLGlH13LAqedJPbbza8Y
	 gi0R5ODGCqKKUsqFsGyQcpH5XnhvaUCHZBn+zcbzwJtyUQt9cloUpUC8nNCCYmSQcRSSK
	 OsZJC3JgikS1mP0yZjflVk7fU5gFaQPCtZJrOAZbskjXwW9Dm5qgbbxSPUi/kK9ySyEGX
	 E3s9tMKjSehxAsONK7jyTjA7S3bdDdN7+hRcNTe6bZypToDIpEQ9YG7qCXdhunbN3G+e5
	 5s9f3+F8+Hp52UiOsvYfmwwUot7uJQk2br/JzSmt72uTKEZzFTP9XwLN50sx17f2Peg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796017801;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:
	 X-Google-Original-From:Received:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=ZAsYU3hrnJB0Ql1o1nVgnbBJsWfnBL/QeJ8pagTK78A=;
	b=kO91vRSxaVEjs5PxWZFELBCBentBnW6QDAdUmbQhWebA4nFeWAR9P50Wd5pM1tY0RdOo
	 qq2QrB2KiY615XxOOqkq7BfjYlElhEhxBhMnf+GnK2XPvXeMS/8Ull7w9EhJwJbAUAOAa
	 TSgQzXuvPAV4Inaa2caYs7DM/hDgeuk4bKhznZaOoM5Edkbsk2Q/JBA/K/kSpfgv2aON1
	 2gQL7ceYCq0aa7Qvo8fYTltU8sH18aQGzOza+OgJDhTKAnJ4kkrrYCnjwZllCi8xv9SNm
	 kFwrNG+eRXAXwzKTwGqaZ5XC9xDNYhcJf3fsuDn1r0u4vG2dVmr9ynZjAJ+VJQ/VKHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vDAeCYgJ;
	arc=none smtp.remote-ip=209.85.214.180
Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com [209.85.214.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CCA9606A329
	for <linux-spi@vger.kernel.org>; Mon, 30 Nov 2026 05:50:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6CCA9606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vDAeCYgJ
Received: by mail-pl1-f180.google.com with SMTP id d9443c01a7336-2f03920c4a0so60802465ad.3
        for <linux-spi@vger.kernel.org>; Sun, 29 Nov 2026 21:50:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796017801; x=1796622601; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZAsYU3hrnJB0Ql1o1nVgnbBJsWfnBL/QeJ8pagTK78A=;
        b=vDAeCYgJxusGh5JPhIp06p1kEC6Vdh54dbrYD3g7hYZfETmrnxs9jv6/VFRQOl53RU
         NZuIfPJ/Dr1hXNyW62/YwDD55SWke66J7hoE3nns+lamIU/8Nr7pBBVqiiuQ6J24lHKt
         k5io6i8Mx9sM0bhJvGHhFNSkv8jZXxfePfnjaSSAmfYq5rqugSENGQwoaukt+FjofQXL
         wLWb2wFg2i0/3M05OY1W9lJ8Bhhl8tDGWrs975Wv2Pjjp8eJVCKawWdSbjl3G1gyogAN
         e7yf/bJMOd44ACG8EWSFkT61jeEB9ciCitqG0h++oF5tQFHjw+J258Nrq3OgcyUU1+ZH
         5dJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796017801; x=1796622601;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZAsYU3hrnJB0Ql1o1nVgnbBJsWfnBL/QeJ8pagTK78A=;
        b=Up4OdXoQfVfx0c2c8jH2uGKFMj0rB/LVKbOSv3rOPqS6MryYejc+IlbGjlciX8PpT/
         8KqHiCgwpOdRR14PZBoDOgRXg65ZREmDXH2vANfZB3jE8AwwYv3jnVFryRmOQqotRMPf
         gXYW74Ef/oH1Rnw/TogbOOpLoJslbTGLr+ekDqx2kQ+w8iAtbU9/aAMVOyedlKMzbhTd
         DHeRjG0+2tpp4FQsX7hC3oCCGOv19Tn2ceVD+d0CbywSTFqhGFYz4KD6e7vHgWkgdukF
         uv3fMP4WzjFBM+NRMxT55mQc8ou1DmzOZMQldYUAPUiwPny0pnK/Wvbbnu7NrinGvbHj
         92Rg==
X-Gm-Message-State: APuU4Z9t/B1TkHsN6QHpoEBE8fG0pFWyidB0cEZNQ+vPdbIShghz2XNB
	LFhuH0ixj2rGz5hnhYc2/k+GiG6mbWPvFGiFi7Wkd6VaiyRYa5cQw4uJG8tDtA==
X-Gm-Gg: AZFdTZeeAiavpEjW6mQf5iPmwOV5Y6Q/Ve1GiZgHsIFCjArbGEi4o8xtU+jY26c0SHc
	aj55yU5+EyHYrk5p8AyVd6AGYUO/aXygcbF1VikNTrDBltyR7yS2wLZO0M+OjSfcGKrtrR3f7Ct
	ZdWuiqUMneQcVUq2BbGm9VSi2HcY7yDMZRLzhhDhDMzpSDUnZBfvZllnXmv5iWYQuSr7GFPd/n9
	Gzk2phmWDTUkQgSp7rsRORyYiVK970cQH9Y7OzH9eS9FVERnbDXY/ZD9EvDr6DR7qGyaLFBgO8H
	CLwjC9fC2lYgeYyHgjFtBIYmhSOBEKbx67eRCMJ3sL5EOtWaKBIkxdBZwmNV/CgFswAHwp+sN/9
	YkCWws6u8Q+QuW/d0hJk9N6dyzORzWOoJW/oz+GXCookMjEmrPHa4paRy1+M/xhu1sDKScMZlHm
	XWqBIKtgiA4vbeWakAhYoUL1ndyBPQ4K4x4PjYdyJTQm2mHTDn/IRl+h/lWkoqYeZiEFOz6WcOj
	bQiMdEygJNaDjENJS2Tf84MdoxQkQ/9A1FTw+j8fqb0t7tmNJDDl+0Y2B2Wz6D//oJc+OIwmP53
	u8aChAs3+JWU6UGGLH+FRa8QKzNaaIxGwd8uKOCI+JMrvonYitY=
X-Received: by 2002:a17:903:2f87:b0:2e4:a360:fcc6 with SMTP id d9443c01a7336-2f03f1b6f35mr335295765ad.35.1796017800938;
        Sun, 29 Nov 2026 21:50:00 -0800 (PST)
Received: from twhmp6px (mxsmtp211.mxic.com.tw. [211.75.127.162])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cde6cfcadffsm17082544a12.9.2026.11.29.21.50.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 21:50:00 -0800 (PST)
From: Cheng Ming Lin <linchengming884@gmail.com>
X-Google-Original-From: Cheng Ming Lin <chengminglin@mxic.com.tw>
Received: from hqs-appsw-a2o.mp600.macronix.com (unknown [172.17.236.67])
	by twhmp6px (Postfix) with ESMTPS id 547DC4163B74;
	Mon, 30 Nov 2026 13:49:58 +0800 (CST)
To: Mark Brown <broonie@kernel.org>
Cc: linux-spi@vger.kernel.org,
	linux-api@vger.kernel.org,
	Miquel Raynal <miquel.raynal@bootlin.com>,
	alvinzhou@mxic.com.tw
Subject: [PATCH 0/2] spi: spidev: Allow userspace to request DTR transfers
Date: Mon, 30 Nov 2026 13:49:29 +0800
Message-Id: <20261130054931.2441438-1-chengminglin@mxic.com.tw>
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

The first patch turns the last padding byte of struct spi_ioc_transfer
into a flags field and adds SPI_IOC_XFER_DTR to set dtr_mode on the
corresponding transfer. The struct size and layout are unchanged.

The second patch adds a matching -x/--dtr option to spidev_test.

Cheng Ming Lin (2):
  spi: spidev: Allow userspace to request DTR transfers
  spi: spidev_test: Add an option to request DTR transfers

 drivers/spi/spidev.c            | 12 +++++++++++-
 include/uapi/linux/spi/spidev.h |  9 ++++++++-
 tools/spi/spidev_test.c         | 13 +++++++++++--
 3 files changed, 30 insertions(+), 4 deletions(-)


base-commit: 543bc7b4337302ae75119059bdeff6df8eb34b56
-- 
2.25.1

