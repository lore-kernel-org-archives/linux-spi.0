Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796721525;
	b=icgMpKTYf76iQ5c7FvzpGslWZtB/8mY50PzXAlZuzppH56vBFeo8LG0XzJyavHbLVVQg
	 SWQwB5fA8pH9oOVIgNC7pZFUtxWRHGCMhNtfs4HG7I2mY/WI48LaD483SiqWEW/cIZr+I
	 6tvLA/HS8rvoC2QD57pDB+YxrmA6WF2rJ52KJu5QJqcPfRqRvh1/ULizHJ3UB/eV5udui
	 9qUJrB5gEHVR3CF92cTv9KpT5xjRRpD4sm428P/y39DQpxLUiEhAs1DOSQ+LVrIE08eua
	 Pv/LVDFCWm+s7Z50fIGzq7krA8GclSZClbTOhRCMwbDtkwDf89Wcbukm9G0pQZywYLQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796721525;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=4YeWNKkd9yP6NHMEm2W5Ej2Eha2qdE8NxbOjvq/SW88=;
	b=Ze2PtL8BNjCYEDR4tEYAD5FSuk4NReyVHPSVfD1QlGladiGrrG+DpBm6VBd1Z+DxyyIX
	 e28iiRJ4jCXfLhwGhzOD1Z2d8l4JFDMIjHv0qYFWjTLFWX8KPeGcelsT9Q7n2+mvHC592
	 6B6intvYTxr2q3QnhMX/g64KDajlJV2rfLPPNHXwtSUh8FU5WSLUTvg22KqOGPTDT0OaB
	 Tg9fyDYg4Oq6qCBbB4h5AXOaj/wI7yzZtr3NsWEcvniD5Lq4ymgXPduwJI3xgo1KW2FAN
	 Pur0OR+N/blyXnHeNUKHfHMdToKIXaj5GjlVPfV3qKlqGxWHnx8/DLnpmWfCIK4qtxw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aAbCCpJy;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48AAA606A31D;
	Tue,  8 Dec 2026 09:18:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aAbCCpJy
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796721525;
	b=ceW3/zggNgpoh2lrm54vaXWptyr6qQHWJmSblqv1e4E7plCQSBxUtJ+eGuoY78HB8zH8
	 ZVHeH3H5RVbw7Wemf77GnPN2ouQPD5LzHZxBVXEu4X/8f9CZdpStoKgPmfhAXH3hlZWgR
	 YDXlPwYJyqyAPyPnISzsbwT8kJQQXuqEaTBNnahrrCmn5ISzB8UwHQ6sZv9BHh7aUBhNm
	 4nkZgdWtJQDg7S4gtc8rm+xdwsBkv7NnjrKhP6gOIUQqy7NC4GCr0BUPq2kwg+Ms2fJRX
	 gI1HESqaoL1RT2cau4Uid0UQcHGv5+7JT+/FfVUgwJZ3hImOEuzPeOB/GX25FGSznAA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796721525;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=4YeWNKkd9yP6NHMEm2W5Ej2Eha2qdE8NxbOjvq/SW88=;
	b=ON22QDKwdgMVnck0wcaIDsxrl0dcDAYa7QSqiBkdfLpu8t1XxohVxFUScMArQei27TaR
	 wlr05LJR05Vt0OhNqCfAMkOEAnW/ajsjeb4oMx4Uz1JnJg+IONrA1XOqobsDTgrAynQoD
	 edx1tFr6hA7oIuWW/tYm9jfmk4TNX7nIlShpGDMf1d7xr79o2h6I09mtsKPAiQHHgwC4E
	 lZZ/WQFgkldFwLgIloOQsjUpzObJzvBA0EPnfk899wl6GvGDhWhRDWHWBRdFHNU3dPFwy
	 tMpms4COhl2mDxbkNp79N5kgYF/tqBuePcJ8mSD5cVvkjE1LUX67ifAtLwqf76a5qAw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A01F81F00A10;
	Tue,  8 Dec 2026 09:18:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796721525;
	bh=4YeWNKkd9yP6NHMEm2W5Ej2Eha2qdE8NxbOjvq/SW88=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=aAbCCpJyWyx5kmmsIRNtNCL3cujRYQxbEMQy/2GQCumyHqUZKJcNu9/DmLef3otKz
	 H2qkO8WaAgBxiWrKBKRjWOPJLT0jH7ks78RctsLlJd2+AkiN+NB5TQHjF9C7f4O/S5
	 g6lUmYHq5b4VV9Cr0plNt/o1VpkdT0bErtG+ynfLthjonAZCIK5VRUSpRBeaqL0iG+
	 7UFcrto+dpTGg/ZzCz7Ne8ie6ALCKrzL/Kvi6IUE9Hd4RvG8dw6FjtLgAxbi07D/1j
	 QjjJ01tpDCDgJrJYL+IDm71ndgYvcUS1eskKtFAQwpm5OTWi7IrBlSYuXJCsXndpIq
	 ZUDyq2mU/p6Dg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 2730A51243;
	Tue,  8 Dec 2026 09:18:44 +0000 (UTC)
From: Long Zhao via B4 Relay <devnull+longzhao.ambarella.com@kernel.org>
Date: Tue, 08 Dec 2026 17:18:25 +0800
Subject: [PATCH 1/2] dt-bindings: spi: add ambarella,cv75-spi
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
Message-Id: <20261208-cv75-spi-v1-1-f445f8090c65@ambarella.com>
References: <20261208-cv75-spi-v1-0-f445f8090c65@ambarella.com>
In-Reply-To: <20261208-cv75-spi-v1-0-f445f8090c65@ambarella.com>
To: Mark Brown <broonie@kernel.org>, linux-spi@vger.kernel.org
Cc: Serge Semin <fancer.lancer@gmail.com>, Long Zhao <zl020895@163.com>, 
 linux-kernel@vger.kernel.org, Long Zhao <longzhao@ambarella.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796721522; l=1111;
 i=longzhao@ambarella.com; s=20260730; h=from:subject:message-id;
 bh=/e0aU3g57m5TLGmZfq4bWMWCZcrQ+pO91g+hZSf4mgQ=;
 b=yJeAba1cIkIpanHGljFsyHfRMj4AYWgy4zIxuZ52Tp4uPbeI6nZVugGm7pihWdNatS9izpb/p
 Ek/8uOP2QNgBuPz85k0j2WPWWMG6YdmGX+eCb0yJHTvcl+2qCUpH6on
X-Developer-Key: i=longzhao@ambarella.com; a=ed25519;
 pk=/xGhPTOX0/eYsyTWzyjjgAIW1Z/YD+IlnOnvcdRozow=
X-Endpoint-Received: by B4 Relay for longzhao@ambarella.com/20260730 with
 auth_id=903
X-Original-From: Long Zhao <longzhao@ambarella.com>
Reply-To: longzhao@ambarella.com
Content-Transfer-Encoding: 7bit

From: Long Zhao <longzhao@ambarella.com>

Add the Ambarella CV75 compatible string to the Synopsys DW APB SSI
binding. The block is Ambarella IP with a DW-like register map, so it
is described as a DW APB SSI variant.

Signed-off-by: Long Zhao <longzhao@ambarella.com>

---
Cc: Rob Herring <robh@kernel.org>
Cc: Krzysztof Kozlowski <krzk+dt@kernel.org>
Cc: Conor Dooley <conor+dt@kernel.org>
Cc: devicetree@vger.kernel.org
---
 Documentation/devicetree/bindings/spi/snps,dw-apb-ssi.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/spi/snps,dw-apb-ssi.yaml b/Documentation/devicetree/bindings/spi/snps,dw-apb-ssi.yaml
index 95a5bd894e93..d4f4a7b9c8c9 100644
--- a/Documentation/devicetree/bindings/spi/snps,dw-apb-ssi.yaml
+++ b/Documentation/devicetree/bindings/spi/snps,dw-apb-ssi.yaml
@@ -48,6 +48,7 @@ properties:
       - description: Vendor controllers which use snps,dw-apb-ssi as fallback
         items:
           - enum:
+              - ambarella,cv75-spi
               - mscc,ocelot-spi
               - mscc,jaguar2-spi
               - sophgo,sg2042-spi

-- 
2.34.1


