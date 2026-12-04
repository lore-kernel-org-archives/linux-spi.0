Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.4.11.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796410718;
	b=GsDXMfXNOgO6kYVIIOMFc0e/A4m4FMQAC0hXwcuWVipgyFxXfLjS3soSRYuWk2F2hYsZ
	 0XxZuENb3r31bhEHS01izuy49RQOkrmr5OsaJduIlUumtUA9CCl60YQHBoARPQwNq4k20
	 sUupZHhoZXRqXB8EGI/5CNMwG07r8Zzl4p4LR1i+h29rWzrFR4ut7+OqQzCh4ZlZvl8af
	 78bqQH/XdYmV3moltLE5iT95XDJPpyBr4BLpszQTZlz2bXOxjCWB33stAqK3lgkIGDpe8
	 hQZOvNcP3PHFHc5oLPhYUcT2HZW4zemckjYexaWainRLtI4A34DiNGbqPem4NdPtKfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796410718;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=gwQbbLlNVxFvbL8qvRD7ShzJHqbNSI/YWHaXz+tcSY4=;
	b=T8V2VwOZJMyOBxIGWbDnPQans8qB7Z5OlSe4xIx6F4lxUJa74NmaalO64RqveonDwfH1
	 Opo6+CdS7FF+qBs6SZJlTQKH10gcwFqFWFp44Bv+OVeW1gVBvbGKg1DyXpLA9Q/ekevVb
	 4AlERQVI0ahZy4Oerb6oxeawCaVXTivV4TDQ10UEdWCvE9hhAF5ILEYqYH3VyNi6/1JmZ
	 Zg3Hbk1flBJLa5uS+wRu23t+OOpRB+ZTqM/2H2Mu1rsDwOZJfE3JgDe6BFnnpf2KLV69z
	 8ZNZGP6gcFCGpX0giFz8C7Gr1lYbAtk+PbUFbpQ/gK4aLzKvwANhaQvoGsxbfboTsrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=phrozen.org;
	spf=pass smtp.mailfrom=phrozen.org;
	arc=none smtp.remote-ip=46.4.11.11
Received: from nbd.name (nbd.name [46.4.11.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DAFD606A322;
	Fri,  4 Dec 2026 18:58:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8DAFD606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=phrozen.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=phrozen.org
Received: from [2a04:4540:1400:b6fc:7b90:6b35:724f:c910] (helo=bertha10..)
	by ds12 with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <john@phrozen.org>)
	id 1xZYUI-00Cits-0h;
	Fri, 04 Dec 2026 19:58:30 +0100
From: John Crispin <john@phrozen.org>
To: Lorenzo Bianconi <lorenzo@kernel.org>,
	Ray Liu <ray.liu@airoha.com>,
	Mark Brown <broonie@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Christian Marangi <ansuelsmth@gmail.com>,
	devicetree@vger.kernel.org,
	lei.dong@airoha.com,
	Linqi.zhang@airoha.com,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-spi@vger.kernel.org,
	Rajeev.kumar@airoha.com,
	upstream@airoha.com,
	Weifeng.xu@airoha.com,
	zhengping.zhang@airoha.com,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: [PATCH v2 1/2] spi: dt-bindings: airoha: add AN7589
Date: Fri,  4 Dec 2026 19:58:22 +0100
Message-Id: <20261204185823.3797250-2-john@phrozen.org>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261204185823.3797250-1-john@phrozen.org>
References: <20261204185823.3797250-1-john@phrozen.org>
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

The AN7589 SPI-NAND controller is the EN7581 one with DMA addresses
wider than 32 bits. Document its compatible as a fallback pair, like
the EN7523 one.

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: John Crispin <john@phrozen.org>
---
Changes in v2:
- Use the subject prefix of the subsystem (Mark).
- Add the Acked-by of Krzysztof.

 Documentation/devicetree/bindings/spi/airoha,en7581-snand.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/spi/airoha,en7581-snand.yaml b/Documentation/devicetree/bindings/spi/airoha,en7581-snand.yaml
index 855aa08995b9..e8f73115e7a4 100644
--- a/Documentation/devicetree/bindings/spi/airoha,en7581-snand.yaml
+++ b/Documentation/devicetree/bindings/spi/airoha,en7581-snand.yaml
@@ -18,6 +18,7 @@ properties:
       - const: airoha,en7581-snand
       - items:
           - enum:
+              - airoha,an7589-snand
               - airoha,en7523-snand
           - const: airoha,en7581-snand
 
-- 
2.34.1

