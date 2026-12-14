Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797235888;
	b=ZuPEJC6X7sZklnUbE9WLQHMNe9s3Hj7rOa/F2q9WtBHqq7CBKG+In0qeSU75qkeY7N1n
	 zCcihdOicX+W71SIWRGJGIVldj9UcsJ8OJjPSpZHXb2FqGMXzROZQXeec170vKFitpj6V
	 XOaqT9g3yUTzEq4SV0vyHRDzPejuzXBqEAeNuIW0WXIlH86bIqfMKSsAcPT+LdzRD00xJ
	 DTQR2HFDQ+IcbBk88l7FTy1vc2xR/6NbXCWOXHJZhNpdrAhSx9DVtDojb3b2aMMrvOGRS
	 54xZYRoqhgLA6p+xH05ggmyJ4Xe6JT0tNqUbtM6OMMtRB9DdywbiXgVmtaB5kIWcmnw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797235888;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=oBym5Tvjw+NlvY46+OL5DknsgiB7fc5fB+6ScLWq+sM=;
	b=3lwG7sgh6Cfg4wACBKvfT6oMe0t2983VgTiX9Sftd2TdwvJcUns6lQK4MYYojoy/jtnx
	 zBj1ySF6yBot0BtUI90phSIKOLqq/4jmlMQbfJK2QuW8P5yXEQKpkCEuzAQE+CASXf48b
	 e4URzZZHFtqIkhAXQwbzOviPj5ciMxzIa1yp8iWK6GmPkbH9HYitOHFb2ujK86OgdzZLO
	 obACxFrlJ4AGPNAOu5Hh9Di6ptNQmBlKlhtFIDXELmnm3Zl317tgtA2bmleQlYCfkKdqL
	 AdR3RxPGIMdU/rww6vMPwbfv8V+8gTL08ZYL3yHd4O0N1Js5X/utYIKYEMl+oC2rtzw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aX901umV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A557606A329;
	Mon, 14 Dec 2026 08:11:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aX901umV
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797235888;
	b=NqkMSpzP361l/Fvhap3o3NkXlBP4/pwUyPDLbmc5el/Wy3SX0Rng5ljKdPSen8hmRZvZ
	 WqkeioQ4vhypHaVGdqWFeZI8SRFLYdEjik2uQ1HNPEl40qg1X67DzeLfh0sfTcTMj7x9S
	 MWaUqkKv0HVeEPYsOfNtOKSX+R7sIilNrO0BrXqMaY3A2RuXRLTXkURzhGJF7kcLGayM1
	 T+PSjqxAiuUSsxn2qdMfOE3Eg4unGeUNpjRR/iLVjG/cGD6HfyWS1KR6QYvbFD6NH6CZp
	 A6xCrtEv9k4Rkh7dP4Cl+oTuSeLnD9/2jer4n0otgWTUA5pVuDMKqljjMcFaVbh/b6A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797235888;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=oBym5Tvjw+NlvY46+OL5DknsgiB7fc5fB+6ScLWq+sM=;
	b=DJtKx+jRfW+oucynxmNYt0nNvGkL0LljvZcDOvp5O+jU5TP+M3Vit1WaVLOdaA2Pegpc
	 vt3jsNOTMzNWAbTTsi8DPCtnrShJgXeII5GAmCNRcHl7cD1TmPN50WYk25uj1BefJ9y/W
	 11ZcWfJUb05Apu1xCCB9lFNS6K7NSXpelEFYObw6rKZ1ZVh17ljJyWDjDS5wCmR8ZAzp0
	 dUBtdW45P071alCJjnDTx0Q7o9cuNyoOZ45S3gGbGBLs+yEApYykoNZbSy9bbVlwmqTSE
	 P5QOi05rNG6GSAD+mU1wRZcgGEkfvVdcLanGN+Aj9j/oSdnpEyhdEuigdxzmPsgkh9w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C73C71F01567;
	Mon, 14 Dec 2026 08:11:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797235888;
	bh=oBym5Tvjw+NlvY46+OL5DknsgiB7fc5fB+6ScLWq+sM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=aX901umVSB6tzbVPLtvmc2utJIEVVD2PXkxLWA00KnHV+++/XcJ6ipGth68Bzs5ur
	 /gweHKNrh9lq7vlwffz0jQJbdsGJ/B85X2BQhCcgQt8AQ7+OUNxmmHmel5jdJrlNtg
	 18k0xspyBWBfVpB8LOnye5y/8UY3KmRw+ThBYgf/AdE4lwQlvYaTrY0sZNfs34HYXx
	 FTabUY++K+lvrdyFJGQPXlkV9CPmgl2CSEfA6lgXTg2Y6iuqQuvVTdBk2taxQ5jGmm
	 U6GFlitQaQcVggRc0zf8h4JRXDF+v6oplnYNWzV45p+IfHpyOwPrijztpuN55P3Tog
	 U962EFmhrJJqA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 52AC953A61;
	Mon, 14 Dec 2026 08:11:27 +0000 (UTC)
From: Long Zhao via B4 Relay <devnull+longzhao.ambarella.com@kernel.org>
Date: Mon, 14 Dec 2026 16:11:24 +0800
Subject: [PATCH v3 1/3] dt-bindings: spi: add ambarella,cv75-spi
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
Message-Id: <20261214-cv75-spi-v3-1-388f32ffb61e@ambarella.com>
References: <20261214-cv75-spi-v3-0-388f32ffb61e@ambarella.com>
In-Reply-To: <20261214-cv75-spi-v3-0-388f32ffb61e@ambarella.com>
To: Mark Brown <broonie@kernel.org>, linux-spi@vger.kernel.org
Cc: Serge Semin <fancer.lancer@gmail.com>, 
 Conor Dooley <conor+dt@kernel.org>, Long Zhao <zl020895@163.com>, 
 linux-kernel@vger.kernel.org, Long Zhao <longzhao@ambarella.com>, 
 Conor Dooley <conor.dooley@microchip.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, devicetree@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797235885; l=1347;
 i=longzhao@ambarella.com; s=20260730; h=from:subject:message-id;
 bh=2yY9StPDehfODXNbPmLY3h2WxpT0ewWGzdDXW8wczDU=;
 b=ExtoVHNfO7o4v1wzNU1518hP/jGyjmhipfkRlkOQ1kbwE6forrrrGjj5u+Xqpl3Nki66XW+FE
 vJeQW+aL7S3AdutKCHmtk3mvrKQuCCOKCCa4seuAnaUrOmHFcY0kjFi
X-Developer-Key: i=longzhao@ambarella.com; a=ed25519;
 pk=/xGhPTOX0/eYsyTWzyjjgAIW1Z/YD+IlnOnvcdRozow=
X-Endpoint-Received: by B4 Relay for longzhao@ambarella.com/20260730 with
 auth_id=903
X-Original-From: Long Zhao <longzhao@ambarella.com>
Reply-To: longzhao@ambarella.com
Content-Transfer-Encoding: 7bit

From: Long Zhao <longzhao@ambarella.com>

Add the Ambarella CV75 compatible string to the Synopsys DW APB SSI
binding, next to the other vendor variants.

ambarella,cv75-spi is standalone on purpose: a DT that binds only to
snps,dw-apb-ssi would run the generic dw_spi_pssi_init() path, which
cannot operate this IP. writing-bindings.rst forbids such a fallback.

Signed-off-by: Long Zhao <longzhao@ambarella.com>

---
Cc: Conor Dooley <conor.dooley@microchip.com>
Cc: Rob Herring <robh@kernel.org>
Cc: Krzysztof Kozlowski <krzk+dt@kernel.org>
Cc: devicetree@vger.kernel.org
---
 Documentation/devicetree/bindings/spi/snps,dw-apb-ssi.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/spi/snps,dw-apb-ssi.yaml b/Documentation/devicetree/bindings/spi/snps,dw-apb-ssi.yaml
index 41ec69f5dceb..005bc2f7d0e7 100644
--- a/Documentation/devicetree/bindings/spi/snps,dw-apb-ssi.yaml
+++ b/Documentation/devicetree/bindings/spi/snps,dw-apb-ssi.yaml
@@ -71,6 +71,8 @@ properties:
         const: microchip,sparx5-spi
       - description: Amazon Alpine SPI Controller
         const: amazon,alpine-dw-apb-ssi
+      - description: Ambarella CV75 SPI Controller
+        const: ambarella,cv75-spi
       - description: Vendor controllers which use snps,dw-apb-ssi as fallback
         items:
           - enum:

-- 
2.34.1


