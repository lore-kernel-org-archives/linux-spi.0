Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795981224;
	b=0HCk03be/RyqPOzzldZcQJGqKJYYb3FL1DZpJCgtCUKpeRjRUitonuu7mWrezeFZlT3U
	 twaJ4p4uG5bG3N/vMhb+osF7LOkVaACpeB/PAfTdkXwfvmT1KvE4HFh+LxMNhYFeZJfYT
	 KkHBy0VX1W2KOipMMn0TjPSpy4PoVmO3gLV0wJLmcHJWSFSjjFAfdvkzd6jGm6rzithP4
	 3odOO7ERokFpIDaYeq1LF35N5vsjYEyarXb5SR34DcJzBmt/apm5GhP0XbYcJqIiDXqMw
	 nueq6g5M5l+JhcL9PG9DyMm9yrtIGE0hqNLAyXXOMFRRMwn7rKrwv33JabER6MT9Fag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795981224;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=pLEB5o3EkwDM+FwH9pc+h5w8ss1k8GwCZFDWsMgqXOE=;
	b=OIGH4r4Q/r943WRWLRQ+TynTrajmEDuR9RO+mhTlyeMb+NISD7gjzZgloXF6bQKzVF49
	 mSiyPU4Iaqhh9QWdS5PP5JQNnKb22U8n2vpEYlukb41gYFpqTT1p816sYmx5Ps7nVY8ge
	 F3743cUyCc708BX3q05vUsDGG8oc/J/4eDouamCDyOBy/JrlqN+yI7Zo6eBsdIGwqg9sM
	 PVN61D3XXn1Da3V/cczUlT7tcaW/puf3yzq4NNBOfAozxtJqwKueuQU6OVYuOSrytGF72
	 uqyxA7T2szFF7xCQRE9AJmU7TU+qSO8KNWRfWzrVWGvtJOgsWAFpKRoO3V2/el/urPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vtaT8U6k;
	arc=none smtp.remote-ip=209.85.208.181
Received: from mail-lj1-f181.google.com (mail-lj1-f181.google.com [209.85.208.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24CE8606A31C
	for <linux-spi@vger.kernel.org>; Sun, 29 Nov 2026 19:40:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24CE8606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vtaT8U6k
Received: by mail-lj1-f181.google.com with SMTP id 38308e7fff4ca-3ae2fb3fe2fso90639311fa.2
        for <linux-spi@vger.kernel.org>; Sun, 29 Nov 2026 11:40:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795981222; x=1796586022; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pLEB5o3EkwDM+FwH9pc+h5w8ss1k8GwCZFDWsMgqXOE=;
        b=vtaT8U6kFf4GV4PdSMkr7zdIxubDrvytltILzbRRWA3rMZq2Tp5ru7sdScvKsRQ3FG
         SaLmCUUYlJMOadaPnUWqL0TFmXR7D1EPbA6F5wK3pIVVnlynPTHPMd1DNOg45v+Qiy+W
         o3y27lzHvGPioLGNPkfIoQbVTOh2D5XBSj3/z6xfc9I1Qv0U97aPcyMf+CZxYuyJFNsd
         buJnXMjqYga3ZwZqdFrpTpI4d3AN9Gw2s8okACZB7fwwD36/rOgXaVwRFDeKGlXcrbMF
         JX00EVuriBkQLLajAEw1XXQ4YdyVDhG3AiZH+JsDn2/xs6SRfWs8MpwsC/zHMJdGGjnu
         5cxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795981222; x=1796586022;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=pLEB5o3EkwDM+FwH9pc+h5w8ss1k8GwCZFDWsMgqXOE=;
        b=pJtqcWt7boMRC2ADwvzR2/6B5tvwsNn1jSoXC5FTThxCMCcPVLhQ1XOs5XUM6aUeQ+
         ncphJYfF2Ngt30GuOUmBgjrG5SKRxn5Zd69M7jDMZ55GetAqhhAtaKg4z4v1dV/VGS/O
         ge3RimRvzmuZlzCE3zGvF1wzT0Afh7rx8tTAchizomFaYgHzFqfDiLuzmxskQQrwzz2m
         5ME3+txIrHSYqrUQJB/pXIy3hGqOIpGz2SvGd7QmpAjP6lstORMkbSXJzCfY9JdC8R7F
         HFuCsngdvGqEtZYgP0AIePS6pnx/ifNbEpVF+cyuvt5WPApCdh+WjJUsk2pee0XSrzaJ
         UpUg==
X-Gm-Message-State: APuU4Z8WP8JFmb1Gb6hY/dCS/BG11v4szXxxpzY/gBuP+fxY2ewCQz1V
	G+iDVKKOSH5D1p1bv3ZjebEhQJFwcfRczd8/doD00ezvlCue/G9oWr7Z/RTpoBhw
X-Gm-Gg: AZFdTZdLNVhP838EUgoylEGT6/YSD+6cX35cY3sn0h1JdPWpwWfLkRLVPCLTPh1MWe+
	jDSXAdXJlCTFFJt/ituV0ubHiiv0+gVP1ioWYQckGZYsvIPobJ+dJZGqSEkmux/gP9ZRKpGgO7Q
	Qx+dDGWrmPN+As5D3C+w0DH1JYNJyjPzzmj9IFw1qXHNpFE7cTH8CZ811cSYw06lSyg2tEZAIQC
	ClL1ixqtK9XNxpVKc/BHVJdOq2hp2XMV3DFNKHUUfFOwoFiGCubEDbn9xKDsi4NbNbF1c5OKNBX
	1X3++89gVGpzV5Mat4EaiYrA9CGx18us0GBjNmq/uBp7A9rhePOipnsLpFWK3Jlc9fkSzE1gUEy
	lVHuuBXWZ9tTET+Gxvz8qRLQTdDJc8JTh/cIS3qKDKQBb69HSdQDXOrpeDFZv0+0mP1LP7I33IT
	CHYBgoMEW1LWqbjTxSb+JzePZcBO8RR5epS6CrIfYVGNV8coKBDmw7YwY/1fFzr7ZqdR6OowpXS
	1T6tBpWp3H8z9iS1ryp68oJrgFoXZu/IvobUG31mtpdJ/bjefb6i6XzyEg0Bg7P/megk8skKARp
	haiPTFfB/1HrKis7jk0Qw87YIcoX6Q==
X-Received: by 2002:a05:6512:23a9:b0:5c1:ac60:14fc with SMTP id 2adb3069b0e04-5c1bc7c2ad1mr11388625e87.19.1795981222133;
        Sun, 29 Nov 2026 11:40:22 -0800 (PST)
Received: from [127.0.1.1] ([5.195.0.150])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c1bd043420sm7561895e87.57.2026.11.29.11.40.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 11:40:21 -0800 (PST)
From: Jiawen Liu <liu1298662399@gmail.com>
To: Mark Brown <broonie@kernel.org>
Cc: linux-spi@vger.kernel.org
Subject: 
 [PATCH] spi: cadence-quadspi: Fail probe on reference reset deassertion error
Date: Sun, 29 Nov 2026 19:25:33 +0000
Message-ID: <179598034377.2.7621737283468520430.pattern-ext-147.26@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-spi@vger.kernel.org
List-Id: <linux-spi.vger.kernel.org>
List-Post: <mailto:linux-spi@vger.kernel.org>
List-Help: <mailto:linux-spi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-spi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-spi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-spi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On StarFive JH7110, cqspi_probe() deasserts the QSPI reference reset
through the SYSCRG reset controller. The provider returns -ETIMEDOUT
if hardware does not acknowledge deassertion. Ignoring the error can
leave the driver initializing and registering a controller still in
reset, preventing SPI NOR identification.

Report the deassert error with dev_err_probe() and use the existing
clock cleanup path to return the original errno before IRQ registration
or controller initialization.

Verified by source review,
git diff --check, checkpatch, and driver object builds on RISC-V
StarFive with reset support enabled and x86-64 with it disabled.
Runtime and hardware reproduction were not performed.

Fixes: 47fef94afeae ("spi: cadence-quadspi: Add support for StarFive JH7110 QSPI")
Signed-off-by: Jiawen Liu <liu1298662399@gmail.com>
---
 drivers/spi/spi-cadence-quadspi.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/spi/spi-cadence-quadspi.c b/drivers/spi/spi-cadence-quadspi.c
index 44d96b8cf8f0c..dd9fd5b7cdbff 100644
--- a/drivers/spi/spi-cadence-quadspi.c
+++ b/drivers/spi/spi-cadence-quadspi.c
@@ -1896,7 +1896,11 @@ static int cqspi_probe(struct platform_device *pdev)
 			goto disable_clks;
 		}
 		reset_control_assert(rstc_ref);
-		reset_control_deassert(rstc_ref);
+		ret = reset_control_deassert(rstc_ref);
+		if (ret) {
+			dev_err_probe(dev, ret, "Failed to deassert QSPI REF reset\n");
+			goto disable_clks;
+		}
 	}
 
 	reset_control_assert(rstc);
-- 
2.34.1
