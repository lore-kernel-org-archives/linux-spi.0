Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796047156;
	b=DacQeJvbhcPG9wzwBi5d8U9m6JJDiXQ/8kaVGRZKPbfyTO+iJTKbq5X7XwqVhw/DRFcU
	 F7GUe91kRc4i0QlWpzdfy5iyZbMPyoIHDd2I6Zv7pC1FU4z6T4kQwnwnYQBteXIlstiIv
	 Vd82R6Ajnl0Dyg9cLt9h5piU0/WgPIAbHuPVApkIm2ORsmvyBgnh2yjgogmNdwsh7Y0pz
	 KvkTsDJeyKaq6n9o9rMGz0jkpOLEE7SqiSehBkXbrqNTLEPiPF7l2NoMTffRr+Cyza4TJ
	 D7YYBcJdy1aa5KyPtnANtIBMS37iSFx40BRrdq5+Gs0n78bbvRxwRbhw8uG343XHZNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796047156;
	h=Received:DKIM-Signature:Date:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:From:Cc:To:In-Reply-To:References:Message-Id:Subject;
	bh=wVx6GVXsaG+fZjD697++s2DDgAwBGhYXP2SCBNoXniI=;
	b=TpF8EClMghV5iUB3QidDGb9iQerBEtY3IRLeMx0IG3XLvKtp8123HuAQejSQrr/lJeSg
	 gdGTIVjilSrjRpdrMPz0qP1qxFFMQHoB5WHyzBheWAbqSTKUVXY0JkqX8uHNdq9VOaEAu
	 ZxiN8cVhz8zCn7tbvEY8hgeRR6LMdOK50eTP9WjgbVuFRBAHeRXPebzWHM+pISvTvFgLR
	 oIyelKlpBchYv2D18U7L+EnjC6HIZ/mLyFWVIwzMgGBtNCnG+SyNqiVsEbFcaULvvCrLx
	 TeG+vqrY3SN5UOYYfQHbMHVqk8+s8Hv7VYSc/ZPcxPAlaXb1s1H3il3NNnRtnNvN0Ew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dKvCvW8F;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 675F5606A690;
	Mon, 30 Nov 2026 13:59:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dKvCvW8F
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C5D9D1F00A3F;
	Mon, 30 Nov 2026 13:59:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796047156;
	bh=wVx6GVXsaG+fZjD697++s2DDgAwBGhYXP2SCBNoXniI=;
	h=Date:From:Cc:To:In-Reply-To:References:Subject;
	b=dKvCvW8FQd4h1yB1GBSuzyWiTxlY6sfZfV49byoEQB8EBoLvXaaBXDTyhV1vE6Ku0
	 FHt8S2cRbspc8WeQEDKJSfuUZEz67CUveK/cJlzS+txxhcCO+QDKY/AmtEoI9ebgir
	 4ni7FSoH94BTIzgMKg/nmi/Ul+C+Zo0PjMrX/sQUaLuJg4EK53GVQJ3RFkYzYZhHeO
	 dWawOKahLb5f1i1aFpKs51fzEcBvACn+4mvJTwK+LFu/+KOgWrNxFRRs43bduePV6x
	 f8njnirZTbqyPZyw5VBQ/3M9Lyab/Ts7yo0DK8n34B6HvJAK5eUTTAWaEtlmMxCFCl
	 dBwYxzHFokSpA==
Date: Mon, 30 Nov 2026 07:59:14 -0600
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-spi@vger.kernel.org
List-Id: <linux-spi.vger.kernel.org>
List-Post: <mailto:linux-spi@vger.kernel.org>
List-Help: <mailto:linux-spi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-spi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-spi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-spi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: "Rob Herring (Arm)" <robh@kernel.org>
Cc: devicetree@vger.kernel.org, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Siddhant Kumar <Siddhant.Kumar@synopsys.com>, 
 Jose Abreu <Jose.Abreu@synopsys.com>, 
 Nelson Costa <Nelson.Costa@synopsys.com>, Mark Brown <broonie@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, linux-spi@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Philipp Zabel <p.zabel@pengutronix.de>
To: Prakriti Sharma <Prakriti.Sharma@synopsys.com>
In-Reply-To: <ba68924289d632fd49c4e1a42459e3a426edfd2b.1795683279.git.prakriti@synopsys.com>
References: <cover.1795683279.git.prakriti@synopsys.com>
 <ba68924289d632fd49c4e1a42459e3a426edfd2b.1795683279.git.prakriti@synopsys.com>
Message-Id: <179604700387.3823158.13881837132457286271.robh@kernel.org>
Subject: Re: [PATCH v2 1/5] spi: dt-bindings: snps,dwc-ssi-2.02a: Add DWC
 SSI v2.02a controller binding


On Mon, 30 Nov 2026 08:09:35 +0530, Prakriti Sharma wrote:
> From: Siddhant Kumar <sidkumar@synopsys.com>
> 
> Add the Device Tree binding for the Synopsys DesignWare SSI Gen2
> (DWC_ssi v2.02a) SPI controller to enable support for this hardware.
> Describe the MMIO register region, the optional XIP memory-mapped region,
> interrupt topology, and properties for XIP, continuous read, and prefetch
> modes to guide SoC integrators and driver authors in describing hardware
> properly in Device Tree.
> 
> This binding is required to support systems integrating the DWC SSI v2.02a
> controller, which features per-chip-select register banks and advanced SPI
> modes.
> 
> Signed-off-by: Prakriti Sharma <prakriti@synopsys.com>
> Signed-off-by: Siddhant Kumar <sidkumar@synopsys.com>
> ---
>  .../bindings/spi/snps,dwc-ssi-2.02a.yaml      | 191 ++++++++++++++++++
>  MAINTAINERS                                   |   7 +
>  2 files changed, 198 insertions(+)
>  create mode 100644 Documentation/devicetree/bindings/spi/snps,dwc-ssi-2.02a.yaml
> 

My bot found errors running 'make dt_binding_check' on your patch:

yamllint warnings/errors:
./Documentation/devicetree/bindings/spi/snps,dwc-ssi-2.02a.yaml:148:36: [warning] too few spaces after comma (commas)
./Documentation/devicetree/bindings/spi/snps,dwc-ssi-2.02a.yaml:149:34: [warning] too few spaces after comma (commas)

dtschema/dtc warnings/errors:

doc reference errors (make refcheckdocs):

See https://patchwork.kernel.org/project/devicetree/patch/ba68924289d632fd49c4e1a42459e3a426edfd2b.1795683279.git.prakriti@synopsys.com

The base for the series is generally the latest rc1. A different dependency
should be noted in *this* patch.

If you already ran 'make dt_binding_check' and didn't see the above
error(s), then make sure 'yamllint' is installed and dt-schema is up to
date:

pip3 install dtschema --upgrade

Please check and re-submit after running the above command yourself. Note
that DT_SCHEMA_FILES can be set to your schema file to speed up checking
your schema. However, it must be unset to test all examples with your schema.

