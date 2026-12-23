Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798054227;
	b=n+x8I5SiAg511gqxPg167FG0hFR0qWFlJusR0OhVLUzdTyCZJG2Y2alaR4aOKB78PLxi
	 I1w1unAPaNMhvYVKRsViI6K2+OTFrtYpZ/VAKc5/WkDx6uno0DEtaKpiqWjrJt+pXZlJU
	 +stqy/X7pOkKeALot2lawV+qRAsOZ4ECDZNQMwWTSaw+1Phh5axJc2/5FsMoBTg2evBwV
	 tspZj++4KZ4t7Iz/bwWkKLNrYRMQtOqv4ss0UhCKmY2raRCokT86gSa2XPuJDLgvu6R0c
	 3o09k+UVCf+PW9arJf4oEP95oiGwySfmVbrKtHTN9M2WQVCNFaI4ZyijlGrccQCE6JQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798054227;
	h=Received:DKIM-Signature:Received:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=ZkThdvU5U3T53I8iXYZ6A2MgqnzHOqPg5SBRr2B7jtY=;
	b=pBmnK0fg5MjwFN90v/N2nu/xDzxqlZiRqeUDdNyFByQlYTDWM46gxYhB+jmlTVrX9mIp
	 HYmmQSWn1IqS3j58NMUbldw2a/NR+2vAc5vrgZHg2VdrLaTAnH6APh2lIsu5kiEdTjlBs
	 jdis9HuYApoWjTMcdWmkNKNbqj2KWyCo3zVuaGEmoYM3bxc78YJgFZSIyAq5qwDmmsYV6
	 13QOu8alhTHfmFO8RwKjHpms9FOrjiQlK7KfHcbMgE9XdiXDe0H494StY2j39M4O2E0QO
	 4gh0bejnWU5DxHll+p+ByjNfKz8FgfB+ykqNlreuXcaaEc95j8JDcJyE1lB7tDy36zA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gqddLIei;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA665606A31A;
	Wed, 23 Dec 2026 19:30:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gqddLIei
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9028C1F000D9;
	Wed, 23 Dec 2026 19:30:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798054226;
	bh=ZkThdvU5U3T53I8iXYZ6A2MgqnzHOqPg5SBRr2B7jtY=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=gqddLIeirv/nXZWxbp6ilZ4OIeTEO3aiH5Z2QiFlr8/mLVyy4rS7bVU6UrtJZAAM6
	 bwd88BV0L408uJwdhEd1bJrTbRmVHtj5uorShewZEbTd0tfsJ0ZYjdvAQpc3Bi17lP
	 73e1JZLLq1IniDRFzSVDySKYsD7HqGEjdeVZJHIsLeZVq0RYi0b1sPQrUDef/Ioq+d
	 GfSBefdV85TTHjS5wYuem0tu8ibMD/BUxvsnKMCYh5n28sArlc6/Y/yja8TOVNQUJz
	 XAoxb6ikS3h38j5XaCA+bVuj4iV4izGw/tKyfSm6DaghhUJD+kvHhW+JIhmYW8g59u
	 q4nKun6FSRLSA==
Received: from traversing.sirena.org.uk (localhost [IPv6:::1])
	by traversing.sirena.org.uk (Postfix) with ESMTP id 8B1943B67E2A;
	Wed, 23 Dec 2026 19:30:24 +0000 (GMT)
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
Subject: Re: [PATCH 2/5] spi: atcspi200: add missing REGMAP_MMIO dependency
From: Mark Brown <broonie@kernel.org>
To: =?utf-8?q?Beno=C3=AEt_Monin?= <benoit.monin@bootlin.com>
Cc: Jun Chang <jun.chang@metanoia-comm.com>, CL Wang <cl634@andestech.com>, 
 Mark Brown <broonie@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 =?utf-8?q?Randolph_Sheng-Kai_Lin=28=E6=9E=97=E8=81=96=E5=87=B1=29?= <randolph@andestech.com>, 
 linux-spi@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261216-mt2824-spi-v1-2-f588a5bd1082@bootlin.com>
References: <20261216-mt2824-spi-v1-0-f588a5bd1082@bootlin.com>
 <20261216-mt2824-spi-v1-2-f588a5bd1082@bootlin.com>
Date: Wed, 23 Dec 2026 19:30:23 +0000
Message-Id: <179805422369.962067.15211260163210693192.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=788; i=broonie@kernel.org;
 h=from:subject:message-id; bh=SqLNcfgDM4wYsZFkbl80YI/xc4lE+8q3/UVMCFoiiq8=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLJ1FANSjryZUn3rmENwQcnklr03+RIe+9+5s8HufMbu+
 PlH/GZ0dJSyMIhxMciKKbLEZXG/rC95vYbv4MI2mDmsTCBDGLg4BWAilpcY/gr5rf+dn6pU+F9k
 kWSj0LzZ3z6tr3s/cRPjiiS972H/5wcz/FM92lHksP5raJlNzt1pFgKul4W+rzhtdnFb6GmZtVs
 88lkA
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

> For PIO transfers, the driver busy-polls the FIFO empty/full flags and
> the SPI active bit for completion. When the controller's interrupt is
> available, use it instead of polling to keep the FIFO serviced and to
> detect the end of transfer.
> 
> Interrupts are optional. Controllers without an interrupt keep using the
> polling path, as do command-only transfers; the driver also falls back to
> polling when the interrupt cannot be requested.

Would it make sense to have a copybreak so we use PIO for very short
transfers (eg, a few bytes for register read/write)?  It's fairly common
for the overhead of interrupt handling to substantially worsen
performance on very small transfers which can really hurt some
applications.

-- 
Mark Brown <broonie@kernel.org>
