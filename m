Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796878010;
	b=2wwXfg9h1u1Py5hifi0Z6Fd2w0cRpx+RUqaDT90UBdBav4k4G2eeSK7itv1YpC2UNXcz
	 gs8SyeOkJ+JpYwPi4z/FRzutl8rbM93RBZkzF9JvNSS+1DdjTI1mgz8QRvoGHLIFuHA7q
	 RraQj26shPU7ZPUP/R2p5lPINFLs1aD/+RTwDwLDMMaWmMtlhnPvH+t61eNHz6J3teauC
	 3UlO0ja8f4flg40ES4DUrZYQdzIEdjyeO1ORfdL6rSNvyOjez4vBRh/0TFY0dxPLgVdOJ
	 p030+nx0poa0MtBC1xHI+UNbJdapqvICwau+rMUnA2VAFqEy/YoeZx/PlsyecKmmIjA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796878010;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Khbmcf0sK7EoX09aY992oujAvHRTQBf9uzXhSe/G4AM=;
	b=Jlk31qLA+kpSphBde/tnJMXS3NkqwxVTOZYTqyohZY9da3HLQDpdLqNY22lvMhPR79CL
	 6nBHW5Et9Nb9z75GusGkJHu5vDN82jQWpzqkecGy1iXXLcNHH4q+aNScwe8ckVZQHKMdG
	 cxJyHkKwRFZ1KX4XH0LFjlr0eJ0HvsvPVIv5kZ9oCHefFB1/vcFxMVLM3V7p0aeXa42el
	 UMajJF2AsmBjzhjHKd+eKXVFI2Hd2NuOcIfePxIlWlX0z8Dfb5kD10sEqiL0NjYgPlvft
	 5+M6snOlTh29dcd4zlVq6HJWZqW8YFPkLNyqS7soOdEFGKeKkgvmZf4NaviWXsrEkPw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D+4YwT5q;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3EA1606A32F;
	Thu, 10 Dec 2026 04:46:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D+4YwT5q
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796878009;
	b=02Wl9wEmo2geJM1H/D86oJ3xYCAvxXzDq6zpKSBxre8kOWZnPDWN3eS2ARuG8FPfBiAZ
	 JoEjfyoQAD9e5+FwbByb4jRAYc4+pidgeGZ7lNumIpkGIFjOlLllxyYcXLVFk/t0ziExi
	 s1qntDRha54BB8iCXCe79fLxA+iszqqaQuYf+n9JOVfF+3QKoDhzQmcbeJSLb3Y1jU5CK
	 9moU0Vsp/U+Te069hdHxwlucj2WOjkeJl3Fut3U5hgYybf6Jgh2z43RBEU+SoUkDQ4zXu
	 vmuYeeZic2+nV+ROgRrsvjHW1oFuGIcgKzCrcf39qAfjQjrfxfn6YBcVPc/sKY9+KLQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796878009;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Khbmcf0sK7EoX09aY992oujAvHRTQBf9uzXhSe/G4AM=;
	b=Jr76TtYv4+U8rP1dgiopc2kfCCRFKHiq0h9otKDr6sckB2RiopYx65DJqxddvztoryJr
	 ylJY4HM2balyB9prdxIOfKgjtpR8EBi2AfxcAL2FqHu+qSbQXY2fBHwSWTIY+aPw9SsCz
	 a4NkND4slMFyn7EPTfNa4wX080/ggFVZ6PzNHqKsZkyD+0w032Ox2Y4xju2Cuya4Mey9i
	 jCqgecmCWwZlLlu7amvSxzsvlpVWlhiuIq78i+nIcJPWxwX+31/lIeRjUGNWc5DuoClqx
	 rL9IymigC+6l6UFAFvpkIAm/uG0XwA98IiTCEncIXtKFRYgpO5frbuyhHW0UFv+LgxA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 3D43D1F00A10;
	Thu, 10 Dec 2026 04:46:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796878009;
	bh=Khbmcf0sK7EoX09aY992oujAvHRTQBf9uzXhSe/G4AM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=D+4YwT5qiopIFiqcd5F7PrvmYEKX9v20LeoUHaULVjLirOh8Z5NMkEYl0Fr+U2X7X
	 Mx7wbb8R3wc7i2Y+3w/r/n2WJAlAL1swpeb1/esVh6lkZTiSC9b+vZWRb9K8raIPwK
	 44iYkTlAwq5I6vCHvC4nuxnYc08hGCPeOaHmaxtoPANor2G9IKsEHar44blA4Pgr/v
	 MxnTwzbrbG21+phx0HyHZHegGIkJl6VonWN7hJDkB/FCjCOJJPyncUMqaR8Ydt4C0d
	 Axv8I8rHkUiY9F+o9hr/8D3l2lbBnUdJIxXlwnRX3MoBg213G/KJg+tbxMTN7/rCaz
	 /8xGh+/uEu1tQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C28A951D96;
	Thu, 10 Dec 2026 04:46:48 +0000 (UTC)
From: Long Zhao via B4 Relay <devnull+longzhao.ambarella.com@kernel.org>
Date: Thu, 10 Dec 2026 12:46:33 +0800
Subject: [PATCH v2 1/2] dt-bindings: spi: add ambarella,cv75-spi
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
Message-Id: <20261210-cv75-spi-v2-1-8a2d99a83213@ambarella.com>
References: <20261210-cv75-spi-v2-0-8a2d99a83213@ambarella.com>
In-Reply-To: <20261210-cv75-spi-v2-0-8a2d99a83213@ambarella.com>
To: Mark Brown <broonie@kernel.org>, linux-spi@vger.kernel.org
Cc: Serge Semin <fancer.lancer@gmail.com>, Long Zhao <zl020895@163.com>, 
 linux-kernel@vger.kernel.org, Long Zhao <longzhao@ambarella.com>, 
 Conor Dooley <conor.dooley@microchip.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, devicetree@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796878006; l=1353;
 i=longzhao@ambarella.com; s=20260730; h=from:subject:message-id;
 bh=KXAiSw/8MSkPHTWcgfHU0ZiiBolDYFs9V9XBhzFhSIo=;
 b=+hGcSRXXIkjQRHIdaeuuHpfcb4h33apUW2DaPjbTNnfVlEUe8Gwfjlm1BSy7CS955NqGvzrya
 GgKQO1Z2de+AgTZ0IrlD+ikbP+Un2dhQB7zI3bfArrAeNyNCKM6Ziro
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
Acked-by: Conor Dooley <conor.dooley@microchip.com>

---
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


