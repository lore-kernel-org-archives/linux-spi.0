Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796212479;
	b=bcU/bd7FSR/Zg5w3hGrHnd2gp2FTb9l0vMaiRYC1dn+yzzQfwA/9AU7DJjpS0cb2SeUq
	 3A7D+aj8S6os7f+whjjzueuivfzkor5018iR1i2z95LkLbwDqtpiNtOcmIgO7ljSRfjYr
	 gWyhTiRbD5wgE4aFY7y+zlgHPUYlq7wUXNgJ3/AM7BfYen8nVMsWSEOQ1E4RLnIdokzD6
	 d92sK9YAWKloJUC3PNRZO4yBpdngNmw+XywqpdJOxjTVwo5GLVbc7YsheSuIM8UWWNp1U
	 limfE2tialfpXk2V28SA9Oi0fCrn//YqhSdHua+sBYti2/3/ih8zaYUlTlqj2AdLO7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796212479;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:In-Reply-To:References:User-Agent:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=aJAATmRqAEyZC5JjGORjzIlMfd297oGDtM8IdC5AIHc=;
	b=UJIRdNar/MChOJTvZZrFPBjyEjsoNJpIEAAJs5eVyXSLHrISI6mwbqaDuwpFcLVjUrD4
	 7nfq40wdd6vFGBbdtvZtE1El9/vZSEsfATd+/jmfZC1ZMeGfCODuy9wsqLtrwvtVcYjPi
	 ak9zj7WyRCJv0HtK7iYPV5dsZab5CMW19430elXla2rP1XYjXoMGrxs3+puaGTh6ZZ4bm
	 mgeMarp4ysbi9icOwR+s4EgDrX5kBxWu14YugdXa/AMkAAwUZ06LSY3IGOgSCmfxJREZ/
	 9dOuEnOAZh2coShyghnRuL2jx9daYdOxAQTAtzc/R0Im9wlMEFey0f6J2kAZH648Fig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=1EGg0uI7;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24633606A323;
	Wed,  2 Dec 2026 11:54:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24633606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=1EGg0uI7
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 1C669C2AC48;
	Wed,  2 Dec 2026 11:54:47 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id F10D56075F;
	Wed,  2 Dec 2026 11:54:35 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 6807311EA1797;
	Wed, 02 Dec 2026 12:54:11 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796212469; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=aJAATmRqAEyZC5JjGORjzIlMfd297oGDtM8IdC5AIHc=;
	b=1EGg0uI7bGYnpgYIMFYCN2Ik+wsHkCuMRboGfmAcMtmThBlKPoQhdnzwz4ThZVj7ARZshP
	JcRNkXA29RGBJUvuygLp4TP8AlB0Tc1PMNcEEp/shA/LTrtk0tqmV4+mVtEd6Od7r/zFyY
	lE9N7sfswBqBO0FmHOl3DZv7/y5wMcWyK5mkL8+pNZHYYnnSV9bLxucCxne84ijND20Y2z
	iBTJC0Su4chistChIhxuokJo/JGpR6wTAnfiJeamUWtZAzbQPYshgH02rvQTtleMQh1NWy
	NZgdYCvjVY4CWhWuZnfH4HgySSq4eb92vyy1BY/1uvx06IKFOKLU1yTPeK6J4Q==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Bough Chen <haibo.chen@oss.nxp.com>
Cc: Mark Brown <broonie@kernel.org>,  Liang Yang <liang.yang@amlogic.com>,
  Feng Chen <feng.chen@amlogic.com>,  Xianwei Zhao
 <xianwei.zhao@amlogic.com>,  Han Xu <han.xu@nxp.com>,  Conor Dooley
 <conor.dooley@microchip.com>,  Valentina Fernandez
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
Subject: Re: [PATCH RFC v2 15/35] spi: fsl-qspi: Consume dummy cycles directly
In-Reply-To: <20261130112408.koedt4v4jkh5gyh2@shlinux89> (Bough Chen's message
	of "Mon, 30 Nov 2026 19:24:08 +0800")
References: <20261127-macronix-upstreaming-spi-mem-cycles-v2-0-5c93f5e5d630@bootlin.com>
	<20261127-macronix-upstreaming-spi-mem-cycles-v2-15-5c93f5e5d630@bootlin.com>
	<20261130112408.koedt4v4jkh5gyh2@shlinux89>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Wed, 02 Dec 2026 12:54:10 +0100
Message-ID: <87v75bnbj1.fsf@bootlin.com>
X-Mailing-List: linux-spi@vger.kernel.org
List-Id: <linux-spi.vger.kernel.org>
List-Post: <mailto:linux-spi@vger.kernel.org>
List-Help: <mailto:linux-spi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-spi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-spi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-spi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Last-TLS-Session-Version: TLSv1.3

On 30/11/2026 at 19:24:08 +08, Bough Chen <haibo.chen@oss.nxp.com> wrote:

> On Fri, Nov 27, 2026 at 03:22:37PM +0100, Miquel Raynal wrote:
>> The controller programs the dummy phase in clock cycles, but the driver
>> converts the legacy dummy byte count into cycles. Advertise the
>> dummy_cycles capability and use op->dummy.ncycles directly.
>>=20
>> Signed-off-by: Miquel Raynal <miquel.raynal@bootlin.com>
>
> Test on imx6ull-14x14 evk board with one 4 bit spi-nor with the following=
 params:
> So:=20
> Reviewed-and-Tested-by: Haibo Chen <haibo.chen@nxp.com>

Nice! Thank you very much for testing (and reviewing)!

I'm not sure this double tag exists. I will instead pick-up:
Reviewed-by: Haibo Chen <haibo.chen@nxp.com>
Tested-by: Haibo Chen <haibo.chen@nxp.com>

Thanks,
Miqu=C3=A8l
