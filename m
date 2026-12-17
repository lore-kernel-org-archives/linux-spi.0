Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797524637;
	b=J+9t/pI+Bw7yp0jKuUi2eNNAKgtXOPRy6oi1CW1jBiv58FzQJs6UqZChf7ImWOKP1kw+
	 b/D/1iPrDfPy2Xr0/NTMsaSiL130NjEdPB2wbaYDX5yowrJb7ZnSNRVUgTmEg5Sg4MT1b
	 zFna+sPEzDQ/ybfnDVqpVbJmccFzu2nvY0RSZvxi/GjdwpeXC3eQOEwUsjTX8Ud3Wn1Zv
	 VEYsLN2PIt6R1OYhqQrtTZRhkWdlAATXI+3suT3sQlTnyCLXimkx8LW1KsRFjkr8Wc46k
	 SF8od+ohhlT804tI7UaGO40IzCTKmKtFSQZkfrqOHfmqGqhPrmVqtvXGF0hTYsbaw1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797524637;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=ExyHvvNR8o7Fs/JktzxO+PJB7xRlSH6MfztGHaOhYnY=;
	b=an2OEYKOoDXY3pL2nXWNgCHCVXeKi7Q8MbEIFUASaDaDcLYsoA3KSmtJnuWbP39YOnzn
	 GZ2d0M/+kZv1cq4ezFQHcBdz6VwAr2Z0CHNoLSekxkM/YD3TelHOKzR0m5QX+AZ4zMqF+
	 WMa+QLr02KQgQrKO+3naKUtu/CO34nEoWHZxe9RAor0d6FomgX/oPCjeiO9OBI1l2mDje
	 RbL+WsACR0nrHm2RzY73uFt0RsB6FcgOz9daYobwkDGx7mybOUzZYRBJTrKl+fulXxY5E
	 a2iylQQorx/34CN6xPT761IGwPvTHnFRmWEQLwVAo8OX2gjx/ZLAV6aQH06XSeIPFZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=KtGXRHLC;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70D35606A338;
	Thu, 17 Dec 2026 16:23:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70D35606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=KtGXRHLC
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 167584E41A03;
	Thu, 17 Dec 2026 16:23:56 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id DA27F60439;
	Thu, 17 Dec 2026 16:23:55 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 84D30103C19DD;
	Thu, 17 Dec 2026 17:23:53 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797524635; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=ExyHvvNR8o7Fs/JktzxO+PJB7xRlSH6MfztGHaOhYnY=;
	b=KtGXRHLCGWKFnpNRxWcxwRsPeqMnLDZe9ASVScAZBl1uuAspLL2G/DkTp5Rb8IyFKPtg78
	8p6yiXoHPE4F9yGGd0XTxpi+BmwCBIo14Btmfy5XZJhNqe/LMwlPAZPxDzNtrdBTkhGgOL
	vqV/vLKQdmuvnv9+j+YY5ypfsOfv7sSRMNaFIHMa3vtFI9eG3PtCVNLbQNbOV+Ggq9Eu8c
	3/y5UWGz1kkGizkgGZZzimZX2cM7nFy6ajn7N5a+44FC480es/6BGNJ6h6wuHhRJ/Pz7uw
	CfGhdfsGhDSMaq6p0LXvIS/iE550EyGdczq2KXzF14L5atOPygRjyXPp7rhklQ==
From: Miquel Raynal <miquel.raynal@bootlin.com>
Date: Thu, 17 Dec 2026 17:22:55 +0100
Subject: [PATCH v3 3/3] MAINTAINERS: Add myself as Nuvoton MA35D1 SPI
 controller driver maintainer
X-Mailing-List: linux-spi@vger.kernel.org
List-Id: <linux-spi.vger.kernel.org>
List-Post: <mailto:linux-spi@vger.kernel.org>
List-Help: <mailto:linux-spi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-spi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-spi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-spi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-winbond-upstreaming-ma35d1-qspi-cont-read-fix-v3-3-d3ed245d2435@bootlin.com>
References: <20261217-winbond-upstreaming-ma35d1-qspi-cont-read-fix-v3-0-d3ed245d2435@bootlin.com>
In-Reply-To: <20261217-winbond-upstreaming-ma35d1-qspi-cont-read-fix-v3-0-d3ed245d2435@bootlin.com>
To: Jacky Huang <ychuang3@nuvoton.com>, Shan-Chun Hung <schung@nuvoton.com>, 
 Mark Brown <broonie@kernel.org>
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 Steam Lin <stlin2@winbond.com>, linux-spi@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Miquel Raynal <miquel.raynal@bootlin.com>
X-Mailer: b4 0.14.3
X-Last-TLS-Session-Version: TLSv1.3

I have the platform, I currently use it for my developpements and
therefore I care about the clock controller driver and the SPI
controller driver not being constantly broken. I would like to step up
to help the Nuvoton team (not visible in the diff since they created
an MA35D1 catch-all entry) in the maintaince of this driver.

Acked-by: Jacky Huang <ychuang3@nuvoton.com>
Signed-off-by: Miquel Raynal <miquel.raynal@bootlin.com>
---
 MAINTAINERS | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 41db3b707346..0ba12461af0d 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -20036,6 +20036,13 @@ F:	drivers/nubus/
 F:	include/linux/nubus.h
 F:	include/uapi/linux/nubus.h
 
+NUVOTON MA35D1 SPI CONTROLLER DRIVER
+M:	Miquel Raynal <miquel.raynal@bootlin.com>
+L:	linux-spi@vger.kernel.org
+S:	Maintained
+F:	Documentation/devicetree/bindings/spi/nuvoton,ma35d1-qspi.yaml
+F:	drivers/spi/spi-ma35d1-qspi.c
+
 NUVOTON NCT6694 MFD DRIVER
 M:	Ming Yu <tmyu0@nuvoton.com>
 S:	Supported

-- 
2.56.1

