Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796677409;
	b=k51oEo12y5j7PzvaR3BBevh33uCr+w8LwOGm0pJi3kW74TR2QMF+3Jgg5QjUNnCHINVz
	 D7pPWBPf0LtQ3Kj67Al31hjvJxJxE/A+Sbk2KIBNuu/I7iVpEW5OfqwY42nynGkcfWICh
	 Jh2OTQpW0uuSAcHQCYrrjbRkq0i843iWMVGz/6NtfYBXXF6/AsfGAzl/OaS9iWTMB83OW
	 GoG7vGH7wL+3PM0cVyXkDbusBJJ9zd5cyb2hPBgk0zvrUFwhWyr+5k0Vq+3Z0m7zsT/9z
	 rmOtAcvP6POy4N8B2aIdCDZTPborwrPOw2qrSBXkNPYVB1Z5WKdTJv+V98/ty9tQrcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796677409;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=ByWa6BjHhfezKUhxyzETfCA9M6d8iGq8XwT4MGizmjo=;
	b=eposw5qS6t0xWlBsf6ZR06Wn1og7pwPbEFZcBoAAC8I2+Y8ZijfDayHW3HVfOjuk3kHB
	 3emBH0cIMXedFyN4z8CNFIhznILQmfE2whVF4bQGh8yy1gvHrGqFSG1DwtJ+pqlJPHpRG
	 gKaU707x2nEWYU1vCVs+O3d3qO1et/XgAwAoav/vJd+Tee25kHWD7dUFFP6xJDdq8zdJG
	 WC3momULUfFAGdyT1iaftXqH8B/kZ1uK6k33M0GWYyRzsN5anYeMrx39DozdzImkNYdhP
	 gVxXKBFi8KGJqoDutf4o5AOHcokUObb4IRb9csQNDAYG/5Q0GEJUyweAHeP25hxpypQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZOrOgm6z;
	arc=none smtp.remote-ip=198.175.65.9
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00FF3606A335;
	Mon,  7 Dec 2026 21:03:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00FF3606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZOrOgm6z
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796677407; x=1828213407;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=ByWa6BjHhfezKUhxyzETfCA9M6d8iGq8XwT4MGizmjo=;
  b=ZOrOgm6zJHxb8GgjMRGzB0aHyB+C0FK1CRhnOX76U4o06vR8LIRU3gB9
   aW9+HcUupOddPxuYg7/f3s6NvEgcOvVwmq9Bt8CRRYrPU6ZQW9dDEfwBl
   QqBfyPRM3F1Vo77bVOGI+4IYEGXD2mfBW8IMp7V4HSfzEmaLYNfliA8JN
   tF829CPM+hvurs7PqvuRpGrOhVoBobZEkd7CnRH7Si9nvJ83I6+xV9Xjk
   l1Kwp8HCYb8NutGoB3pXfGjb3zs9usFpKFYZ4ACA5BuypajEguRq/T0qX
   jhPN1gbehTl9/W3CqV5PlUM7j5AN39ht/sgvHzPX1NqAtDX4d4KWWyybD
   g==;
X-CSE-ConnectionGUID: 6729X2zpRr+CKLT6TNabbw==
X-CSE-MsgGUID: yZ5KSia9RIeFxRFGVo/SUQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5521149"
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="5521149"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 13:03:26 -0800
X-CSE-ConnectionGUID: hvyCd9JkRvKTdSfrxhndzA==
X-CSE-MsgGUID: nJ/oWDraReyB/mYzkMHCvQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="16447060"
Received: from lkp-server01.sh.intel.com (HELO 0caa9d2d175c) ([10.239.97.150])
  by fmviesa012.fm.intel.com with ESMTP; 07 Dec 2026 13:03:23 -0800
Received: from kbuild by 0caa9d2d175c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xafrk-00000001qYP-0tVi;
	Mon, 07 Dec 2026 21:03:20 +0000
Date: Tue, 8 Dec 2026 05:02:40 +0800
From: kernel test robot <lkp@intel.com>
To: Prakriti Sharma <Prakriti.Sharma@synopsys.com>,
	Mark Brown <broonie@kernel.org>
Cc: oe-kbuild-all@lists.linux.dev, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>, linux-spi@vger.kernel.org,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
	Siddhant Kumar <Siddhant.Kumar@synopsys.com>,
	Nelson.Costa@synopsys.com, Jose.Abreu@synopsys.com,
	Prakriti Sharma <Prakriti.Sharma@synopsys.com>
Subject: Re: [PATCH v3 2/5] spi: dw-g2: Add support for Synopsys DWC SSI
 v2.02a controller
Message-ID: <20261208045849.5RsQL3fE-lkp@intel.com>
References: <20261207085728.190151-3-prakriti@synopsys.com>
X-Mailing-List: linux-spi@vger.kernel.org
List-Id: <linux-spi.vger.kernel.org>
List-Post: <mailto:linux-spi@vger.kernel.org>
List-Help: <mailto:linux-spi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-spi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-spi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-spi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261207085728.190151-3-prakriti@synopsys.com>

Hi Prakriti,

kernel test robot noticed the following build errors:

[auto build test ERROR on 6ac2371c7e3134613584b34e439fd3e8f6185a6f]

url:    https://github.com/intel-lab-lkp/linux/commits/Prakriti-Sharma/spi-dt-bindings-snps-dwc-ssi-2-02a-Add-DWC-SSI-v2-02a-controller/20261207-142724
base:   6ac2371c7e3134613584b34e439fd3e8f6185a6f
patch link:    https://lore.kernel.org/r/20261207085728.190151-3-prakriti%40synopsys.com
patch subject: [PATCH v3 2/5] spi: dw-g2: Add support for Synopsys DWC SSI v2.02a controller
config: m68k-allmodconfig (https://download.01.org/0day-ci/archive/20261208/20261208045849.5RsQL3fE-lkp@intel.com/config)
compiler: m68k-linux-gcc (GCC) 16.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261208/20261208045849.5RsQL3fE-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261208045849.5RsQL3fE-lkp@intel.com/

All errors (new ones prefixed by >>):

   drivers/spi/spi-dw-g2-mmio.c: In function 'dw_spi_g2_mmio_probe':
>> drivers/spi/spi-dw-g2-mmio.c:120:31: error: implicit declaration of function 'devm_request_irq'; did you mean 'devm_request_region'? [-Wimplicit-function-declaration]
     120 |                         ret = devm_request_irq(dev, irq, dw_spi_g2_irq, 0,
         |                               ^~~~~~~~~~~~~~~~
         |                               devm_request_region


vim +120 drivers/spi/spi-dw-g2-mmio.c

    18	
    19	static int dw_spi_g2_mmio_probe(struct platform_device *pdev)
    20	{
    21		struct device *dev = &pdev->dev;
    22		struct dw_spi_g2_mmio *dwsmmio;
    23		struct dw_spi_g2 *dws;
    24		struct resource *mem;
    25		struct spi_controller *ctlr;
    26		u32 num_cs = DW_SPI_G2_MAX_CS;
    27		int irq, i;
    28		int ret;
    29	
    30		ctlr = devm_spi_alloc_host(dev, sizeof(*dwsmmio));
    31		if (!ctlr)
    32			return -ENOMEM;
    33	
    34		platform_set_drvdata(pdev, ctlr);
    35	
    36		dwsmmio = spi_controller_get_devdata(ctlr);
    37		dws = &dwsmmio->dws;
    38	
    39		dws->dev = dev;
    40		dws->ctlr = ctlr;
    41	
    42		/* MMIO */
    43		mem = platform_get_resource(pdev, IORESOURCE_MEM, 0);
    44		dws->regs = devm_ioremap_resource(dev, mem);
    45		if (IS_ERR(dws->regs))
    46			return PTR_ERR(dws->regs);
    47	
    48		/* clocks */
    49		dwsmmio->clk = devm_clk_get_enabled(dev, NULL);
    50		if (IS_ERR(dwsmmio->clk))
    51			return PTR_ERR(dwsmmio->clk);
    52	
    53		dwsmmio->pclk = devm_clk_get_optional_enabled(dev, "pclk");
    54		if (IS_ERR(dwsmmio->pclk))
    55			return PTR_ERR(dwsmmio->pclk);
    56	
    57		dws->clk_rate = clk_get_rate(dwsmmio->clk);
    58		dev_dbg(dev, "SSI clock rate = %u Hz\n", dws->clk_rate);
    59	
    60		/* Reset control (shared: multiple IPs may use same reset line) */
    61		dwsmmio->rstc = devm_reset_control_get_optional_shared_deasserted(dev, NULL);
    62		if (IS_ERR(dwsmmio->rstc))
    63			return PTR_ERR(dwsmmio->rstc);
    64	
    65		device_property_read_u32(dev, "num-cs", &num_cs);
    66		if (num_cs < 1 || num_cs > DW_SPI_G2_MAX_CS)
    67			return dev_err_probe(dev, -EINVAL, "invalid num-cs %u (1..%u)\n",
    68					     num_cs, DW_SPI_G2_MAX_CS);
    69		ctlr->num_chipselect = num_cs;
    70	
    71		dw_spi_g2_writel(dws->regs, DW_SPI_G2_SER, 0);
    72		dw_spi_g2_writel(dws->regs, DW_SPI_G2_DEDICATED_CS_EN,
    73				 GENMASK(ctlr->num_chipselect - 1, 0));
    74		dw_spi_g2_enable(dws, false);
    75		dw_spi_g2_writel(dws->regs, DW_SPI_G2_IMR, 0);
    76		/* Clear all interrupts by writing 1s to defined ICR bits */
    77		dw_spi_g2_writel(dws->regs, DW_SPI_G2_ICR, DW_SPI_G2_ICR_ALL);
    78	
    79		/*
    80		 * Latch the static controller identity once. VERSION_ID and
    81		 * HW_CAPABILITIES are read-only and never change at runtime.
    82		 */
    83		dws->version_id = dw_spi_g2_readl(dws->regs, DW_SPI_G2_VERSION_ID);
    84		dws->hw_caps = dw_spi_g2_readl(dws->regs, DW_SPI_G2_HW_CAPABILITIES);
    85	
    86		dev_dbg(dws->dev, "VERSION_ID = 0x%08x\n", dws->version_id);
    87		dev_dbg(dws->dev, "HW_CAPS = 0x%08x\n", dws->hw_caps);
    88	
    89		dws->max_freq = clk_get_rate(dwsmmio->clk);
    90	
    91		/* SPI Controller Setup */
    92		ctlr->dev.of_node = pdev->dev.of_node;
    93	
    94		spi_controller_set_devdata(ctlr, dws);
    95	
    96		/* core init */
    97		ret = dw_spi_g2_init(dws);
    98		if (ret)
    99			return ret;
   100	
   101		/*
   102		 * The IP has a combined interrupt output and four per-source
   103		 * outputs (ssi_rxf_intr, ssi_txe_intr, ssi_txaf_intr,
   104		 * spi_wr_status_fail_intr). DT either omits interrupt-names for
   105		 * the combined line, or lists all four names in that fixed order.
   106		 * The handler always decodes ISR centrally.
   107		 */
   108		if (device_property_present(dev, "interrupt-names")) {
   109			static const char * const irq_names[] = {
   110				"rxf", "txe", "txaf", "wsf",
   111			};
   112	
   113			for (i = 0; i < ARRAY_SIZE(irq_names); i++) {
   114				irq = platform_get_irq_byname(pdev, irq_names[i]);
   115				if (irq < 0)
   116					return dev_err_probe(dev, irq,
   117							     "failed to get IRQ %s\n",
   118							     irq_names[i]);
   119	
 > 120				ret = devm_request_irq(dev, irq, dw_spi_g2_irq, 0,
   121						       dev_name(dev), dws);
   122				if (ret)
   123					return dev_err_probe(dev, ret,
   124							     "failed to request IRQ %s\n",
   125							     irq_names[i]);
   126			}
   127		} else {
   128			irq = platform_get_irq(pdev, 0);
   129			if (irq < 0)
   130				return dev_err_probe(dev, irq,
   131						     "no interrupt specified\n");
   132	
   133			ret = devm_request_irq(dev, irq, dw_spi_g2_irq, 0,
   134					       dev_name(dev), dws);
   135			if (ret)
   136				return dev_err_probe(dev, ret,
   137						     "failed to request IRQ 0\n");
   138		}
   139	
   140		return devm_spi_register_controller(dev, ctlr);
   141	}
   142	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
