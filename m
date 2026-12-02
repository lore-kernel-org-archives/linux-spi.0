Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.4.11.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796234868;
	b=DCJLSQkm0u8AUx3aY8WvJ21BC73KccWO/FXrnONdfc0a1qVE/gKZROR7XIO+sMh0AA8f
	 qZjAIgRsFjW8SBYHT2OWcn+zKu9WIuJ2F6vgtMS9n0bhgqtc1dvv0OHEC+qPJCHA7oo+q
	 oR/qDkWGfsEYQm3lAZJICHolXTP1FtmBgnpgmii0SyadVEwd7dlO6z6shCOayp12MuqzX
	 XchI1nX/OlbV1xZ96SpUhuSGt9Pznz5cw5gbbwMm+B570Pe/v+XVgZK4OcG1sWDb8XRQB
	 CisxfU9ptuc9pyrXcdJFC5rjFHaj2YZ7n9KYjHDPsXkPgraPCy85XemouLpPnjsKkfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796234868;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Y4MWXziibLD2KCRcfoygZj4GmcfLwvowrO2AZI6tYF8=;
	b=gH8Tn4LYuUGAH4APrbhASTeFRfvNjPWrsc4WuIbaKJPrSUdpGY30pEdnOchNAu9Qv05S
	 6RMr2d7Wj0sYsaI7uqAb0tKI2+s+rOudbQRLWwhk5W3JdGutYDyyyYDpINTAA5je6Q21k
	 St91C9j1P40Qmq8RmDNcrtUFBqp+CR2hhRlm0hpTiiQAdUWWsnabe8O/ILmGHj+67JFlS
	 Wbg9jebmiWo0viQVIbb+j0ykU4FaKQkeIwDl8Qast+gsxAULaI4hZ2u8ez2L8jMy2JJ3q
	 GeBx+kmQSRzFe25lCEd8QixjYRQu827ZkkiVamdV5ifsM7WzLi5n9NR6xXMD7KeSEbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=phrozen.org;
	spf=pass smtp.mailfrom=phrozen.org;
	arc=none smtp.remote-ip=46.4.11.11
Received: from nbd.name (nbd.name [46.4.11.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1723606A682;
	Wed,  2 Dec 2026 18:07:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1723606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=phrozen.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=phrozen.org
Received: from [2a04:4540:1404:c8fc:172c:e560:a116:623] (helo=bertha10..)
	by ds12 with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <john@phrozen.org>)
	id 1xYok0-00BMcl-1G;
	Wed, 02 Dec 2026 19:07:40 +0100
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
	zhengping.zhang@airoha.com
Subject: [PATCH 0/2] spi: airoha: add AN7589 support
Date: Wed,  2 Dec 2026 19:07:33 +0100
Message-Id: <20261202180735.3591430-1-john@phrozen.org>
X-Mailer: git-send-email 2.34.1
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

The Airoha AN7589 carries the SPI-NAND controller of the EN7581. The
one difference is the DMA address: the AN7589 takes 36 bits, with the
upper 4 bits in a second register.

Patch 1 adds the compatible, with airoha,en7581-snand as the fallback.
Patch 2 adds match data with the width of the DMA address, sets a 36
bit DMA mask on the AN7589 and writes the upper address bits there.

The series applies to next-20261201 and has no dependencies.

John Crispin (2):
  dt-bindings: spi: airoha: add AN7589
  spi: airoha: add support for AN7589

 .../bindings/spi/airoha,en7581-snand.yaml     |  1 +
 drivers/spi/spi-airoha-snfi.c                 | 51 ++++++++++++++++---
 2 files changed, 44 insertions(+), 8 deletions(-)


base-commit: d138596e9f822033490b2e577ec2ea64f2aa246c
-- 
2.34.1

