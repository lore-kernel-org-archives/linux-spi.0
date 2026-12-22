Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797928913;
	b=UXgPzqMkoIjehd7gxknh3NWOaZ3Lg69bnMyd3fa8XIHQ//cZbETn1nBSnDh5Nn19hgGn
	 oBksM1wLUcZFzTtlG3Kr2fYRaGwkoMbh6w/4lFKBa2Y4qJGbsnvzTWmPj2L+di4AlhLjj
	 s9YCRngD+qUC1K01HiAH1BKC5/p0Wu1UjGZHKpDlTYnQYuRQdQ/kIZA3VUKE+LdmU+u7U
	 UJuIM9Pj7AZOOe+CO9cbOD+1hq4J1sTrjUjDPigh3tKwmvliYxKi1EDvdpyCPcOnfgp91
	 AeyhAgpPefcmnV0TIFk3o+Hlyas2VwWY1HH4jay5OfoxJA/hEzBgb664guCI3pV4Tgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797928913;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:In-Reply-To:References:User-Agent:Date:Message-ID:
	 MIME-Version:Content-Type:X-Last-TLS-Session-Version;
	bh=wB4YAJ6dYwDG8cZ8YXbsST0bdcEPXU16a0vUj+tMB6c=;
	b=nzaMeOnMlKRnahsL8L9WYVSbpeN21TuSGzZ5wC+0HJN1kMDhJ6aRJBIPLU8JOCR6sk5w
	 Bkn9GyI1Wmz2K3G2332PclwVZJ9qRnFhoWrQ7DTq3u86EqaFLHviaZkvJlbq6etnXX3k1
	 z1+GHeYlrXAogZRT4WN0ARqj+fYD6okHD9Uv1ax0T5J3l4oqTX8dKgp0gxnEMCq3OCdVc
	 WnxILkSp+0+HoZ351vut5EJtUUoAQpWXZxD+G1jfv/nrE6PF36LD2XvnIUEc+L9ScrS/3
	 t6pw+GB2v+lXbe8rEmzCgn6cHcz8+QJMzlZqW3tSHHLp9J16ZIx34f2ntSDQqf2AdYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=OqWvG+1B;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00A3D606A31A
	for <linux-spi@vger.kernel.org>; Tue, 22 Dec 2026 08:41:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00A3D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=OqWvG+1B
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id E14BA1A1BA5;
	Tue, 22 Dec 2026 08:41:44 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id A5C5F602E5;
	Tue, 22 Dec 2026 08:41:44 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 9D3BD103C1A6A;
	Tue, 22 Dec 2026 09:41:23 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797928901; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=wB4YAJ6dYwDG8cZ8YXbsST0bdcEPXU16a0vUj+tMB6c=;
	b=OqWvG+1B3IrehoVjj4vXhpz0VFImxyRyiStyGyhxsLOE/iUPe5Mo/zTe/JUfyB9R15Od4C
	sfaN9JFkQBsVBb8IO/egNf5/GKBeLvQtDUej73jotZFn8bSE4TpTUCLYp4m3dwouAtvzuB
	JvONYh6o1AqcRLmvyYnJgmjty0FIKhD/bbC9/GBVv2ZGdBvfkrDPYpH/f2/bj5XffSi1+0
	BNm6Yp9Jb0mt0akI5iSEiBUDLuUuDd8n7gQbgIxVT7wouKbhRzVJ2ARyUk8Ph65lYyk5dU
	iIyCI/HwNLrwy6CSrM3qlW/nlcl9sKn2ZguNWm0Ri2nuojWv9YLyoc3uwk0yBQ==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Mark Brown <broonie@kernel.org>
Cc: Liang Yang <liang.yang@amlogic.com>,  Feng Chen <feng.chen@amlogic.com>,
  Xianwei Zhao <xianwei.zhao@amlogic.com>,  Han Xu <han.xu@nxp.com>,  Conor
 Dooley <conor.dooley@microchip.com>,  Valentina Fernandez
 <valentina.fernandezalanis@microchip.com>,  Daire McNamara
 <daire.mcnamara@microchip.com>,  Haibo Chen <haibo.chen@nxp.com>,  Jyan
 Chou <jyanchou@realtek.com>,  Yu-Chun Lin <eleanor.lin@realtek.com>,
  Maxime Coquelin <mcoquelin.stm32@gmail.com>,  Alexandre Torgue
 <alexandre.torgue@foss.st.com>,  Pratyush Yadav <pratyush@kernel.org>,
  Michael Walle <mwalle@kernel.org>,  Takahiro Kuwano
 <takahiro.kuwano@infineon.com>,  Richard Weinberger <richard@nod.at>,
  Vignesh Raghavendra <vigneshr@ti.com>,  Tudor Ambarus
 <tudor.ambarus@linaro.org>,  Steven Rostedt <rostedt@goodmis.org>,  Masami
 Hiramatsu <mhiramat@kernel.org>,  Mathieu Desnoyers
 <mathieu.desnoyers@efficios.com>,  Nicolas Ferre
 <nicolas.ferre@microchip.com>,  Alexandre Belloni
 <alexandre.belloni@bootlin.com>,  Claudiu Beznea
 <claudiu.beznea@tuxon.dev>,  Matthias Brugger <matthias.bgg@gmail.com>,
  AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
  Yogesh Gaur <yogeshgaur.83@gmail.com>,  Chris Packham
 <chris.packham@alliedtelesis.co.nz>,  Jonathan =?utf-8?Q?Neusch=C3=A4fer?=
 <j.neuschaefer@gmx.net>,  Michal Simek <michal.simek@amd.com>,  Thomas
 Petazzoni <thomas.petazzoni@bootlin.com>,  Alvin Zhou
 <alvinzhou@mxic.com.tw>,  Cheng Ming Lin <chengminglin@mxic.com.tw>,
  linux-spi@vger.kernel.org,  linux-kernel@vger.kernel.org,
  linux-amlogic@lists.infradead.org,  imx@lists.linux.dev,
  linux-riscv@lists.infradead.org,
  linux-stm32@st-md-mailman.stormreply.com,
  linux-arm-kernel@lists.infradead.org,  linux-mtd@lists.infradead.org,
  linux-trace-kernel@vger.kernel.org,  linux-mediatek@lists.infradead.org,
  openbmc@lists.ozlabs.org
Subject: Re: [PATCH RFC v2 00/35] spi: spi-mem: Express the dummy phase
 using cycles when relevant
In-Reply-To: <7d87de3c-c3b6-4b31-8d58-d978104fd0d7@sirena.org.uk> (Mark
	Brown's message of "Mon, 21 Dec 2026 16:47:01 +0000")
References: <20261127-macronix-upstreaming-spi-mem-cycles-v2-0-5c93f5e5d630@bootlin.com>
	<d95e931f-0521-42db-85ac-a4d1fc4018fd@sirena.org.uk>
	<878q1nddxf.fsf@bootlin.com>
	<2a1bbc4a-63f9-40cd-89dc-91ea4f07b25e@sirena.org.uk>
	<878q1iaakj.fsf@bootlin.com>
	<7d87de3c-c3b6-4b31-8d58-d978104fd0d7@sirena.org.uk>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Tue, 22 Dec 2026 09:41:22 +0100
Message-ID: <87wlp1907h.fsf@bootlin.com>
X-Mailing-List: linux-spi@vger.kernel.org
List-Id: <linux-spi.vger.kernel.org>
List-Post: <mailto:linux-spi@vger.kernel.org>
List-Help: <mailto:linux-spi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-spi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-spi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-spi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain
X-Last-TLS-Session-Version: TLSv1.3


>> So I guess I'll anyway try sending this massive 70-patch conversion
>> series (still working on it), you'll tell me if you want it to be
>> handled differently.
>
> Sure, that sounds good - base it off -rc1 when that is released or
> something.

Yes
