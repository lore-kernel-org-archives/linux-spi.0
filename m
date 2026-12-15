Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.219
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797315243;
	b=JTSkejvuYgQMM0iNIqIWl8trlD9yJFzSxsZHI0AkAYNRuSnTriQhcPx9++NRVPlDzzPa
	 CPLQvRheP5yr9Qq5hbmLQ/esYlxXo4eNvpPU7Wkp5MUAEhA+3WO0zUSPlweNK80JsJwtd
	 ET3b4wTyGJ9TP7VudLkaxdeuL+2+r+lk9sotVZ9K3UpUnEoCPwricmw8693yCr8S4dgzV
	 8wco21TO0Olg758eneKs5RmIp5kQqiuh9yQwk54rLa8S+/c66EECVmgDZRBqgHCVAz/GH
	 zomKC6C4YK9ijHW4G28XGY1iSQG1K1JAK2pPKyIfdGQ1kEeKoVqRiQimill4kZ5G69g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797315243;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=hZkPM1EQbyO2EfFHczozx37+18UPdDfByKwa/Q9I558=;
	b=fAU6N7yKtsrJKZy8U+tu2m/pcOE6us3ffVXJ2EwmA9/FS7Md+ToAzMqyrVZvtX+KZTIX
	 E/cOWPKrGHsQUH4m1MlIY2an78W0DaTBW3ogCe2ULta8WXTkI8O/TnkuQmulxQrshtW77
	 RCQMoCK5c0sLCE0dvAYhbOUnQZNAi0CY5F+F/vbh1rzROa394LsEGdQxbeJ4u8W5mAQZ3
	 TbYVy/2VMJxeuIovSbDMCZrsZFkIGBncg/3zHgAVJUYMhLWzzjJZ0PDoJss6wxVSfgqKE
	 ZR2E9+qTTAEcccSvzHNmGcTWLt6RDHujQIGts7AMBtEC8VYJOcrGebqO64P/q/SbmSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=yinhe.ht;
	spf=pass smtp.mailfrom=yinhe.ht;
	dkim=pass header.d=yinhe.ht header.i=@yinhe.ht header.a=rsa-sha256 header.s=default header.b=P6s+0U+V;
	arc=none smtp.remote-ip=115.124.28.219
Received: from out28-219.mail.aliyun.com (out28-219.mail.aliyun.com [115.124.28.219])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EEFB606A31D;
	Tue, 15 Dec 2026 06:14:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8EEFB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=yinhe.ht
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yinhe.ht
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=yinhe.ht header.i=@yinhe.ht header.a=rsa-sha256 header.s=default header.b=P6s+0U+V
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=yinhe.ht; s=default;
	t=1797315233; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=hZkPM1EQbyO2EfFHczozx37+18UPdDfByKwa/Q9I558=;
	b=P6s+0U+V9WFQP2nufht2UdacOKLISCw4w7ce1LfYNWl+r1pw7OFeUSkI9Im4yJM2QHB+xv5FJqpU2Y6OnchU58UF49kYvkvZQvCfifdmtkXgMBcD1vsqbk32xZvDKdqAXiG7qZ50e2ak1g4yA6hrOlqEjSVRM6twGo1kBfGoyj7HmXyOX8iolDVe0DRbAfhhLQcuRe10cQk+lCMozcLZYhp8mSutA0L0Y9l0pOsDRk3UkaJRWF67/NE311FcD4zOZDC7JjcFZG+diO1l2Bljmna6sbmGoibOXQqXXJcC4zRSrjpBYTV0R15ROoTs6yJz/UWb9+tHFZZSDTTQPmx9PQ==
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.2650343|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_social|0.0463044-0.00215219-0.951543;FP=13689709986718479551|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033045038069;MF=chunyuzhiqiang@yinhe.ht;NM=1;PH=DS;RN=8;RT=8;SR=0;TI=SMTPD_---.kOJT5VO_1797315231;
Received: from galx..(mailfrom:chunyuzhiqiang@yinhe.ht fp:SMTPD_---.kOJT5VO_1797315231 cluster:ay29)
          by smtp.aliyun-inc.com;
          Tue, 15 Dec 2026 14:13:52 +0800
From: ChunYuZhiQiang <chunyuzhiqiang@yinhe.ht>
To: Kees Cook <kees@kernel.org>,
	Srinivas Kandagatla <srini@kernel.org>
Cc: Tony Luck <tony.luck@intel.com>,
	"Guilherme G . Piccoli" <gpiccoli@igalia.com>,
	Mark Brown <broonie@kernel.org>,
	linux-spi@vger.kernel.org,
	=?UTF-8?q?Heiko=20St=C3=BCbner?= <heiko@sntech.de>,
	linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH v2 0/4] pstore: NVMEM backend with panic writes
Date: Tue, 15 Dec 2026 14:13:50 +0800
Message-ID: <20261215061351.398980-1-chunyuzhiqiang@yinhe.ht>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261127073913.353407-1-chunyuzhiqiang@yinhe.ht>
References: <20261127073913.353407-1-chunyuzhiqiang@yinhe.ht>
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

Hi Kees, Srinivas,

A gentle ping on this RFC v2 series:

https://patchwork.kernel.org/project/spi-devel-general/cover/20261127073913.353407-1-chunyuzhiqiang@yinhe.ht/

There has been no feedback since it was posted on Nov 27.  I would
appreciate any direction on whether this approach makes sense and which
subsystem should carry it, or if it should be split differently.

Thanks,
ChunYuZhiQiang
