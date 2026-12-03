Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796289094;
	b=mbq3T7tJSv/a9ehWdYrkjThVDPb4WwQn3Xcjxwxu+0+LflFqLRBXeUGLIuWjBYtcEw6I
	 k/DP7EnJuBRZz/lWVd4lHYbPc2dbjFNdNJD9l8kFk99KCMdVT4hMEeQX+BY1ep4Udarki
	 v59QBMgeTnCC9Rrpm5epx7tQbhT7cQKyS7rayE27S+AedRZQjQ9Sr3bwMyDVVkIlwG2j9
	 ZXcR4iETV8hzB+Q78RAEb1NkU3aEl8vPkAYuSsopPOWgSnqSjLf3zFNsaBuo9CKgrdWA4
	 uAckHZXoUvIZuMNUReUYB/KwMFtq2CWvK6RLANOKGXr68eoBbqkE2+Bj/BYD+6TxyHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796289094;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=/9+J6AU+ZVOCGE4ysrYJhpi4ZBCdjxiDf+AhSIC6JWs=;
	b=NJPDCDj0ERXOe4HynunrS4MprWPyItFZm6j2iEz6y8tEQuVefFQSn6giJUbs97jWOeOf
	 GeH5HsdtVv1XnWjRaz6lc63WkXIkny1TG+vzXrRZhgZu1YUHKOn7r2CyOo97n0j9F5mhh
	 BCL4RV5dG56GmwoBpagw/90JVSg+1vFjS7RxT1SUUGd65nk+/d5sRJnuHktiAMDlxkNjB
	 q649gQKs9huf0LTjtt+oz8YKxjDBEiETP7fENXJyHh8JPsXVwdOFMg0ujlUpkbi6PM0vZ
	 vR4VpPYiILMLoBmpN8fssUc+IC0XHK6l431iSVDcTL+yQ2MfVKs1lNz5GHMdbB+gMAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=wHgT6UH6;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7717D606A322;
	Thu,  3 Dec 2026 09:11:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7717D606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=wHgT6UH6
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 0D7041A1911;
	Thu,  3 Dec 2026 09:11:32 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id CF699604ED;
	Thu,  3 Dec 2026 09:11:31 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id C3B9D11EA1F2C;
	Thu, 03 Dec 2026 10:11:28 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796289091; h=from:subject:date:message-id:to:cc:mime-version:
	 content-transfer-encoding:in-reply-to:references;
	bh=/9+J6AU+ZVOCGE4ysrYJhpi4ZBCdjxiDf+AhSIC6JWs=;
	b=wHgT6UH6VZXHTSRQSq4bm0UOQPPGPvJ9wR5Z1EwlvOHN1VkbrBaHkXY3c9gsA8ll+l7ilY
	+ZNCmH17Rm7WeZyrA0tdfcddawqX4TxXP3+8rKN+2ZwN7nj5WNlzWqIn28mpqe3wkIgaK7
	ptGDe3+qV+dmNJjGTqQUjynvzf1CnQawCpkdI/VHv2R6+j7PxAkZWHK+roP4jb/dyNRdA/
	3eD6+YhNkvga+AIEtVLLt0K2V/k291UlMjYn5Ep73JdRACUQbv4jLXQZ07pQW2qxAfjN52
	dBXvKbNskDrhqyU3mHb+tXvpIbgx8AENwd7ofBpL4Jp/YAFFVdC1FUE7DOAHNw==
From: Paul Cercueil <paul.cercueil@bootlin.com>
To: Mark Brown <broonie@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Kees Cook <kees@kernel.org>,
	Tony Luck <tony.luck@intel.com>,
	"Guilherme G. Piccoli" <gpiccoli@igalia.com>
Cc: linux-spi@vger.kernel.org,
	devicetree@vger.kernel.org,
	Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
	Sunil Kovvuri Goutham <sgoutham@marvell.com>,
	Tanmay Jagdale <tanmay@marvell.com>,
	Paul Cercueil <paul.cercueil@bootlin.com>
Subject: [PATCH v6 4/4] spi: dt-bindings: cadence: Make XSPI's IRQ line optional
Date: Thu,  3 Dec 2026 10:11:12 +0100
Message-ID: <20261203091112.9449-5-paul.cercueil@bootlin.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261203091112.9449-1-paul.cercueil@bootlin.com>
References: <20261203091112.9449-1-paul.cercueil@bootlin.com>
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
X-Last-TLS-Session-Version: TLSv1.3

From: Tanmay Jagdale <tanmay@marvell.com>

The spi-cadence-xspi driver will happily work without an IRQ line
registered, which means that this IRQ line is optional.

Signed-off-by: Tanmay Jagdale <tanmay@marvell.com>
Co-developed-by: Paul Cercueil <paul.cercueil@bootlin.com>
Signed-off-by: Paul Cercueil <paul.cercueil@bootlin.com>
---

Changelog:

v3-v6: No change

v2: New patch
---
 Documentation/devicetree/bindings/spi/cdns,xspi.yaml | 1 -
 1 file changed, 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/spi/cdns,xspi.yaml b/Documentation/devicetree/bindings/spi/cdns,xspi.yaml
index b19c2e051e18..b9b8e0cfaa92 100644
--- a/Documentation/devicetree/bindings/spi/cdns,xspi.yaml
+++ b/Documentation/devicetree/bindings/spi/cdns,xspi.yaml
@@ -56,7 +56,6 @@ dependencies:
 required:
   - compatible
   - reg
-  - interrupts
 
 allOf:
   - $ref: spi-controller.yaml#
-- 
2.47.3

