Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797411913;
	b=G17mqAfOPuK1+/wFqJolR1gEORZShBCQi77XHQFtQMn+qfSBk+yLO/9+BhybPFMT3eju
	 zWiVPCmsrVX7xem/Wvvp5U7HIMdPltZLbEATXH8aR6WmeRVXbcS4E9j8HlxDAIZOguK2h
	 0HmDvdgXbg6u/6qBhIOWGLpy1fI3EBXp3Jm4KOnNSRzIu5MXsc7/ojSznJyY7OSiD0ieS
	 odPsQWbe2LAZ50ITE0SadDGxIR4OiIekEZpZP+lF7xDpumK6KMSiKbAqul7Oy5/38hkNf
	 7E9+kTP62LFqfUsOdy3nOXWYGpTU6kOAgA/1U41h7eTUeijO3QI98x63fpwJOoVzRQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797411913;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=pxZNN5AVRH8w0OkfYuWfDMYQcTSMSjFO8vamsVcE+eQ=;
	b=KO4qYYXEyuFK2fLdwCtKSlO+oHawitvTw9i0sjlkpSoUiQNpUAt2N+9hFyvKOwXKxNj0
	 SbLBisPZQ0XHgt0JWSUS5rDV72CAsH8y8BPWqBPNOL+ky0ppK7sRZ7X3F+wRq79KBfLYw
	 qRUMPp4wMCpVqmFg2OB3saeQgflZI5NSs17s+EzP2b1YG7UmDCjyz0qzoWK86jIF9a5Tk
	 0RnrRJlid2Hw/2r7iY23rfYAZc5L/8kkitGJeWZLWjplMcJe69mznFYSPLh6eMxiALTyd
	 i9gcHx9NWRVr4J/7+GoYHU99YZcd7T8xO1oVaMi/QDBTqqbmVSQZN2ZObmH/R2T+VOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xURXK6wy;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E66D606A329
	for <linux-spi@vger.kernel.org>; Wed, 16 Dec 2026 09:05:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E66D606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xURXK6wy
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4acb44dcd7bso1330412f8f.0
        for <linux-spi@vger.kernel.org>; Wed, 16 Dec 2026 01:05:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797411912; x=1798016712; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=pxZNN5AVRH8w0OkfYuWfDMYQcTSMSjFO8vamsVcE+eQ=;
        b=xURXK6wyvv/jqxHoTu+KObPVhR0G6raBt/pQDrO/Y5BKDLccMA3MOuepVstVAb1MwY
         I45ubPb6S7wLF/SWvkfPe1gb/mjOf1TX9RmOMRKLv4ww1BSbqM0aiVpMVv/cKpjSlOaj
         NyCfNZzrTnot30Hw/CGM3eOg28JHGg0/oJnQ9DNv4vzavUtccYdsH7qZ+Bu2rBv1zYdE
         yMH4tAcUxJ8pWKL2p13gT/QMGx7ndGRmrre5emULX1LWdtNCAjTGQI+eHZ2SqdirpKfE
         iSyZVHBryhiC9Fgoo0TRrewp2vsUdJOgfbHYVAYst1eivGUKF8IA0mbFZ//tmsDMkUPw
         +myQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797411912; x=1798016712;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pxZNN5AVRH8w0OkfYuWfDMYQcTSMSjFO8vamsVcE+eQ=;
        b=THP74sPSXeAuwuKn9MiDyMfptvErU/qaf5+RXwjxZApUzmxIjoke3cuQ8FnMIXcMFJ
         jp9z6Kvi0gpkKYWeZNhGo5LUzKlEOuT0XjiTjDx7mGDm8KBLq4zBiPLkT2BwQmrqUi8b
         kMZd/wNk3KlTIISjzEiCGL6bWilIMOsJfsuftmb5Ei8NlOFzGC6i8KYpPwE62JFCy8lK
         UyvFZuFtXdMSlnx22QXLifotXe/eQF6/m0RM5tppn5MbMM7ddKOTiDXg3pCmPNxbJPpH
         c1LBxtc0X41Fi1+BRgoUcyhFg+RN4h/btDl8kFl1Enyi2VNo0S41osVZoOICejKh9BIS
         RYbg==
X-Forwarded-Encrypted: i=1; AL+hErGyGYqTM+/rovW2bjBE4hqTE38tL46a8Sa7hF9V+t/HMBj9UcP23DEXX4EiMGKC9obkQPKHXDSlhcQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uE8P+CKnGZVEF0ikxXfP+NKYtpaZ2swn3i5PBRTiiE08TswrEXg
	nWBwatdCdpB6Hj8VIT4WQaSiCLCNiObEyHQJz8nFKwQ7V2WJsK6NS8az
X-Gm-Gg: AZFdTZdoq2LYvmpCRBs+w2oIvTPsOVAUXFKj/lxQwgPegzDuOB7LzWJ4nE6jp/U0iyu
	lcvXvlkNDR73PT4WI3i8LL3COuykyqfoT/Gfi+AyOVGaliDbD+rtE5QfaBmzdyBnuPZpRKskUQD
	Q3qgFRcPBfkH9QP+xtRRfj7U/BvivKJ1jdFOCpwpI407mgUKVMygx817x1GyPVLP2aKeVE5rO/r
	ocEp2zhl7dTwW1SkzjgQeQpBggvPfakLZFu+D5Q0bgJ5iaJzLCwM4nV0Esjibm0MUf6tkCvULhm
	HbA27XmRgVjVq9Ipz05mFS2DsTn+/7nJfFTR+iqPQWfo6nExYW4KTj8HtAZvNZ+vFNF6wFRbMBZ
	Z59NeZF5AD9cv4NRgCdBJCsQQA9LBBNudia9z5Qt+1RwrsexZ4N5HONrzAjU+pFQZof3verrWgq
	Wp7cR8b30AsNPh0RdOS5K3LsrTR1/UtsHI9CQS+2l50zvOeEgSzkzH/EIGQ4cUYuN2jkuaGxW9s
	nNJmyOz8XXt0jSHy2MwQt73O5JxKg5vs+xdnWEFgfih9dkBpG4GCGoexOm+32TnXnuTWildckkA
	3VG9LrWD/iArqLyLeW0b6/89ALGBSpOa6bgstYS1/ubHC+OFwRWOshGu7lRwDtw2Eo3o9PsXooI
	=
X-Received: by 2002:adf:e00f:0:10b0:4ce:d427:e217 with SMTP id ffacd0b85a97d-4ea7f856b28mr1977569f8f.54.1797411911395;
        Wed, 16 Dec 2026 01:05:11 -0800 (PST)
Received: from angelo-Precision-7550 ([45.139.101.255])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c7f27bbsm4013218f8f.48.2026.12.16.01.05.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 01:05:11 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Mark Brown <broonie@kernel.org>
Cc: =?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>,
	Daniel Palmer <daniel@thingy.jp>,
	Romain Perier <romain.perier@gmail.com>,
	linux-spi@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Angelo Compagnucci <angelo.compagnucci@gmail.com>
Subject: [PATCH 4/4] spi: msc313-qspi: Drop the include of mod_devicetable.h
Date: Wed, 16 Dec 2026 10:05:03 +0100
Message-ID: <20261216090503.1033030-5-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216090503.1033030-1-angelo.compagnucci@gmail.com>
References: <20261216090503.1033030-1-angelo.compagnucci@gmail.com>
X-Mailing-List: linux-spi@vger.kernel.org
List-Id: <linux-spi.vger.kernel.org>
List-Post: <mailto:linux-spi@vger.kernel.org>
List-Help: <mailto:linux-spi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-spi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-spi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-spi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

<linux/platform_device.h> already provides struct of_device_id, so the
driver does not need <linux/mod_devicetable.h>.

Suggested-by: Uwe Kleine-König <u.kleine-koenig@baylibre.com>
Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
 drivers/spi/spi-msc313-qspi.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/drivers/spi/spi-msc313-qspi.c b/drivers/spi/spi-msc313-qspi.c
index 0c435f0a9dae2..097a56988d154 100644
--- a/drivers/spi/spi-msc313-qspi.c
+++ b/drivers/spi/spi-msc313-qspi.c
@@ -22,7 +22,6 @@
 #include <linux/io.h>
 #include <linux/iopoll.h>
 #include <linux/minmax.h>
-#include <linux/mod_devicetable.h>
 #include <linux/module.h>
 #include <linux/platform_device.h>
 #include <linux/spi/spi.h>
-- 
2.53.0

