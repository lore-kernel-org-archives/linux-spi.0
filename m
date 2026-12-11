Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797011090;
	b=14BjkUwB6SS4a7fONKooj59vCy3Zze0IHehB295swYYlX/WdRsWJrP76gv6vMYj2VlKs
	 4XtcDUe0wemLqfK1QVx9d1LcRVRNZx8fH/bStt12gK/wEO+UcbrPGqKwHKHSQQ34nVm/b
	 Xc2KrluDWAUVlMNOHL9SIVSio+Xs3rIqnHgbOzVIq86HN/uPyle8YKPHAJbvB1Ul5Tg7z
	 SWKPBkcny1FcgPxIm1GOzKgC6BNkbacD033Vz6iUFSUYx4ViNTkND25JmWtnoyKfKonMh
	 WYkaDfrCsooJSiTcPvRdLt+M/Bv/c/LpUs91RPlDs1G8tn2n62RtcuiVT7pAzb6jeqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797011090;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=8M8FGdzgn8jGMQ3quk4qMXsfUoyMTo2prAhre2ZKIhA=;
	b=SUK8hQnG8FsvdgVbjvseBfmriTYtNobyhP9wCs4Og4mg5m2DJwdOxOdD5dMF7IG/NuyW
	 0h2GMMFLO6qCsW05nThbBPJSjZnrKQW8+fN1tOJwNzjssgpbVtK/m2al1HzFeLmccOMHw
	 1mm3alcB+ICigEvvW0GLKsKPntTeqD3wLMNabsC2iDyqHxyqQ8TOiMdZXp5n9vnYUV+8z
	 /681hM22d44LJIePVhzv9/sfa9bxLgvbHKXHUI7TGiMxgMuZnTMWlet7aFteFMCqTqpwD
	 K4XgcruypeiAQDoi+Kd6AA0CB5wLNraNeDcTDTRK7DC73YQujTyjegM95SoxEqpaq8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DjTiai7i;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PkuPV7PH;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76E32606A336
	for <linux-spi@vger.kernel.org>; Fri, 11 Dec 2026 17:44:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76E32606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DjTiai7i;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PkuPV7PH
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBH4XhB2013897
	for <linux-spi@vger.kernel.org>; Fri, 11 Dec 2026 17:44:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	8M8FGdzgn8jGMQ3quk4qMXsfUoyMTo2prAhre2ZKIhA=; b=DjTiai7iUGX4414X
	K4Sp98/Q2OBrgrdNPHjVorrlnnjVs/3aq4gcb3jDdyGPxTlIHhABn/gvJWO9eSu+
	1HEz+SIsYjVCYZF7gSPlROCEgNKso1SfMZNItqKxEQNdpDWvdZOIHJgLPS8ipass
	yxx4URXe/qkGo0ZsZD6qWV4KbCHUcRyFhjau6aphTkWqSQfqC1Hl0yEguJSPFa5G
	8Kq0xD8DCVI9Nv6qWqQARPlgJ6sxUnE9UjG7g2K9Ms6424Qng7H53baqlkzbOmzP
	Ke5QkoUgMVYEK2dcaJ5D1qfhuJtPQl9gNwZPvZNChXZiIHyKuL3OmkK1rvuOQxUS
	UE6TcA==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgn8nr64n-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-spi@vger.kernel.org>; Fri, 11 Dec 2026 17:44:48 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8b60129a46eso1373040b3a.1
        for <linux-spi@vger.kernel.org>; Fri, 11 Dec 2026 09:44:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797011087; x=1797615887; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8M8FGdzgn8jGMQ3quk4qMXsfUoyMTo2prAhre2ZKIhA=;
        b=PkuPV7PHjsCaenhXpr9SKoFZM6pSS7mg2iOgMPdKqunGsO/eLZcc3G3zr+C5pJLx7D
         yeFSvCQfuyVNf43dzyJUUrzX7di1VBMbNxvFL4FuvihOmjNgxC4dmNOziA1MHTUE2Sh/
         q2y4oPbEMz56NMfWJptbKuAbLo82iyOX11CrfH8W2Bfnp1pjo8x5StBB/XO2pp4Ey+f3
         WNphQ9X0gS1w2BfvUN2Q96Kl1ZWsccxFKGxuj+U2SDhkYn5sv4400RKC1y50PUQHBu1i
         qvAlfUwb+d0pxYdjLNh68jl8IEAunHmHrNA8rzwlKv1zy51jYc07a89mGbxKxi9gqTeV
         QBYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797011087; x=1797615887;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8M8FGdzgn8jGMQ3quk4qMXsfUoyMTo2prAhre2ZKIhA=;
        b=A/ya0okkfsBb9CfdmRPP5PR+Qs7B4b3FuVJ8W1soNFfyiItpfJhJ5qa0fkFM+prAlr
         CTnxtNsZTZLm8f4PdUIDNeX48YNR6VVUCyFjgiV17/HeEGRjwSeuvuZPccjyWo1VKgur
         iWv6z+dsfExWUOF/0jzJECHiAjiYiBGBPOUkTmAjYe5V6yX9Bxg2WLyiby+8jcYQsCBX
         PU+RLY2pdizbguthkdheTJo/P5q54pYAPLowCC1u5+3C84lXlZZJmqkTiHHrhB+aIelg
         zC4R+GI0zuH0j1MEoRH5SuyN7X6sZMDYrFZBuZOr6RXKu0V0Yu/m8MX9t2uU1Wc7oVh2
         S0Yw==
X-Forwarded-Encrypted: i=1; AL+hErGCJH9qI/Z8B938Pa+XtkULSERU3rH5QbjEkmYnVOAYNxBHAfJzY3KWcfQ/nXg9WnpD0zfxf5gZSLk=@vger.kernel.org
X-Gm-Message-State: AB4q+uFSIEh4bR6ZvRBCsdiCiBMzHyQjzJ0KAE+UeUkoz1vN8UbIgp8n
	MTOJBydugmNSTQzkpx5Ym8959smvKM9Yk8WMtTeV2dvW9FBIOakQ2/79rniS2c2yRUZfHu3m1Tr
	buwTl4gdxz0f3KZeU6lBoeDVvbNq9mMb8lJksOnSRk9c6y26t1LSHcZ/lOyEYhqy3RNOUyTY=
X-Gm-Gg: AZFdTZeglBnsxnbta7AWazIdSCr8KFyrL4C/XXB1DKmEntlQaRXgh84gQnDdURvkpaP
	mhk+P+NqAWC4Jbza8RtQItmPFQrDxbs5MH32Ft31x0IHQFeLMUMJA6HQJRgzLXUG4jXTcp+oZ8j
	Y6ZHwknm3XT2oyWn65KI0798+jupCMLM+bNLOU/cP3chV2SljsM37yhBbtGaGfi9UuxnhzTI+Vw
	37zCiSpmMHD50sJdEf5oir3YTqa1djpceqr7izyx0tP+i4pFtBnGUjcapHBlqolLioB/PzJnwmQ
	KJmCwQTSC2n+F8USnqhQi4aVLAZO8hMUXHGDdVq1enwW4N0bT+Rq4AtA/2cKkdtL1kIwbNQrO19
	amW4rwkJxTDW5xAtbh3wUdQokbQDkfRvAy+rXea5TaTE53J6sMFFc1vPQKVb8/4cZnYu+Z0Lh9F
	et7DeIXX4=
X-Received: by 2002:a05:6a00:9094:b0:8e1:bab1:bb7 with SMTP id d2e1a72fcca58-8e7c94302a8mr3174079b3a.46.1797011087309;
        Fri, 11 Dec 2026 09:44:47 -0800 (PST)
X-Received: by 2002:a05:6a00:9094:b0:8e1:bab1:bb7 with SMTP id d2e1a72fcca58-8e7c94302a8mr3174039b3a.46.1797011086682;
        Fri, 11 Dec 2026 09:44:46 -0800 (PST)
Received: from hu-ptalari-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e7f25506c7sm2236549b3a.42.2026.12.11.09.44.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 09:44:46 -0800 (PST)
From: Praveen Talari <praveen.talari@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 23:14:29 +0530
Subject: [PATCH v4 1/8] soc: qcom: geni-se: Populate clk_perf_tbl with SE
 source clock frequencies from perf OPP table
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
Message-Id: <20261211-derive_clk_perf_tbl_from_perf_domain_opp_table-v4-1-7b44d4c13aec@oss.qualcomm.com>
References: <20261211-derive_clk_perf_tbl_from_perf_domain_opp_table-v4-0-7b44d4c13aec@oss.qualcomm.com>
In-Reply-To: <20261211-derive_clk_perf_tbl_from_perf_domain_opp_table-v4-0-7b44d4c13aec@oss.qualcomm.com>
To: konrad.dybcio@oss.qualcomm.com, Sudeep Holla <sudeep.holla@kernel.org>,
        Cristian Marussi <cristian.marussi@arm.com>,
        Ulf Hansson <ulfh@kernel.org>, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Jiri Slaby <jirislaby@kernel.org>, Mark Brown <broonie@kernel.org>,
        Viken Dadhaniya <viken.dadhaniya@oss.qualcomm.com>,
        Andi Shyti <andi.shyti@kernel.org>
Cc: mukesh.savaliya@oss.qualcomm.com, chandana.chiluveru@oss.qualcomm.com,
        arm-scmi@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-serial@vger.kernel.org,
        linux-spi@vger.kernel.org, linux-i2c@vger.kernel.org,
        Praveen Talari <praveen.talari@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797011074; l=3405;
 i=praveen.talari@oss.qualcomm.com; s=20251114; h=from:subject:message-id;
 bh=vuUn4yWEa7e1eRXufXiELEjcwBdJodi5IkVqwMOx9VA=;
 b=kPrFDgEbA0w7ixpLU8pneBbiksgJ9nSDYkTL085XEGyZiVkRQ21pS0+rrfeXCEdwdhFQVmJdO
 bsEbZU7fkPxCnVMH40YcHmtmSmLF/1+DCbaWYjMz1ofR9yKcchRAZfy
X-Developer-Key: i=praveen.talari@oss.qualcomm.com; a=ed25519;
 pk=NGK/88fjyHXgfhIKwag7+uIytOmyOypvZ/hDFaYPEss=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA3MCBTYWx0ZWRfX9RIVEtpt/93X
 WeTT3QmYdtpZcZikCbmIlHCDs8czsaxdLWh2/CHL9N0YeBZsr0iiqs5GBhZbMr7QBd9CaSMSc/3
 2X6ZaEmGt6QRtgw9h6T6INsaIUbNRQM=
X-Authority-Analysis: v=2.4 cv=L5+I0OT8 c=1 sm=1 tr=0 ts=6b1c3690 cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=CVJBOM8IPza3kUTEG1YA:9 a=QEXdDO2ut3YA:10
 a=2VI0MkxyNR6bbpdq8BZq:22
X-Proofpoint-GUID: djySTJ9NVaXjcDZDxdBjNf3CmLwYzhvI
X-Proofpoint-ORIG-GUID: djySTJ9NVaXjcDZDxdBjNf3CmLwYzhvI
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA3MCBTYWx0ZWRfX8bkogDyD0Yyj
 yFOLZ9c0feA9YZp7hoZPvYExvJ/d/KUovORYmlQjXnnurjHH6UtU+FpydPpVx3R2qNxCw64YgZu
 +HEcVs/4cIh1EX6cCdHhbsfcL+jitXjn1gT7cORPheU1t3OCI43pSKmTGT2MBOk0XiDYwZgXwAM
 PGAb8rp5lCoai7NHhdD0CrQ0yD4CrfqogkG802Ei09MXNg5MSdUmlq/fKGdKKFrc3pgVaCDOxKr
 UX9GLw/55TfIQywDImQP23W7vJmYqudXf1OGC6cmyWoWyBRX9+ISp9MraYmpjlP/4vSOIdSx293
 /1TrwloEid6t8JIIZQbBILftyqK6PNbRqrBzRi5XZ0MJATGOc8Wn2J+atVAB13HHn6zzsd+Vlhw
 b0PInkNdF8Nqzr7b4ZMSsKU4E5f6ZvOiNIbbmefNK/C+JekUAUfIgRCHoJcUFHzJ0NEgN6VUU2C
 /fAhDyc3cYj32R+zLaA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_04,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 clxscore=1015 suspectscore=0 lowpriorityscore=0 adultscore=0
 impostorscore=0 malwarescore=0 phishscore=0 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110070

Currently, on the SA8255P platform, protocol drivers attached via
geni_se_domain_attach() treat each OPP on the perf domain as directly
corresponding to a protocol value such as a baudrate or requested
frequency, and simply request that OPP via
geni_se_set_perf_level()/geni_se_set_perf_opp(). This does not allow
computing a source clock and divider combination for a protocol
requested frequency, unlike the Linux clock managed path which derives
this from se->clk_perf_tbl via geni_se_clk_freq_match(), and then
applies the matched source clock frequency with dev_pm_opp_set_rate().

Change this by treating the OPP table exposed on the perf domain
device as representing the actual SE HW supported source clock
frequencies, the same role clk_perf_tbl plays for the Linux clock
managed path. Populate se->clk_perf_tbl and se->num_clk_levels by
iterating over this OPP table in geni_se_domain_attach(), so that
protocol drivers on the firmware managed (SA8255P) path can also use
geni_se_clk_freq_match() to pick the closest supported source clock
frequency and calculate the required divider, and apply it with
dev_pm_opp_set_rate() the same way as it is done for the Linux clock
managed path, instead of relying on a direct frequency/baudrate-to-
perf-level mapping.

Reviewed-by: Mukesh Kumar Savaliya <mukesh.savaliya@oss.qualcomm.com>
Signed-off-by: Praveen Talari <praveen.talari@oss.qualcomm.com>
---
 drivers/soc/qcom/qcom-geni-se.c | 34 +++++++++++++++++++++++++++++++++-
 1 file changed, 33 insertions(+), 1 deletion(-)

diff --git a/drivers/soc/qcom/qcom-geni-se.c b/drivers/soc/qcom/qcom-geni-se.c
index 6a7bb9807f50..06d4e8e56ecb 100644
--- a/drivers/soc/qcom/qcom-geni-se.c
+++ b/drivers/soc/qcom/qcom-geni-se.c
@@ -1172,7 +1172,8 @@ EXPORT_SYMBOL_GPL(geni_se_set_perf_opp);
  *
  * This function attaches the power domains ("power" and "perf") required
  * in the SCMI auto-VM environment to the GENI Serial Engine device. It
- * initializes se->pd_list with the attached domains.
+ * initializes se->pd_list with the attached domains, and populates
+ * se->clk_perf_tbl from the OPP table of the "perf" domain device.
  *
  * Return: 0 on success, or a negative error code on failure.
  */
@@ -1183,7 +1184,12 @@ int geni_se_domain_attach(struct geni_se *se)
 		.pd_names = (const char*[]) { "power", "perf" },
 		.num_pd_names = 2,
 	};
+	struct device *perf_dev;
+	struct dev_pm_opp *opp;
+	unsigned int level;
+	int num_opps;
 	int ret;
+	int i;
 
 	ret = devm_pm_domain_attach_list(se->dev,
 					 &pd_data, &se->pd_list);
@@ -1192,6 +1198,32 @@ int geni_se_domain_attach(struct geni_se *se)
 	else if (ret < 0)
 		return ret;
 
+	perf_dev = se->pd_list->pd_devs[DOMAIN_IDX_PERF];
+
+	num_opps = dev_pm_opp_get_opp_count(perf_dev);
+	if (num_opps < 0)
+		return num_opps;
+	if (num_opps == 0)
+		return -ENODEV;
+
+	se->clk_perf_tbl = devm_kcalloc(se->dev, num_opps,
+					sizeof(*se->clk_perf_tbl),
+					GFP_KERNEL);
+	if (!se->clk_perf_tbl)
+		return -ENOMEM;
+
+	level = 0;
+	for (i = 0; i < num_opps; i++) {
+		opp = dev_pm_opp_find_level_ceil(perf_dev, &level);
+		if (IS_ERR(opp))
+			return PTR_ERR(opp);
+
+		se->clk_perf_tbl[i] = level;
+		dev_pm_opp_put(opp);
+		level++;
+	}
+	se->num_clk_levels = num_opps;
+
 	return 0;
 }
 EXPORT_SYMBOL_GPL(geni_se_domain_attach);

-- 
2.34.1

