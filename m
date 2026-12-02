Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796217759;
	b=ZClwmyKR9ZJsNHI86wQQiPZqSCWFvceTUGSeYN/y9b9IrKvuu68+GFZeTmqtYuc15+64
	 ZkSvlh1M4zwl1swvccADplpgHIc9uw5LC9AZdlg2FzgEhsi1XcwZIq1RPwJKJys+gz/4x
	 roq7M8mbw+lj6yVvVyf0+i35saY3gnCVbyRntCI4UKegZ7F5Dbs8rh/cbznDPGlI5bojZ
	 wttiMn/li8lkrPUcRI7bIg8fRrn29PLr7keuJsbO44rDLVKYv+x4GfG8MMMiBPDGNp7km
	 TUBQzgz+eR+impN5cqg28Xf0oLunnCiH1R1mXpANbiSRT5yeDUbQXF+vyjUFS0I805w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796217759;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=MjQBddN26r8xeOSHgaH82gVs1O78YK4uDnbR9n5gewk=;
	b=2pFckAZKiZDE8TzQANtvLDqfjmf3Oq60GSOMU3qcej6N3Cr+WleVnYGRmqU1BBsn3Wxy
	 cyWQ3Hq7BVpY4oijCGvi34ah4kAwff2/GsAGqivVGPpQKAsBAT3oKraHrliPuT0hjBnLV
	 DCnaFbC5pzCnU1OdNMzfICrbpxT/UsMGGLYN5lZfIx2QHTKEpSVQVKVW3dJ/taU4i6pUD
	 /0NFwCJfKqq2PYHeN6ErmPReyrA6boZ4EX0NX9R1w7FqlSNZWDsB7AgYnp05Zhkj06+5Q
	 r59NY8tV+NZRiXkqX5cckXcjvVzaRkzEdXIbg9m8zIk7DZAFG7SOo/0jFP5WLSDLDPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=A0q3vbBL;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27A05606A31A
	for <linux-spi@vger.kernel.org>; Wed,  2 Dec 2026 13:22:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27A05606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=A0q3vbBL
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 0B6BA1A18E2;
	Wed,  2 Dec 2026 13:22:38 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id CE58E6075F;
	Wed,  2 Dec 2026 13:22:37 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id EF88711EA1908;
	Wed, 02 Dec 2026 14:22:31 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796217756; h=from:subject:date:message-id:to:cc:mime-version:
	 content-transfer-encoding:in-reply-to:references;
	bh=MjQBddN26r8xeOSHgaH82gVs1O78YK4uDnbR9n5gewk=;
	b=A0q3vbBLY+rNUHuE28cbwCCW/f/5giVZ2GzUk1jd5fdRf0CKay8J13dyiBKJidKirb384A
	hQewrV848YbV+W8mC6y6ij+fideM8MNQeh+IAqY5x9nNkx3KvqSFtNuCD6RINnD7RKs3y+
	/rdYl42bkQvDKMyBh6bVkQtHx5JARLomswVAys/1YYtRs4/j4DpeH9FNc/a3uDoITD2ew0
	663zZSvrhv90gWIuSKMzSOJv0j8rnZ2tUTc7hmABqOTGDfzM36/HEDVPA+qX9ANWcBpwI/
	3iFlDxv8qdRBfxXn39PoStGzTmlXecHwwzMEVuLnCpc8hRd+OqWSEkT7ZDLaGg==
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
Subject: [PATCH v5 4/4] spi: dt-bindings: cadence: Make XSPI's IRQ line optional
Date: Wed,  2 Dec 2026 14:21:35 +0100
Message-ID: <20261202132135.470814-5-paul.cercueil@bootlin.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261202132135.470814-1-paul.cercueil@bootlin.com>
References: <20261202132135.470814-1-paul.cercueil@bootlin.com>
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

v3-v5: No change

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

