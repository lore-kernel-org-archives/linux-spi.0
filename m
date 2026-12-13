Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797150805;
	b=vF1URkwGwkmaMLpQ0PrBKrnT21brGehYNicXYZ8jLwgrYtsbpOu8jhjI16v4ydqBFc9r
	 /XNx36qiebMz7k8kna8xpzFbpMTB8qKda5wujTOFBn8uzdnqfhQHR2U3/L8l4qsNYOa+6
	 rK31C7UDb9/EdVL7NNHmkwetXooFgl0gWDuejVnkmSHPuZgFUvGVZkD1MAWN0+EtCzYhJ
	 pJAdwHDwfGUkf0JLFDSycbeX0BvycdBRELB6STIYtSHWijXxZbu7CyCX/ZupZYKmufSIz
	 X1uA/nwil3T3uaB0kD1dE8C7BpZUPbp/TngvwDmRH6+e0HuxOV5sMqjgA8yUFnSgq6w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797150805;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Rvh831ImJkdXQ+AowGQayFV4kMbsB2xzGRLc7YGWVgM=;
	b=IRHLyU4fZWdIoq9LThyI8q4grX/Ea37kev/xGw4Oi8qyZdpVMsqgicWAWLa9FV/7jWxd
	 jhQ2oY1/ppbbz0nQz2ryhflNS9qrZTS/eeEHPec/i3yiwo0TJCfKEt+ws91uGWk1YfR9G
	 0AT+Hw9Bd/o6kgkVHegI9wlBelf18MSmvYZ7zbDIClUky9CVP+Ph2akr4HErmeAXJ8erU
	 FkM7dD3xsBb5spkgxEyfnsdCnlNyc0SDwxN6DDcl1J93JSxP5QjPeI1pbLWpNvJL4D+ZI
	 fqLMSzvVxBSlIJm7T/0Ff7FQd+NFRXrEgYR+EiMm5/E4oK6KRz9f4OuSR6kG7RgS+sg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h+vSC+qa;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8322C60A262D;
	Sun, 13 Dec 2026 08:33:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h+vSC+qa
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797150805;
	b=CSBA341IXu4S8h7Z+vVPQtQndW0ErzkxXDmkCcGgHFHERx5y23wJDN8q29sD8zwRyEiI
	 YZyAgHPZGIMuIWRtZLDmM9U0Rq5vlJoGxP2xg6GmBytKRoS6G4ugrf09HHPy2ErT6+FJ9
	 Vu8y4RB+dRpONMr40FsMpc+xLVyUsvtjIaXmWqP1vsgB2593x2SUiYHc6utnm0/Ud4AR6
	 vFo4OoEjPO16FMYHeE3pVbkMDAIixmpHjnHotGfKDUo7N2QYBTGDxtFpSa0ZoblImHlXr
	 oYpv67erzbEXwoAWFBzcf3ma3spVIHWKKHqnQ94I5eXr0qRMjOYXHVnI6d/DFVjEBiw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797150805;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Rvh831ImJkdXQ+AowGQayFV4kMbsB2xzGRLc7YGWVgM=;
	b=xTVmuJQoZos6TpSdkFovWDnl2yscMK14HIJq3rBCIkVHBJUklhleKfV4rEq54wqXXOIE
	 BFDjmqXpT6KeZTNXZ+BM/tam9DtkOT4avmLTcJBqAqW91obYtGtyhEdFD1XtRjaoIEDkt
	 xoxF1uue1r/fbkiuhk6AmAEOMX6a/Xn/Aqt/O17gosXZkglcmmxZkIs6Vi24uj4/GJhoJ
	 BDHfJiW5UPwbwJYS638IXOEEeFo1PvaM9QJuQ1xXRY+FyPoFLEqaMoPXiZRVUvqL9loJU
	 ygWJjHIIf5CRk0gIPFld2KDfnL2Jp0eUoEsgsWMATWirit5VOD+/wGmlSb1rX6cUxqA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 887791F01566;
	Sun, 13 Dec 2026 08:33:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797150805;
	bh=Rvh831ImJkdXQ+AowGQayFV4kMbsB2xzGRLc7YGWVgM=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=h+vSC+qa4lmGiVvavWwqUdG1L7y0gr4vncStbXKQ4e2xbAJG41zGQf4OhUoHqItVB
	 Dmg6zhqn+D7dUHroro9BmjLE2AgTYd1u/VEJxA1zozhHOvjCYzGupyrQPQmnA6Seqc
	 ZSdTJMNQqDw5+SenvskBC2XwaVORFUST0lQH/aSrKt98/F1OBy5Vybpu+Y1Ma2/CTu
	 299KXC9jdjEjQUf3+SpfYyCwxl23R8WdldsZNqVEzTDP07JT23lPOxcsXXkTwX000f
	 wziJTkWb1SVBH9AYVwBX5odBNurPrVr4uDoO5gWh4Rk+myouKLYvOdMfUQ6QzvdC9C
	 EeLysNhcbjsiA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 152CB53245;
	Sun, 13 Dec 2026 08:33:24 +0000 (UTC)
From: Venkat Yadlapati via B4 Relay <devnull+venkat.yadlapati.yahoo.com@kernel.org>
Date: Sun, 13 Dec 2026 14:03:24 +0530
Subject: [PATCH] dt-bindings: spi: mediatek,spi-mt65xx: Add MT6983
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
Message-Id: <20261213-aries-spi-v1-1-24fa14a70412@yahoo.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQ5AMBBA0avIrDXRIY24ilioDsYC6SAS6d21L
 F/y8x8Q8kwCTfaAp4uFtzVC5xkMc79OpNhFAxZoNOpS9SlXsrMig6Qr45zFGmK/exr5/l5t91t
 Ou9BwpAGE8ALoJ6dGbQAAAA==
X-Change-ID: 20261213-aries-spi-e62e146ddb28
To: Mark Brown <broonie@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Leilk Liu <leilk.liu@mediatek.com>
Cc: linux-spi@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-mediatek@lists.infradead.org, phone-devel@vger.kernel.org, 
 Venkat Yadlapati <venkat.yadlapati@yahoo.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797150803; l=1018;
 i=venkat.yadlapati@yahoo.com; s=20261023; h=from:subject:message-id;
 bh=s7cWyXdoSDe0L7NC7RPX38GzWjQEXigVe9lIireqquU=;
 b=8pZrgthprz43Ra6L6p/JH/4NiDYgG6jaYtNmx14DnqCrhxuu8wzVKjYDNbgLhjHoW2ZpBin90
 pT1/NVMRKL4C4yFUnHhHReUH6j1/4X00Y5LkgALNovwTnEqs/b45KHI
X-Developer-Key: i=venkat.yadlapati@yahoo.com; a=ed25519;
 pk=e8KStCtEMvUP1Se/riB/KVnDAQFEVR2Dw2PcuA8/eME=
X-Endpoint-Received: by B4 Relay for venkat.yadlapati@yahoo.com/20261023
 with auth_id=1303
X-Original-From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
Reply-To: venkat.yadlapati@yahoo.com
Content-Transfer-Encoding: 7bit

From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>

The MT6983 (Dimensity 9000) SPI controllers are compatible with the
MT6991 ones.

Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
---
 Documentation/devicetree/bindings/spi/mediatek,spi-mt65xx.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/spi/mediatek,spi-mt65xx.yaml b/Documentation/devicetree/bindings/spi/mediatek,spi-mt65xx.yaml
index 34e83374527c..1dd52db7246a 100644
--- a/Documentation/devicetree/bindings/spi/mediatek,spi-mt65xx.yaml
+++ b/Documentation/devicetree/bindings/spi/mediatek,spi-mt65xx.yaml
@@ -41,6 +41,7 @@ properties:
           - const: mediatek,spi-ipm
       - items:
           - enum:
+              - mediatek,mt6983-spi
               - mediatek,mt8189-spi
               - mediatek,mt8196-spi
           - const: mediatek,mt6991-spi

---
base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
change-id: 20261213-aries-spi-e62e146ddb28

Best regards,
--  
Venkat Yadlapati <venkat.yadlapati@yahoo.com>


