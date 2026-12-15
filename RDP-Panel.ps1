# MyRDP
param([switch]$OsdOnly)
$script:AppVersion = '1.1.101'
$script:AppIconPngBase64 = 'iVBORw0KGgoAAAANSUhEUgAAAEAAAABACAYAAACqaXHeAAABCGlDQ1BJQ0MgUHJvZmlsZQAAeJxjYGA8wQAELAYMDLl5JUVB7k4KEZFRCuwPGBiBEAwSk4sLGHADoKpv1yBqL+viUYcLcKakFicD6Q9ArFIEtBxopAiQLZIOYWuA2EkQtg2IXV5SUAJkB4DYRSFBzkB2CpCtkY7ETkJiJxcUgdT3ANk2uTmlyQh3M/Ck5oUGA2kOIJZhKGYIYnBncAL5H6IkfxEDg8VXBgbmCQixpJkMDNtbGRgkbiHEVBYwMPC3MDBsO48QQ4RJQWJRIliIBYiZ0tIYGD4tZ2DgjWRgEL7AwMAVDQsIHG5TALvNnSEfCNMZchhSgSKeDHkMyQx6QJYRgwGDIYMZAKbWPz9HbOBQAAAfVklEQVR42o2bebC1WVXef2vt/Z5z52/ska8b6EZbhcaggIzdNqZA0xiHalCsUFqFFbHEBEMwiSny2alEk6CFMVVOSMooCRaNJRVMtFECDcXUQTQ2Yzfd0vM33/kM77v3Wvlj7XPv10aJt+qtc++595x71l7T8zxrvcLX+HIQPnw6yW13FgD/xCeWufHsLdZfeiXev9DK7Ebq/AT9ZCQUcAcD6gC1xOUGZmAV7+dgBWqNNzeD6uCAO24gpngtCIJXARNAwRIMBUFxz0gFyL2n8UUZbzzoOd3L6soH8zevfVSuf8sUwE+fztx5Z5X4D3/tl/yNxvtpFbnTAPY/9Runxs/Ib6Duvy4Nmzch2zDdgfkE+jlWDXGHaofGDxUvA1J6fOjjww899ANeCtL3UAyvtX0MQSq4KeKE4SZQHEhABzXhfcLnipcMNZN0jIxXYGkdRsvU5eUvp6PH3jNZX3/X6uvvfKwdhMqdYcvf6gDc35tEXlv9VvLw7l99a5LpW3W0dYytx7DtHXcbDKsiFcFNDoy3uLwYlAFKHIj0A14q1IKUIQ5n6GGoEQWLA/CEIxEJDqQEpthUsV2FScZLAsvgGXHFTZ0qLoaLq+blZeHIUWx9fdOvOv729KZXv13ktuLvfU2S195V/78H8OEPn8633XZnmX36574+X7P0W2l178Wc+Qo23SkYirmKFbAaoVzt0Phq4OC1IqW2xwKl4qUcREY8V/BqTzkAlxSp0SU8d9gu+LkKe4KXjErGZQQo4i0tPCGkiBJJeBWjumXNmStPUk8e/WQ6dcWPyA/feb+fPp3lzkjnv/YAFsZPPvuLt46uLO9L/thJO//4QJUsXoQyHObwgfEFX+SyOWIcHIbXCsPC8xWvBYYWGdaMd48PLgoCsjrGhkR5dEA3DZGEkxALzzsdahqHYBLPaUbIQMZNQBRITl9LWlvruPrkheH4yh2jt7zjnr96CAcH4O99b5LXvrb2n//ll+uR2d1p9uVl29ks4mRKD7WHsjDeDzwqZmB+cABeK1IdNz84CCklDqQM7SAcMQcqiOCAjBK+vIydr/DoHIpCCqOoClXDSNfwumfEE3jGRBE6IOEmiGi8DsWrl5S7bNecmOpVx14l/+TtH/PXvCbJXZEOcnnBm9736zd265fuTeXB47Z9sYpLokzxMkApSC3NUMNrGEOteOWyImh4qYi3Q6gWB1JqvN48nB4lHxdBljp8NMIenKIXBsgd7gqmiGe8Ku6KeBeh7wmRDB5G4xlDEYmUQNLBAeCCV68p5WTXXXVJn37shfJj//bBRWFUdxfu+oL4Zz7T5fH596T8+HG2LxVxSQxzfOiRoUeGAYYCZQ6lR2rktZfIaR8GGAZ8mMPQ40NB+gH6oYV9wYca0WIWxY4w3kj4F3bRC3NklBEEDMQFrCJeUfPDtmmOuwP2VxqcgAqIRBMnGqBoSrVY0XPbx+tXt97jn/n1ji98QRxE+cjPJnntXXVYufst+ejeC+q5M8Wd7P0MH2YRvq2leW3VvBR8iLDW6lBarvcF5qU9DvhQkWJQDCnRKmWRGuYwSvgM+OIusl+i+B1ESyuq1SNTzBG3iBwie9zBA0Qgssh9bYcR3m8RgIvmYWu/pJ3+BcMHPv8WueuuyunTSdwRvvreq2r5sy+n/pE1m0xFykwoA97P4wDM8DJHjBbWLc+LIRaPkesVr81g98Pa0IAOC8fg0CV8cPzhKVojGjBBiNB3E3BFPWHWWqTmhg8U6BDpcE+gI0Q7XHJLidTAk+IGVMFR3NwT4jztxJ4+a+Mm3vQLZ7MIPn/gwTeOVqcbdmmvUEsOMBOAxmu0MTGB2W4AoOrN0IoXwtCh4oO13m/Ry5sHD6JUFEQQAZtV/NECBapENEc1TojJQTErKGIK0sV7akZWj+FdF5GEhoM8CiqacPM4aw+HRWeqgEgxr6NJ3SgPb7+xg5+VRx55ZPmavV+6L/sTN9j2rlN6jYJXI5/7IUJx/yK+diM87Ttg+Vp88aGtwd+IR6R6wFoWRkWfd/fWciTCdq/A4AcYIPJZWpVv3y/y2ol6MVR45H7kUx9EhwLLG1HsNCJBNIOMIipIuGk7gBYJLjhio9RJvXL1oXTjkZvzdbMPvNzZu9G2tlxq1ejbFYY+itdQYO8S/sw7kBf/a2S0/jUxtX8NzO1f4/nLH7/W+7gZ9Yufpfz7N5M3z8PqkVYbUouEIZyBo54xp7XniDwH7edz7yajG8uj2y/PfX/2u0a6hw9zo3iiDNGvhwh99jbxtZuRW34RFaWe+yQ8+j6k7OLSRagOQ3iOLhw+VFwSUiXal6VGkjx+JoWpxSPvTeODFsGL4701cqTg4b06FOTY1XSvuJ38jd9C/xP/hv5tP8qo6yGPcQmC5Sa4FUQc8+AW7h7v04piLWajaUm27N+VdX7xhdRt6Iu4VejnyBCEhcFhexd/3g+iotiZe/CPvoo0zDEFmYEMzTM9SL9wXYfuD+0wgAJeg+BIuQzVDcAgAXKqwAB1t2KD4KbUqpjFVapQ92ekj32Moz/3H8nPeQHTG56LfvmzpGMnAEOkC06BBDFddBvJERRYdBRHmA0w5Bcqsws3sLsDfS/0c6Sv0b6GCrMe23d87XrAsa/8Jrozpz7jDuQHzuFPeyVuHf7998ArfxOfZuq3/CT2o5/BTj4H92W8O453J5DxSRidRMbHoTsB6Rjko+06At1RTI9QR8eoK8cZlo4yLB2lrBylrByjrhzFTlzD9N5PMPuLP0NXVhiOX8l81mPFouBaDdqN434Itd0KeMHMo2wJMgwDXv2GzHz7OPt7UFyi3UU/96Eg8wGf1dZWBJnuhscuPYk/8iG4dBaZVPzhj+KXnkBnhpx5EO7/MGzvtOiIU8eleTlHt6gGw4LzK1KNflLD49VCTmhgtdaKmYB04c39fVwkumyt1GoN+1Q8SSt4Dp6i4Hp7Tlq7RWQYKsnkeJa+H9lsFjlsFoBmAXZ6w+d2SBjmFWaOPPBx+NzH0UXEv/9taAHJHfrZP8Q/+T+RlPE0RmrFvPV4S9AbDI4X8JqCQDn0Uyh9NIBajVojZx2orS0GnFAQjV7i4KWBNBWQ3PBGXC7tEDy1OhBo0hp0d2SUGQbo5+DxYmmkhb7CLK6AncDqBn7tSTh6HWhHtRAx8MAFXhwKIXQUR4pjRaDG9xRgalEXKkhpyG1W0O054+JYMSJiBauCmeCW4rDImPSkFH+X1OnGQloG6QzJAy4DUsB9CRhhpWttuDnYNeCyRXRlLzO0L7gvuHxEgfQWqTAPWCoAG0fQ0fWweiqYYWlIr9YGgAJ0xEEEPpBi+ODxuD8EbTdFiiIo1ld8tgVLUVAlR0GUqvggpCphfOvtlIymhJiRk5BHibSWkDWB44IerTgDfnYbO7eEzNeCa3gTxlQPQZcomVLxed8gZAM21WCID26Doy0AZLwCsyV8fx5SV/ED5CeLCKgGVdv3QAn8b5MBmbd2VIKuujv13EVsOsNq1AOvipfIWbeMmQYpWvR21YD5XpnOBiaXJqx1+3RjQzeBk4bcPEZuXkHvm+Of2wfLSNGgzWaYazAGNzK1hmRFw+xmsOjFg8fVchEZ4b0hUmFo9eKAAltQ4wJS9dB4lyik+yW8eGBMpZ67hO1PcYlWF63So+BVDlMPAxIaSDdqTylYrThCcUGrwAz0vMGfb8LTrkRevo6e3cIeXsE8B6T2VrlccDMy1WGwAA4W5IbBkSFIji/UG8CLIvMK0rpEqQfCphTDiwTurgHwxQT6iu8NAfgP5C8oFy9i+xNMUsPsNeCrH0JrIRQhUTl4ned4Hxl6rNaDgC1D0GBbSnS14PtTePY1sLEFMgdZilbeIgkEUSF7MwKpqNNITENkVRoas4iAahEZLDSAEjS11FbYPLxY2geuAjs9UprKC2CFsrWFzyagSmKAuo2lDWr1Jmg0V4s2xaaZnxSlAxvw+fwATLcC31LckVGPX38V7qv45gxnPdJwYbwTNQ9BtVoUvspBBbe60PdbRwmJIvK6b3x/NiDzgs8KzAyfH3YNKRaAanOKTQs+BL7wvmfYvIjN9yBDHg+kjU3Sd7+BdHQZsVmz1i/TNrxJfOFhSRK65HwavMAqZobh+MhJeQ9/1hH41lvhz57ELzheM26gLiGseBNlDLIXa3y8hV2laXptcGGHzEQGh2kfBaxv8lj1QI5GUGN33AzfHWAOroqbIXWg7O9D6dFkpGVHlrfwO34BP3EzcvevghyP/ykBbEQWng1qLOKQNDDKdA9qaUp8xTOk0QS9Yob90BvhgTPwJ1+iDqdgyI1dSpBN9wBOOFmap9GYwIh4U1lavhpY6xs+VJgUhJC1pSzEkEgXcMQE2+0D5bm0OjJQZ1OwgiQjrYCsb2GvehP6rW/B3/tK1MpCLsCbxC2E9ucHOl8zYj5FdrfwWvAu4WNBuhkc6fGf+EmYGP7Ouyibx7HpCClNGXJHPLf8j3fLjuMt1xxwkUBQgKiio3SIBBfgSFub7GvDAgEzpYLtz7EBRLrwzjBg/QzcUDXSkqArW9RbfhB92X/Ctj6PPPARvBd0bwurIXaaBLcXaXI3ipPwatgTX4XlNcr5Jynb29h4H9YMfc2r8ccfp/7u+6nn1rDZKjLEaw9nD4R8ZhFiOZ73FgEhNspIQnFxwXtBhkUEGDKpkC2A0uAHiIoSvd5rwFWzipWK9UO8pxraCWm8SX3hq9Dv+C8oYH/5X/FlxZ7/EtLy9cj4Gnx8As3LoOPw/IHW19DcFdfCxnGOvP7Hsdu/n65zlm66CjkiTH7jl7AvQxqvQ0koOUAQAqqtmrWOYk4WLNpMal5e7rCS4fGBemZg2KyM20BJ5o5MDOnC+2IBbKwv2DT4uEmKeehQqUNpwq2RMyib2Dc9H7n9vaiOqHWKP/wB0sk1ZGMJufoZ5FMvgRPPhuVTofs9dVj7FPFl+eZve6pYUmD15+5g9x1vo//936U7uoF50xkXWc2CI4RwmqMwONJ5GH9R4ZE5uh8ejslM+9ezArPS5nwBJmw+UBvCWxARq0YdnFolMEJWZH4RbrgBXvP7aFrBbYaKwm3vw8s+jK+ifPadyH/7aeTIM0FXcV26TOLSJnZokBsDqxY/I9hsij79Oay9+odZfcNb2PrEp6mbm8jSuCnG0mBwzBi09c2MKDJSTDr4qqGXhjidUQgVCx3JIVrd1JFx5H2dFaxEDQm1OnLNqgSwWYy2h3382uvQf/QhZO0UjiNeEBvQ9etAV7ALn0Y/9SvouUuw+TiqYzyNcOtCafKM19D5sAVylABPQ2W2ucP8Y39APnENy6/4PvzUDZQnPoEuaSPA+pQxgpu1FFDF9zNytmGBpe6Q2EjrgQ2S2qySphVSwmYFr43Q1NYtrSkxtbEuj/B3E2rp6H/vNGk0gQ1DX/SPSUefE21u6z78d29Hdy7BxpVIt4KP16IGsBRKj6cmbkZ30IU+UCrDpYssL60wXrqA7DwJkjAPCp08UIyykObDKY7hFXLddtKTHnVgHIREVCF59OPFoKEMyN+5HT7zx7C9HSjNo9WpNRnKQvNTHAs2A7ViJIYnHsMe/m2WNiB9A/CiN+L0MH0UPvBDyLmLSD4WRU9TG4WlmA9KzASNFDoDCdER3hds+xIJgy4jyx2yvHqgIrtrG000EOVNGBU50AgzewlJgidZ6AjN6TFtEQ/C47MJ6RteSn3jryEP/SmSR1GdPdiiE6BIasVsjvd7MNvFJxfxvfP45CLS75LK4/Dsv4ce/Tp89wH8j34CfeghnPUIdR1hdGE8KWqQJJDcZO8M3RI+6+HS+QAxKR20bXEwC7HVrEWlxmAEUaw5SlxwTeToMIG0FtVxEflIQmqh3vdx5EWvxLfPk575zdgNz8PKgBBEyUrsC0gdoMzQ+R4yuYTsncN3n4Dtx2BrBDsW+ft1L8MnZ7B7fgb9i/tAV2K6m5Za7x/FIISY9Ag5vk8jZLSM7ezC2bMxXRQN2ZtGxAiYW6pRK4wsosFEEJFIDUAdtBo5ji6At9hiQ6SVCjPS+lFm//2d9N9yG+Pn3YLvbZGsIDlEBpdgVdKmuRTBkiNSgIIwx+sU6fdg8gR2/Cb0qpvwT/08+thXkLIKuYNuGXSEywhhhFsGzYdCSB5DytiFC3DxYtsnkAPNPxznVDPUjNq8baJEUoYe6BKhbwdcoJ2ItHCJNNCo1Opo15FmU/ZOv575HW9i/PxvR1ZWG7b26CytooYKW2OOOO+RWWiI9Ap9gt7RU8+nfui30PkZ5MS34X/5UUSWcZbARoiPwLuY9XkXk59uOSD32cdhf9JWZ9r43eWgugvBY+oBh2nFsCFApznKJUaMDlk86C9CAzaRI8ELFNFCWl4mT6bs/8rb2FlZo+YxKVVW15TdHZj2idm0kK+9jqu/57V43+P9LAhL2Wf2lw+w9/k/Z+WIsPzFMzAMHP/xN4WeKPfiNKO9C89LOsx37bDdHdjcjnFdzs3wxjtcUNdW2JozHYS2ddIaUvUFCiQi1+N3MTuySIHwYiNFrWNqSuTs2PISy0sjynxKWtpj9Yiz/aRT9wRmRj0zsP7SV3Ds5a9g/sQj+HQf393CZvt4P3DxE5/A+o7JhX3y8Ss4fvJmmO7ijMPrNgLtQjnW2BFyAz9/EaYTNOXgKbUebJAtlGJzbzKRts2U2saW4X1zCYssPL8QEAQhU5r81Iac3lbUfFFQVNEMOVXUK8tXKfnaJSb3DxiKpkp3zXWsnVrj6C3fiW9cgUzmsDTBx6voZJelG5WV5zwP277EcPYsZdbh688EOYMxJvkolF9XpOugG+H7M3xnEj7THKivNhGDQHPWCp/4Ib5fbKYcdH/Xw+m8tL8TRTFUIdNgZcRG6+3Vo7+LBkxWJ4mR1x153jLlKxNsJqAg3RKn3vkHjK6/CeoMykA6chz6Hp/t4tM9ZLLNxk3fiO9f4IFf/mX2n7gEKyfw+QS31vZyRkYjfADf3gm9MSmotj1Eosg2wxcyTcBcDhYkAuHVWNxyCSc1UBRtMg4kedCfHO2rUYyFbOXy1PWx5Gg2eN4YP6L4+YqkEapKEmf7d96BXvE0bDKJ0y7BBL3vQx8sBYYZXubMnrgQlV2XYLSGaEW65ajMO32IqjhkPVi6ohkQzakZLxyKtYuvMm8gquU4l1+yEJaDWLshUsi+UHD9cKHUJeSjIEoVVcOPgj/7JH7/hagROZG7qBvT33sX/bwylBhXFYui5I0qixuCo6PM6pFl1p71LJIa8rQbsW/6u9j/+QgyWo5QlugqMtjhzgHpKYZqs8Sbti8iSO2xG59L/boXwWyC5lGAHw/kJx5XwlFxOo3Wl8WlCRqX/4OWO9JUIRcYK1xxBbJTSaOLdDYK2JoVGV9JV6AWDxGkBHoUN3ScyUfXWLrqKMtH12B3j+2zE8r+lG7lKOnv/wzc8iMHPFdaS/XLtwcWQq5FvyvtYBxrMwMCeq9fiXlChjllcwtJLRpa1KiENNIBWWKek2mbE00kCy1wUSxMYhAhGfbmcHZAXvYyKEfoPv0l9Nwe3T4Mc4/pjXT4eAxrG8jJ4+SrTpDXV5FZwc5sMv3KeXaf2GP70Qv4++/i6jf/K8S34Nqvf4oDfLE8HXp5E21j/WYxv4hWaKG0twOToac7ts7WH3+E+Re/zMrqBskE1bZLqqGtdgJanfncyb5gR5dV0sN8ifRwHJmN4O4HMF9DX3E7fusdpAu7pO0JaWiSes5I0liIPr+JffUc5b6vMv/qJv32nKGHUhPjYye48Ou/Qp0Vjr/6e9HlpRhnH+z1tN2elCDFzg/FQvx0a+t2l6HWBcsrzuYf3c2ld72bcRqhklAkCp7Sdkkhq9D30R5l+KcvmKfHzoxccoNTchj2FlXWqXguyGiApRl+7QZc9ww4cS0srbZNkl380iZ2dht7Yovh/JRh37DSUT1WWG0QSnGG6gy9Md3aoqxuBIMjtjmqNM1+vMSp1/8DdDSi9gO1HyB1TB5+jAt/9EG0G5E8jFFRVDSGOTt7LK2ssbS0wkhHdCnTaaJTJauQNXSL/b1Kd+16n93TJcnpaiviKrH4LZ5aBMjBiNp7oZYE8zFsD/gXPg/+520TI5aZ3TLumWod1ZbwtqOzWFSSFoY40DmcvIp+Nqfu7YFDRdBSmZ05y9qLX8KVr7iN4cIFymSfYWcfL0YCLm3twHQGGxuQchgvmZQ7RkeOMdIurpzJkuk0mkpWIamwO3XPiKRRdyn7ypGH6C5dzWChljf2tGCF7tJWTBwrrfrKCJdVTBZDzMOZnjdOgQXuFoQkgcX1QNkWRBytRhopNTsuQp338LSns/GyW1h96UtIJ66keiKv98j6lNr3rF5xBVfe8f2UM+eYfv5LpKGQckeSTE4dnSRG2tHljqRKlhb+AkmFydwYBnx1nMWW9KHMyol7GT35EvanfgAlF5uWaIOaerAJF7lmeFuFW/CGiJwmny2KqgRqE4jDckE1Fh40Cak6OdW2uiLMdva46qfezPHv/j6wHusHllbW8aYw+zDg857Vtz4HRiMe+el/yezDH2d0bJ3kQqeZLnXklOg0kdsBjFTIObE/d6a9k0U8L3f0a6N7sx6/9g/90QffTJ0qmg4HE22/KLA0TZdvXeJAZbVAVtKea9MWcUUXtUQlyE3iYFdP27YWSait7fWlMj5ynJ3//Nvs/6+PUPqB2uiutaJ4sGtoAXmHz93PeG2DTjMZJadElrg6lch5IOXE/qBM5pWsieymvpbRU1f8oTzyyCPLV/+H19/XXTh3Q+ndRWIAH8jrshrQyMThMFIwC9XIRQ+19obWDztK2+KWxfitHR4Bwb0atTpDqVgx+r095nsTejOqtVW3BmbMQYnDzZoZr60zHi+RJZMlkTSRRchJyZoYZcVTZm8Ks1lllJQkZqtdEnv6ykPdu//hzfn666+fTv/Z9727m05Oy2SnSlIFwfxQ6T1sT00vXMDlp+Dw+HDkfFlLl4bUNKJApC1itI1Qc7w6Zk4ejDIUUpcZbRyNxagK1WNYu2jXC4E2SaaTRNZEkkSSRQTENCF1iUEyO7sh0Y+SkBNkc0snl3NdS+8Weck0O8j+dc/9tbJ56adynq8N1V00RaQtQnWBv/UyeCuHfEGl7d2oIklj7qYawoVo4/bSoG5G0jgq4gJnDIWuL1gp1H6gDEYphVoCBNXkDc3pwbK1upIkoRpGZ9XwcFKqZHbnwmQS+GTUuoBiPlrqtKyzM9x86tccRD586635tnvuKXtv/M5/vtrv/3w5u1VMU15EwcFMrYW+HBS48Lw0SQxVtEsNZgmaOiRrbHhrCljaLQdjmw/4ZIZN59isYn2N0XyjuUKKA/TYBKstD6yx1JjkBcfPIqQUrykkpoMwm8WeQlI/6P0pOdkp41MbeX99+Bdr7/qdf/fhW28NQYjXvEb/9KGH9Obnbnx8NOtf0G/tFdIo28GycmNTDadqK2yaJZCfxtxeOoVRCsNzi4CUYXkVTwnf2UTOX8L2ptjg+JBielQ0NsKqUF0xi2lwyl0IMimRdBF1esAN4nAkblXoYWhbKQ1ABu4XyNlR8zK+Yj3Pj8z/9+de9sBLv/VPbjDuusuygPs33eXPv4th61m3vU6Xlu7tVuR4vz+rojn5YsNYWrVXRZPGokISJCt07TErIeklyAkZL+FLy9juFvLEk+jeFKva7vAKmVpFMQ1ZiyZg4BJ7Wr1hZlTrkYNiqg0Ch95njeWpCp2CJkfE6VCyeEgKZnV0dCUPq8Olmcxe9/wf+9PBT79a5bKddBY3Eu38wC0vX1lavTvtzpbnk0kRzTnyX9GUmtGxaCDRZKFrVyZ+HidYWcUxOPsocmGzjbMS9BJbYEPbFjONbbAq1Bo/1ypxSVt7b+3XWorg2tquoG37s/kD8Qj7lKBLoO4lH1vL5ZhNh+n5V6383t3/701TB7fNtXow+d5vv3V0ZOV9qfeTZWtv8CQ5dV1QKgXpWojnoMkyEnykSAeMR/j6Mra3iTzxMNo77rltlUkoPkVgcQA1IZYppliNmyOsamzuBnuPWmTRBlFtUnnMLbRhg6QSdVii4IlUz5pKuvJoV5b3L0z3z9yx8f6P3LOw8W++cbL9wfZ3veDrV6695reyjl7M9i61lkJCZZSUUUI6wbuIABkTesHSEj4SfPtJ9MK5GGiaxH5xMWQQfBAoivQSd4HWBFVb7sfNkIvt0DgAiVXZRUfSxa1x0RVUHZXmG3WSWdxNuLacuWKVXrc/OTtz348c+dCX7v+rxv/Nt862EHHIwxtuf6surbw1jbpj7E+w0jsjN88ijFRkrCIrI3x5hNsesvUYTCYx228rsV6AnlhhHWJ4whDbol4VqTkMdjmY/rprW6FrB+KH8FwbrF6wFpWY9KWcNK0tC0eWKHm2Ocy33v7p9/2Pt98G5fKw/9vdPH0alTuDdV/4zptPHf2Gm97gSV+Xl7qbGLXbtjTG6MYEZufwySZKU3dLW7KstPsC2r0BvR7cCElph1Ha+KsZz8Fqa7zXYj8AjY60GHCKKDkpLOWoO50x5PpldPaenfs/966T937lMRD8tB/Y8rc+gIP1vFtvTdLC5pFTLF/xQ99zS14av1LWll/oMtxIf/GETy6OxCvo6HCjjBSer21fcPAw2nOsxy/uDKsKNYckf7AWmxAj1mSRQ43iMjToKJLpXeWiJH/Q6O+1uvPB8x+7+6PXP0bcPn/rrZl77vmat8//X38fBpgrUMB6AAAAAEBJRU5ErkJg'
$ErrorActionPreference = 'Stop'
function Write-AppLog([string]$category,[string]$message) {
    try {
        $dir=Join-Path $env:LOCALAPPDATA 'MyRDP';if(-not(Test-Path $dir)){New-Item -ItemType Directory -Path $dir -Force|Out-Null}
        $path=Join-Path $dir 'myrdp.log'
        if((Test-Path $path) -and (Get-Item $path).Length -gt 1048576){Move-Item $path ($path+'.1') -Force}
        $safe=$message -replace [regex]::Escape($env:USERNAME),'[USER]' -replace [regex]::Escape($env:COMPUTERNAME),'[COMPUTER]'
        Add-Content -LiteralPath $path -Value ("{0:o} [{1}] {2}" -f (Get-Date),$category,$safe) -Encoding UTF8
    } catch {}
}
function Initialize-SessionOsd {
    try {
    if ('MyRDP.Overlay' -as [type]) { return }
    Add-Type -ReferencedAssemblies 'System.dll','System.Core.dll','System.Xml.dll','System.Windows.Forms.dll','System.Drawing.dll','System.Management.dll' -TypeDefinition @'
using System;
using System.Management;
using System.Windows.Forms;
using System.Drawing;
using System.Runtime.InteropServices;
using System.Text;
using System.Text.RegularExpressions;
using System.Threading;
using System.Collections.Generic;
using System.Diagnostics;
using System.IO;
using System.Xml;
namespace MyRDP {
 public sealed class ConnectionBarControl : NativeWindow, IDisposable {
  const int KeyId=0x4D42;
  const int ExitId=KeyId+1;
  Keys exitKey=Keys.F8;
  bool exitRegistered;
  IntPtr target;
  int targetPid;
  [DllImport("user32.dll")] static extern bool PostMessage(IntPtr h,int msg,IntPtr w,IntPtr l);
  public void SetExitKey(string key){
   if(exitRegistered)UnregisterHotKey(Handle,ExitId);
   exitRegistered=false;
   exitKey=(Keys)Enum.Parse(typeof(Keys),key);
   Status="";
  }
  void Execute(int action){
   if(target==IntPtr.Zero || GetForegroundWindow()!=target || ActiveClient()!=targetPid ||
      ClassName(target)!="TscShellContainerClass")return;
   if(!PostMessage(target,0x112,new IntPtr(action==0?0xF120:0xF020),IntPtr.Zero))
    Status="操作失败，请使用 Ctrl + Alt + Break 退出全屏。";
  }
  void TrackClient(int pid){
   IntPtr h=pid==0?IntPtr.Zero:GetForegroundWindow();
   target=h;targetPid=pid;
   if(pid==0 || ClassName(h)!="TscShellContainerClass" || OwnerId(h)!=pid)return;
   if(!exitRegistered)exitRegistered=RegisterHotKey(Handle,ExitId,0x4003,(uint)exitKey);
   if(!exitRegistered)Status="退出全屏快捷键已被占用，请更换按键。";
   else if(Status=="退出全屏快捷键已被占用，请更换按键。")Status="";
  }
  const string Bar="BBarWindowClass";
  delegate bool Visitor(IntPtr hwnd,IntPtr data);
  [DllImport("user32.dll")] static extern IntPtr GetForegroundWindow();
  [DllImport("user32.dll")] static extern uint GetWindowThreadProcessId(IntPtr hwnd,out int pid);
  [DllImport("user32.dll",CharSet=CharSet.Unicode)] static extern int GetClassName(IntPtr hwnd,StringBuilder buf,int size);
  [DllImport("user32.dll")] static extern bool EnumChildWindows(IntPtr root,Visitor visitor,IntPtr data);
  [DllImport("user32.dll")] static extern bool EnumWindows(Visitor visitor,IntPtr data);
  [DllImport("user32.dll")] static extern bool ShowWindowAsync(IntPtr hwnd,int command);
  [DllImport("user32.dll")] static extern bool IsWindowVisible(IntPtr hwnd);
  [DllImport("user32.dll")] static extern bool RegisterHotKey(IntPtr hwnd,int id,uint mods,uint key);
  [DllImport("user32.dll")] static extern bool UnregisterHotKey(IntPtr hwnd,int id);
  readonly System.Windows.Forms.Timer timer=new System.Windows.Forms.Timer();
  [DllImport("gdi32.dll")] static extern IntPtr CreateRectRgn(int left,int top,int right,int bottom);
  [DllImport("gdi32.dll")] static extern bool DeleteObject(IntPtr obj);
  [DllImport("user32.dll")] static extern int GetWindowRgn(IntPtr h,IntPtr region);
  [DllImport("user32.dll")] static extern int SetWindowRgn(IntPtr h,IntPtr region,bool redraw);
  // Windows owns a region only after a successful SetWindowRgn.
  sealed class BarMask : IDisposable {
   public readonly int Pid;
   IntPtr original;
   bool applied;
   public BarMask(int pid){Pid=pid;}
   public bool Apply(IntPtr h){
    IntPtr current=CreateRectRgn(0,0,0,0);
    if(current==IntPtr.Zero)return applied;
    try{
     int kind=GetWindowRgn(h,current);
     if(kind==1 && applied)return true; // NULLREGION, already masked
     IntPtr empty=CreateRectRgn(0,0,0,0);
     if(empty==IntPtr.Zero)return false;
     if(SetWindowRgn(h,empty,true)==0){DeleteObject(empty);return false;}
     if(!applied || kind>1){
      if(original!=IntPtr.Zero)DeleteObject(original);
      original=IntPtr.Zero;
      if(kind>1){original=current;current=IntPtr.Zero;}
     }
     applied=true;
     return true;
    }finally{if(current!=IntPtr.Zero)DeleteObject(current);}
   }
   public bool Restore(IntPtr h){
    if(!applied)return true;
    if(SetWindowRgn(h,original,true)==0)return false;
    original=IntPtr.Zero;applied=false;return true;
   }
   public void Dispose(){
    if(original!=IntPtr.Zero)DeleteObject(original);
    original=IntPtr.Zero;
   }
  }
  readonly Dictionary<IntPtr,BarMask> hidden=new Dictionary<IntPtr,BarMask>();
  readonly Dictionary<int,IntPtr> overrides=new Dictionary<int,IntPtr>();
  bool registered,immersive;
  public string Status {get;private set;}
  static string ClassName(IntPtr hwnd){
   var name=new StringBuilder(128);
   GetClassName(hwnd,name,name.Capacity);
   return name.ToString();
  }
  static int OwnerId(IntPtr hwnd){
   int pid;GetWindowThreadProcessId(hwnd,out pid);return pid;
  }
  static bool Matches(IntPtr h,int pid){return pid>0 && OwnerId(h)==pid && ClassName(h)==Bar;}
  [DllImport("user32.dll",EntryPoint="GetWindowLongW")] static extern int GetStyle(IntPtr h,int index);
  static int ActiveClient(){
   IntPtr h=GetForegroundWindow();
   string cls=ClassName(h);
   if(cls!="TscShellContainerClass" && cls!=Bar)return 0;
   if(cls!=Bar && (GetStyle(h,-16)&0x00C00000)==0x00C00000)return 0; // WS_CAPTION requires both bits
   int pid=OwnerId(h);
   try{
    using(var p=Process.GetProcessById(pid))
    using(var me=Process.GetCurrentProcess()){
     return p.SessionId==me.SessionId && String.Equals(p.ProcessName,"mstsc",StringComparison.OrdinalIgnoreCase)?pid:0;
    }
   }catch(Exception){return 0;}
  }
  static List<IntPtr> FindBars(int pid,out IntPtr root){
   IntPtr container=IntPtr.Zero;
   var bars=new List<IntPtr>();
   EnumWindows(delegate(IntPtr h,IntPtr unused){
    if(OwnerId(h)!=pid)return true;
    if(ClassName(h)=="TscShellContainerClass" && (container==IntPtr.Zero || h==GetForegroundWindow()))container=h;
    if(Matches(h,pid))bars.Add(h);
    else{
     EnumChildWindows(h,delegate(IntPtr child,IntPtr unused2){
      if(Matches(child,pid))bars.Add(child);
      return true;
     },IntPtr.Zero);
    }
    return true;
   },IntPtr.Zero);
   root=container;
   return bars;
  }
  readonly string receiverName;
  EventWaitHandle osdReceiver;
  bool yielding;
  public ConnectionBarControl(bool initial):this(initial,false){}
  public ConnectionBarControl(bool initial,bool standalone){
   using(var user=System.Security.Principal.WindowsIdentity.GetCurrent())
    receiverName=@"Local\MyRDP-WindowReceiver-"+user.User.Value;
   if(standalone)osdReceiver=new EventWaitHandle(false,EventResetMode.ManualReset,receiverName);
   immersive=initial;
   CreateHandle(new CreateParams {Parent=new IntPtr(-3)});
   timer.Interval=250;
   timer.Tick+=delegate{Refresh(false);};
   timer.Start();
  }
  void ReleaseKey(){
   if(exitRegistered)UnregisterHotKey(Handle,ExitId);
   exitRegistered=false;
   if(registered)UnregisterHotKey(Handle,KeyId);
   registered=false;
  }
  void Restore(){
   foreach(var item in hidden){
    if(Matches(item.Key,item.Value.Pid)){
     item.Value.Restore(item.Key);
     ShowWindowAsync(item.Key,4);
    }
    item.Value.Dispose();
   }
   hidden.Clear();overrides.Clear();
  }
  public void SetDefault(bool value){
   if(value==immersive)return;
   Restore();immersive=value;Status="";
  }
  [DllImport("user32.dll")] static extern IntPtr GetClipboardOwner();
  [DllImport("user32.dll")] static extern uint GetClipboardSequenceNumber();
  [DllImport("user32.dll",CharSet=CharSet.Unicode)] static extern uint RegisterClipboardFormat(string name);
  [DllImport("user32.dll")] static extern bool IsClipboardFormatAvailable(uint format);
  readonly uint minFormat=RegisterClipboardFormat("MyRDP.Min.v1");
  readonly uint restoreFormat=RegisterClipboardFormat("MyRDP.Restore.v1");
  readonly uint barFormat=RegisterClipboardFormat("MyRDP.Bar.v1");
  readonly uint showFormat=RegisterClipboardFormat("MyRDP.ShowBar.v1");
  readonly uint hideFormat=RegisterClipboardFormat("MyRDP.HideBar.v1");
  [DllImport("user32.dll")] static extern bool AddClipboardFormatListener(IntPtr window);
  [DllImport("user32.dll")] static extern bool RemoveClipboardFormatListener(IntPtr window);
  readonly uint shortShow=RegisterClipboardFormat("MR.Show.v1");
  readonly uint shortHide=RegisterClipboardFormat("MR.Hide.v1");
  uint lastSequence;
  bool receive,listening,notified;
  readonly Stopwatch pending=new Stopwatch();
  int sourcePid;
  string pendingError;
  internal static void Log(string message){
   try{
    string file=Path.Combine(Environment.GetFolderPath(Environment.SpecialFolder.LocalApplicationData),"MyRDP","myrdp.log");
    if(File.Exists(file) && new FileInfo(file).Length>1048576)return;
    File.AppendAllText(file,DateTime.Now.ToString("o")+" [连接栏] "+message+Environment.NewLine,Encoding.UTF8);
   }catch(IOException){}catch(UnauthorizedAccessException){}
  }
  void ResetRequest(){
   pending.Reset();sourcePid=0;notified=false;pendingError=null;
  }
  public void ReceiveRequests(bool enabled){
   if(enabled==receive)return;
   ResetRequest();
   lastSequence=GetClipboardSequenceNumber();
   receive=enabled;
   if(enabled)listening=AddClipboardFormatListener(Handle);
   else if(listening){RemoveClipboardFormatListener(Handle);listening=false;}
   Log(enabled?"已开启接收，进程 "+(osdReceiver!=null?"独立 OSD":"主程序"):"已关闭接收");
  }
  static bool Has(uint id){return id!=0 && IsClipboardFormatAvailable(id);}
  // Delayed rendering can notify before the sequence number or the owner is ready.
  // Only check our format names. Never read clipboard contents.
  int ReadRequest(){
   bool min=Has(minFormat),restore=Has(restoreFormat),bar=Has(barFormat);
   bool show=Has(showFormat)||Has(shortShow),hide=Has(hideFormat)||Has(shortHide);
   if((min?1:0)+(restore?1:0)+(bar?1:0)+(show?1:0)+(hide?1:0)!=1)return 0;
   return show?1:hide?2:bar?3:min?4:5;
  }
  bool CheckRequest(int pid){
   if(!receive)return false;
   uint seq=GetClipboardSequenceNumber();
   if(seq!=lastSequence || notified){
    bool changed=seq!=lastSequence;
    lastSequence=seq;
    if(changed || !pending.IsRunning){
     ResetRequest();pending.Start();
    }
    notified=false;
   }
   if(!pending.IsRunning)return false;
   if(pending.ElapsedMilliseconds>2500){
    if(pendingError!=null){Status=pendingError;Log(pendingError);}
    ResetRequest();return false;
   }
   int request=ReadRequest();
   if(request==0 || seq!=GetClipboardSequenceNumber())return false;
   IntPtr owner=GetClipboardOwner();
   int sender=owner==IntPtr.Zero?0:OwnerId(owner);
   pendingError="收到请求，但无法匹配剪贴板来源与前台全屏连接。";
   if(sender==0)return false;
   if(sourcePid==0)sourcePid=sender;
   if(sender!=sourcePid || pid==0 || sender!=pid || pid!=targetPid ||
      target!=GetForegroundWindow() || OwnerId(target)!=pid)return false;
   if(ClassName(target)!="TscShellContainerClass" && !(request<=3 && ClassName(target)==Bar))return false;
   if(owner!=GetClipboardOwner() || seq!=GetClipboardSequenceNumber())return false;
   if(request<=3){
    if(!UpdateBars(pid,true,request==3?(bool?)null:request==2)){
     pendingError=Status;return false;
    }
    Log((request==1?"显示":request==2?"隐藏":"切换")+"连接栏，客户端 PID="+pid+" "+Status);
   }else Execute(request==4?1:0);
   ResetRequest();return true;
  }
  // The standalone process stays alive when the panel closes. Only it owns
  // hotkeys and window state while its receiver is present in this login session.
  bool StandalonePresent(){
   if(osdReceiver!=null)return false;
   EventWaitHandle marker;
   if(!EventWaitHandle.TryOpenExisting(receiverName,out marker))return false;
   marker.Dispose();return true;
  }
  void Refresh(bool toggle){
   if(StandalonePresent()){
    if(!yielding){
     ReleaseKey();Restore();target=IntPtr.Zero;targetPid=0;Status="";yielding=true;
    }
    ResetRequest();lastSequence=GetClipboardSequenceNumber();
    return;
   }
   if(yielding){yielding=false;ResetRequest();lastSequence=GetClipboardSequenceNumber();}
   if(hidden.Count>0){
    foreach(var h in new List<IntPtr>(hidden.Keys)){
     if(Matches(h,hidden[h].Pid))continue;
     hidden[h].Dispose();hidden.Remove(h);
    }
   }
   if(overrides.Count!=0){
    foreach(int id in new List<int>(overrides.Keys)){
     IntPtr frame=overrides[id];
     if(OwnerId(frame)!=id || ClassName(frame)!="TscShellContainerClass")overrides.Remove(id);
    }
   }
   int pid=ActiveClient();
   TrackClient(pid);
   if(!toggle && CheckRequest(pid))return;
   if(pid==0){ReleaseKey();return;}
   if(!registered)registered=RegisterHotKey(Handle,KeyId,0x4003,(uint)Keys.F9);
   if(!registered)Status="Ctrl + Alt + F9 已被占用";
   else if(Status=="Ctrl + Alt + F9 已被占用")Status="";
   UpdateBars(pid,toggle);
  }
  bool UpdateBars(int pid,bool toggle,bool? requestedHidden=null){
   if(!toggle && !immersive && overrides.Count==0 && hidden.Count==0)return false;
   IntPtr root;
   var bars=FindBars(pid,out root);
   IntPtr previousRoot;
   bool changed=overrides.TryGetValue(pid,out previousRoot) && previousRoot==root && root!=IntPtr.Zero;
   bool hide=immersive!=changed;
   if(toggle){
    hide=requestedHidden ?? !hide;
    if(root!=IntPtr.Zero){
     if(hide==immersive)overrides.Remove(pid);else overrides[pid]=root;
    }
   }
   if(bars.Count==0){
    if(toggle)Status="未找到 Windows 原生连接栏，请检查是否在连接配置中禁用了全屏连接栏。";
    return false;
   }
   if(toggle)Status="";
   bool success=true;
   foreach(IntPtr h in bars){
    if(!Matches(h,pid)){success=false;continue;}
    BarMask mask;
    hidden.TryGetValue(h,out mask);
    if(mask!=null && mask.Pid!=pid){mask.Dispose();hidden.Remove(h);mask=null;}
    if(hide){
     if(mask==null)hidden[h]=mask=new BarMask(pid);
     // Clip first so a subsequent auto-show cannot flash before the next tick.
     bool clipped=mask.Apply(h);
     bool visible=IsWindowVisible(h);
     bool suppressed=!visible || ShowWindowAsync(h,0);
     if(!clipped && !suppressed){Status="Windows 未能隐藏原生连接栏。";success=false;}
     else if(!clipped)Status="系统未允许完全隐藏连接栏，已使用普通隐藏。";
    }else if(toggle || mask!=null){
     if(mask!=null){
      if(!mask.Restore(h)){Status="连接栏恢复失败，请重新切换。";success=false;continue;}
      mask.Dispose();hidden.Remove(h);
     }else if(toggle){
      // A previous receiver may have exited without restoring its empty region.
      IntPtr region=CreateRectRgn(0,0,0,0);
      if(region!=IntPtr.Zero){
       try{
        if(GetWindowRgn(h,region)==1 && SetWindowRgn(h,IntPtr.Zero,true)==0){
         Status="原生连接栏的可见区域恢复失败。";success=false;
        }
       }finally{DeleteObject(region);}
      }
     }
     if(!ShowWindowAsync(h,4) && !IsWindowVisible(h)){Status="Windows 未能显示原生连接栏。";success=false;}
    }
   }
   return success;
  }
  protected override void WndProc(ref Message m){
   if(m.Msg==0x31D && receive){notified=true;return;}
   if(m.Msg==0x312 && m.WParam.ToInt32()==ExitId){Execute(0);return;}
   if(m.Msg==0x312 && m.WParam.ToInt32()==KeyId){Refresh(true);return;}
   base.WndProc(ref m);
  }
  public void Dispose(){
   if(listening)RemoveClipboardFormatListener(Handle);
   timer.Stop();timer.Dispose();ReleaseKey();Restore();DestroyHandle();
   if(osdReceiver!=null)osdReceiver.Dispose();
  }
 }
// Use the native menu's keyboard navigation, sizing and accessibility.
sealed class TrayRenderer : ToolStripProfessionalRenderer {
 static readonly Color Ink=Color.FromArgb(37,40,46);
 static readonly Color Line=Color.FromArgb(222,224,229);
 static readonly Color Paper=Color.FromArgb(252,252,253);
 TrayRenderer(){RoundedEdges=false;}
 public static void Apply(ToolStripDropDownMenu menu){
  if(SystemInformation.HighContrast)return;
  menu.Renderer=new TrayRenderer();
  menu.BackColor=Paper;
  menu.ForeColor=Ink;
  menu.ShowImageMargin=true;
  menu.ShowCheckMargin=false;
  int unit=Math.Max(16,menu.Font.Height);
  menu.ImageScalingSize=new Size(unit,unit+10);
  foreach(ToolStripItem item in menu.Items){
   var row=item as ToolStripMenuItem;
   if(row==null)continue;
   // Reserve a DPI-scaled image slot. Draw the glyph live for pause/resume.
   var slot=new Bitmap(unit,unit+10);
   row.Image=slot;
   row.Disposed+=delegate{slot.Dispose();};
   if(row.HasDropDownItems)Apply((ToolStripDropDownMenu)row.DropDown);
  }
 }
 protected override void OnRenderToolStripBackground(ToolStripRenderEventArgs e){
  e.Graphics.Clear(Paper);
 }
 protected override void OnRenderImageMargin(ToolStripRenderEventArgs e){}
 protected override void OnRenderToolStripBorder(ToolStripRenderEventArgs e){
  using(var pen=new Pen(Line))e.Graphics.DrawRectangle(pen,0,0,e.ToolStrip.Width-1,e.ToolStrip.Height-1);
 }
 protected override void OnRenderSeparator(ToolStripSeparatorRenderEventArgs e){
  int y=e.Item.Height/2;
  using(var pen=new Pen(Line))e.Graphics.DrawLine(pen,5,y,e.Item.Width-6,y);
 }
 protected override void OnRenderMenuItemBackground(ToolStripItemRenderEventArgs e){
  if(!e.Item.Selected && !e.Item.Pressed)return;
  using(var brush=new SolidBrush(Color.FromArgb(235,239,248)))
   e.Graphics.FillRectangle(brush,2,1,e.Item.Width-4,e.Item.Height-2);
 }
 protected override void OnRenderItemText(ToolStripItemTextRenderEventArgs e){
  e.TextColor=e.Item.Enabled?Ink:SystemColors.GrayText;
  base.OnRenderItemText(e);
 }
 protected override void OnRenderItemImage(ToolStripItemImageRenderEventArgs e){
  var g=e.Graphics;
  var state=g.Save();
  try{
   var r=e.ImageRectangle;
   float size=Math.Min(r.Width,r.Height);
   g.TranslateTransform(r.Left+(r.Width-size)/2f,(e.Item.Height-size)/2f);
   g.ScaleTransform(size/16f,size/16f);
   g.SmoothingMode=System.Drawing.Drawing2D.SmoothingMode.AntiAlias;
   using(var p=new Pen(Ink,1.15f)){
    p.StartCap=p.EndCap=System.Drawing.Drawing2D.LineCap.Round;
    p.LineJoin=System.Drawing.Drawing2D.LineJoin.Round;
    string t=e.Item.Text;
    if(t=="显示连接栏" || t=="隐藏连接栏"){
     g.DrawRectangle(p,1.5f,3.5f,13,9);
     g.DrawLine(p,5,6,11,6);
     if(t=="隐藏连接栏")g.DrawLine(p,2,1,14,15);

    }else if(t.StartsWith("当前")){
     g.DrawRectangle(p,1.5f,2.5f,13,9);g.DrawLine(p,8,12,8,14);g.DrawLine(p,5,14,11,14);
    }else if(t.StartsWith("显示")){
     g.DrawPolygon(p,new Point[]{new Point(2,6),new Point(8,1),new Point(14,6),new Point(14,14),new Point(2,14)});
     g.DrawLine(p,6,11,10,11);
    }else if(t=="断开会话"){
     g.DrawEllipse(p,2,2,12,12);g.DrawLine(p,5,8,11,8);
    }else if(t=="退出全屏"){
     foreach(int x in new int[]{-1,1})foreach(int y in new int[]{-1,1}){
      g.DrawLine(p,8+2*x,8+2*y,8+6*x,8+2*y);
      g.DrawLine(p,8+2*x,8+2*y,8+2*x,8+6*y);
     }
    }else if(t=="最小化"){
     g.DrawLine(p,2,11,14,11);
    }else if(t.StartsWith("暂停") || t.StartsWith("恢复")){
     g.DrawEllipse(p,1.5f,1.5f,13,13);
     if(t.StartsWith("暂停")){g.DrawLine(p,6,6,6,10);g.DrawLine(p,10,6,10,10);}
     else g.DrawPolygon(p,new Point[]{new Point(6,5),new Point(11,8),new Point(6,11)});
    }else{
     g.DrawArc(p,2,2,12,12,-55,290);g.DrawLine(p,8,1,8,7);
    }
   }
  }finally{g.Restore(state);}
 }
}
// This message loop belongs to the interactive user session, not the main panel.
public sealed class OsdContext : ApplicationContext {
 readonly EventWaitHandle stop;
 readonly System.Windows.Forms.Timer poll=new System.Windows.Forms.Timer();
 readonly NotifyIcon tray=new NotifyIcon();
 readonly ContextMenuStrip menu=new ContextMenuStrip();
 readonly ToolStripMenuItem toggle=new ToolStripMenuItem("暂停自动显示");
 Overlay overlay;
 bool paused,closing,muted;
 string active="";
 readonly Icon pulse=CreatePulse();
 [DllImport("user32.dll")] static extern bool DestroyIcon(IntPtr icon);
 static Icon CreatePulse(){
  int n=Math.Max(16,SystemInformation.SmallIconSize.Width);
  using(var bitmap=new Bitmap(n,n))
  using(var g=Graphics.FromImage(bitmap))
  using(var path=new System.Drawing.Drawing2D.GraphicsPath()){
   g.SmoothingMode=System.Drawing.Drawing2D.SmoothingMode.AntiAlias;
   g.ScaleTransform(n/32f,n/32f);
   path.AddArc(1,1,16,16,180,90);path.AddArc(15,1,16,16,270,90);
   path.AddArc(15,15,16,16,0,90);path.AddArc(1,15,16,16,90,90);path.CloseFigure();
   using(var fill=new System.Drawing.Drawing2D.LinearGradientBrush(new Point(3,1),new Point(26,30),
     Color.FromArgb(14,191,219),Color.FromArgb(94,51,232)))g.FillPath(fill,path);
   using(var pen=new Pen(Color.White,3.4f)){
    pen.LineJoin=System.Drawing.Drawing2D.LineJoin.Round;
    pen.StartCap=pen.EndCap=System.Drawing.Drawing2D.LineCap.Round;
    g.DrawLines(pen,new Point[]{new Point(5,17),new Point(10,17),new Point(14,8),
     new Point(18,24),new Point(22,15),new Point(27,15)});
   }
   IntPtr handle=bitmap.GetHicon();
   try{return (Icon)Icon.FromHandle(handle).Clone();}finally{DestroyIcon(handle);}
  }
 }
 [DllImport("kernel32.dll")] static extern IntPtr GetConsoleWindow();
 public static bool HasConsole {get{return GetConsoleWindow()!=IntPtr.Zero;}}
 public OsdContext(EventWaitHandle signal){
  stop=signal;
  tray.Icon=pulse;
  tray.Text="MyRDP OSD · 等待 RDP 接入";
  toggle.Click+=delegate{paused=!(paused || muted);muted=false;RefreshSession();};
  Overlay.AttachSessionMenu(menu);
  menu.Items.Add(toggle);
  menu.Items.Add(new ToolStripSeparator());
  menu.Items.Add("退出独立 OSD",null,delegate{ExitThread();});
  TrayRenderer.Apply(menu);
  tray.ContextMenuStrip=menu;
  tray.Visible=true;
  poll.Interval=1000;
  poll.Tick+=delegate{if(stop.WaitOne(0)){ExitThread();return;}RefreshSession();};
  poll.Start();
 }
 void CloseOverlay(){
  if(overlay==null)return;
  closing=true;
  try{overlay.Close();}finally{closing=false;overlay=null;}
 }
 void RefreshSession(){
  string current=Overlay.CurrentName();
  if(current=="Console")current="";
  if(current!=active){CloseOverlay();muted=false;active=current;}
  if(paused || muted || current==""){
   CloseOverlay();
   tray.Text=paused?"MyRDP OSD · 已暂停":muted?"MyRDP OSD · 本次已隐藏":"MyRDP OSD · 等待 RDP 接入";
  }else if(overlay==null){
   overlay=new Overlay();
   overlay.FormClosed+=delegate{
    overlay=null;
    if(!closing)muted=true;
   };
   overlay.Show();
   tray.Text="MyRDP OSD · 正在显示";
  }
  toggle.Text=paused || muted?"恢复自动显示":"暂停自动显示";
 }
 protected override void ExitThreadCore(){
  poll.Stop();CloseOverlay();tray.Visible=false;
  base.ExitThreadCore();
 }
 protected override void Dispose(bool disposing){
  if(disposing){poll.Dispose();CloseOverlay();tray.Dispose();pulse.Dispose();menu.Dispose();}
  base.Dispose(disposing);
 }
}
public class Overlay:Form {
 protected override bool ShowWithoutActivation { get{return true;} }
 [DllImport("user32.dll")] static extern bool RegisterHotKey(IntPtr h,int id,uint mods,uint key);
 [DllImport("user32.dll")] static extern bool UnregisterHotKey(IntPtr h,int id);

 volatile string session=CurrentName();
 static string SessionName(){
  IntPtr ptr;int size;
  if(Query(IntPtr.Zero,-1,6,out ptr,out size)){
   try{if(size>2)return Marshal.PtrToStringUni(ptr);}finally{WTSFreeMemory(ptr);}
  }
  return "";
 }
 string fps="--",rate="--";
 bool hot;
 System.Windows.Forms.Timer clock=new System.Windows.Forms.Timer();
 int busy;
 Point anchor;
 public static string CurrentName(){
  IntPtr p;int n;
  if(!Query(IntPtr.Zero,-1,16,out p,out n))return "";
  try{
   if(n<2)return "";
   int proto=Marshal.ReadInt16(p);
   if(proto==0)return "Console";
   if(proto!=2)return "";
  }finally{WTSFreeMemory(p);}
  if(!Query(IntPtr.Zero,-1,8,out p,out n))return "";
  try{if(n<4 || Marshal.ReadInt32(p)!=0)return "";}finally{WTSFreeMemory(p);}
  return SessionName();
 }
 [DllImport("wtsapi32.dll",SetLastError=true)]
 static extern bool WTSDisconnectSession(IntPtr server,int sessionId,bool wait);
 static string CurrentConnection(){
  string name=CurrentName();
  if(String.IsNullOrEmpty(name) || name=="Console")return "";
  IntPtr ptr;int size;
  string client="";
  if(Query(IntPtr.Zero,-1,10,out ptr,out size)){
   try{if(size>2)client=Marshal.PtrToStringUni(ptr,size/2).TrimEnd('\0').Trim();}
   finally{WTSFreeMemory(ptr);}
  }
  client=Regex.Replace(client,@"[\p{C}&]","").Trim();
  if(client.Length>48)client=client.Substring(0,48)+"…";
  using(var process=Process.GetCurrentProcess()){
   return (client.Length>0?client+" → ":"")+Environment.MachineName+" · "+name+" · ID "+process.SessionId;
  }
 }
 public static void StyleTray(ContextMenuStrip menu){TrayRenderer.Apply(menu);}
 static void RequestWindow(string expected,string format){
  if(String.IsNullOrEmpty(expected) || expected!=CurrentConnection()){
   MessageBox.Show("当前连接已变化，请重新打开托盘菜单。","MyRDP");return;
  }
  try{SendRequest(format);}
  catch(Exception ex){MessageBox.Show("无法发送窗口请求："+ex.Message,"MyRDP");}
 }
 static void SendRequest(string format){
   var data=new System.Windows.Forms.DataObject();
   data.SetData(format,false,new MemoryStream(new byte[]{1}));
   System.Windows.Forms.Clipboard.SetDataObject(data,true,4,60);
   ConnectionBarControl.Log("已发送 "+format);
 }
 public static void AttachSessionMenu(ContextMenuStrip menu){
  var session=new ToolStripMenuItem("当前 RDP 会话");
  var disconnect=new ToolStripMenuItem("断开会话");
  var leave=new ToolStripMenuItem("退出全屏");
  var minimize=new ToolStripMenuItem("最小化");
  const string hint="需开启接收和剪贴板重定向，点击会替换两端剪贴板内容。";
  leave.ToolTipText="退出全屏，保留连接。\n"+hint;
  minimize.ToolTipText="最小化远程桌面。\n"+hint;
  disconnect.ToolTipText="断开当前连接，不注销账户。";
  var separator=new ToolStripSeparator();
  string shown="";
  session.DropDownItems.AddRange(new ToolStripItem[]{disconnect,leave,minimize});
  var showBar=new ToolStripMenuItem("显示连接栏");
  var hideBar=new ToolStripMenuItem("隐藏连接栏");
  showBar.ToolTipText="恢复原生连接栏，由 Windows 管理固定和自动隐藏。\n"+hint;
  hideBar.ToolTipText="隐藏本次连接的原生连接栏。\n"+hint;
  showBar.Click+=delegate{RequestWindow(shown,"MR.Show.v1");};
  hideBar.Click+=delegate{RequestWindow(shown,"MR.Hide.v1");};
  menu.Items.Add(session);
  menu.Items.Add(showBar);
  menu.Items.Add(hideBar);
  menu.Items.Add(separator);
  menu.Opening+=delegate{
   shown=CurrentConnection();
   showBar.Visible=hideBar.Visible=session.Visible=separator.Visible=shown.Length>0;
   if(shown.Length==0)return;
   using(var process=Process.GetCurrentProcess())session.Text="当前会话 · ID "+process.SessionId;
  };
  leave.Click+=delegate{RequestWindow(shown,"MyRDP.Restore.v1");};
  minimize.Click+=delegate{RequestWindow(shown,"MyRDP.Min.v1");};
  disconnect.Click+=delegate{DisconnectCurrent(shown);};
 }
 static void DisconnectCurrent(string expected){
   if(expected.Length==0 || CurrentConnection()!=expected){
    MessageBox.Show("连接已变化，请重新打开托盘菜单。","MyRDP");return;
   }
   // WTS_CURRENT_SESSION only. No user-supplied session ID.
   if(!WTSDisconnectSession(IntPtr.Zero,-1,false)){
    int code=Marshal.GetLastWin32Error();
    MessageBox.Show("断开失败："+new System.ComponentModel.Win32Exception(code).Message,"MyRDP",MessageBoxButtons.OK,MessageBoxIcon.Warning);
   }
 }
 static string Key(string name){return Regex.Replace(name.Trim(),@"[#\s-]+"," ").ToUpperInvariant();}
 public static bool Same(string id,string name){
  return id.Length>0 && id!="Console" && Key(id)==Key(name);
 }
 string note="",profileNote="",shownProfile="";
 readonly Queue<string> history=new Queue<string>();
 public string Diagnostics {get{return String.Join(Environment.NewLine,history.ToArray());}}
 string status="";
 void Record(string msg){
  if(msg==status && history.Count>0)return;
  bool paused=session=="" || session=="Console" || msg.StartsWith("采样") || msg.StartsWith("会话变化");
  if(paused!=inactive){inactive=paused;FitPanel();}
  status=msg;
  history.Enqueue(DateTime.Now.ToString("HH:mm:ss")+"  "+msg);
  while(history.Count>8)history.Dequeue();
 }
 Dictionary<string,CounterSample> prior=new Dictionary<string,CounterSample>();
 void Fallback(string type,Dictionary<string,double> d){
  try{
   var category=new PerformanceCounterCategory("RemoteFX "+type);
   var rows=category.ReadCategory();
   foreach(string key in rows.Keys){
    string k=Regex.Replace(key,"[^A-Za-z0-9]","").ToLowerInvariant();
    if(k=="outputframessecond" || k=="outputframessec")k="outputframespersecond";
    if(!Regex.IsMatch(k,"^(outputframespersecond|averageencodingtime|current(tcp|udp)(rtt|bandwidth)|(tcp|udp)sentrate|lossrate)$") || d.ContainsKey(k))continue;
    var instances=rows[key];
    string found=null;
    foreach(string id in instances.Keys)if(Same(session,id)){if(found!=null){found=null;break;}found=id;}
    if(found==null)continue;
    var sample=instances[found].Sample;
    CounterSample old;
    if(prior.TryGetValue(k,out old) && sample.TimeStamp>old.TimeStamp){
     double value=CounterSample.Calculate(old,sample);
     if(value>=0 && value<4294967295)d[k]=value;
    }
    prior[k]=sample;
   }
  }catch(Exception ex){note+=" 备用源 "+ex.GetType().Name;}
 }
 string[] values=new string[7];
 string[] labels={"分辨率","编码耗时","编码格式","色彩","传输协议","网络丢包率","可用带宽"};
 long connect;
 DateTime check;
 string codec="未确认",color="未确认";
 Dictionary<string,double> Read(string type){
  var d=new Dictionary<string,double>(StringComparer.OrdinalIgnoreCase);
  try{
   using(var q=new ManagementObjectSearcher("SELECT * FROM Win32_PerfFormattedData_Counters_RemoteFX"+type))
   using(var rows=q.Get()){
    foreach(ManagementObject row in rows)using(row){
     if(!Same(session,Convert.ToString(row["Name"])))continue;
     if(d.Count>0){note+=type+" 多实例冲突 ";d.Clear();return d;}
     foreach(PropertyData p in row.Properties){
      double n;
      if(p.Value!=null && Double.TryParse(p.Value.ToString(),out n) && n>=0 && n<4294967295)d[p.Name]=n;
     }
    }
   }
   if(d.Count==0)note+=type+" 未匹配实例 ";
  }catch(ManagementException ex){note+=type+" "+(ex.ErrorCode==ManagementStatus.InvalidClass?"缺少计数器":ex.ErrorCode.ToString())+" ";}
  catch(UnauthorizedAccessException){note+=type+" 权限不足 ";}
  catch(Exception ex){note+=type+" "+ex.GetType().Name+" ";}
  if(type=="Graphics"?(!d.ContainsKey("OutputFramesPerSecond") || !d.ContainsKey("AverageEncodingTime")):
   (!d.ContainsKey("CurrentTCPRTT") || !d.ContainsKey("CurrentUDPRTT") || !d.ContainsKey("LossRate") || !d.ContainsKey("TCPSentRate") || !d.ContainsKey("UDPSentRate") || !d.ContainsKey("CurrentTCPBandwidth") || !d.ContainsKey("CurrentUDPBandwidth"))){
   int before=d.Count;Fallback(type,d);if(d.Count>before)note+=type+" 已用备用计数器 ";
  }
  return d;
 }
 static double Get(Dictionary<string,double> d,string key){double v;return d.TryGetValue(key,out v)?v:-1;}
 static string Metric(double v,string unit){return v<0?"--":v.ToString("0.##")+unit;}
 static string Channels(double t,double u,string unit){
  if(t<=0 && u<=0)return "--";
  return (t>0?"TCP "+Metric(t,""):"")+(t>0 && u>0?"   /   ":"")+(u>0?"UDP "+Metric(u,""):"")+unit;
 }
 static string ReadEvents(string channel,string filter,int count,bool render){
  var si=new ProcessStartInfo(Path.Combine(Environment.SystemDirectory,"wevtutil.exe"),
   "qe Microsoft-Windows-"+channel+"/Operational /rd:true /c:"+count+" /uni:true /f:"+(render?"RenderedXml":"xml")+" /q:\""+filter+"\"");
  si.UseShellExecute=false;si.CreateNoWindow=true;si.RedirectStandardOutput=true;
  si.StandardOutputEncoding=System.Text.Encoding.Unicode;
  using(var p=Process.Start(si)){
   var output=p.StandardOutput.ReadToEndAsync();
   if(!p.WaitForExit(1800)){try{p.Kill();}catch{}throw new TimeoutException();}
   if(p.ExitCode!=0)throw new InvalidOperationException("事件读取失败 "+p.ExitCode);
   return output.Result.TrimStart('\uFEFF');
  }
 }
 static XmlDocument Document(string xml){
  var doc=new XmlDocument();doc.XmlResolver=null;
  doc.LoadXml("<root>"+Regex.Replace(xml,@"<\?xml[^?]*\?>","")+"</root>");
  return doc;
 }
 static DateTime SessionTime(int sid){
  string xml=ReadEvents("TerminalServices-LocalSessionManager","*[System[(EventID=21 or EventID=25)]]",64,false);
  foreach(XmlNode e in Document(xml).SelectNodes("//*[local-name()='Event']")){
   var id=e.SelectSingleNode(".//*[local-name()='SessionID' or @Name='SessionID']");
   var time=e.SelectSingleNode(".//*[local-name()='TimeCreated']/@SystemTime");
   if(id!=null && id.InnerText==sid.ToString() && time!=null)return XmlConvert.ToDateTime(time.Value,XmlDateTimeSerializationMode.Utc);
  }
  return DateTime.MinValue;
 }
 void Profile(){
  if(DateTime.UtcNow<check)return;
  check=DateTime.UtcNow.AddSeconds(30);
  codec=color="未确认";
  try{
   int sid;using(var self=Process.GetCurrentProcess())sid=self.SessionId;
   DateTime when=connect>0 && connect<=DateTime.UtcNow.AddMinutes(1).ToFileTimeUtc()?DateTime.FromFileTimeUtc(connect):DateTime.MinValue;
   if(when.Year<2000)when=SessionTime(sid);
   if(when.Year<2000){profileNote="无会话连接时间";return;}
   string format="yyyy-MM-ddTHH:mm:ss.fffZ";
   string filter="*[System[(EventID=66 or EventID=131 or EventID=162) and TimeCreated[@SystemTime>='"+when.AddSeconds(-10).ToString(format,System.Globalization.CultureInfo.InvariantCulture)+"' and @SystemTime<='"+when.AddSeconds(45).ToString(format,System.Globalization.CultureInfo.InvariantCulture)+"']]]";
   string xml;
   try{xml=ReadEvents("RemoteDesktopServices-RdpCoreTS",filter,64,true);}
   catch(InvalidOperationException){xml=ReadEvents("RemoteDesktopServices-RdpCoreTS",filter,64,false);}
   Parse(xml,when);
  }catch(Exception ex){profileNote="编码日志读取异常 "+ex.GetType().Name+" "+ex.Message;}
 }
 static int Number(string raw){
  int n;
  if(raw.StartsWith("0x",StringComparison.OrdinalIgnoreCase))
   return Int32.TryParse(raw.Substring(2),System.Globalization.NumberStyles.HexNumber,System.Globalization.CultureInfo.InvariantCulture,out n)?n:-1;
  return Int32.TryParse(raw,out n)?n:-1;
 }
 static string Field(XmlNode e,string name){
  foreach(XmlElement field in e.SelectNodes(".//*[local-name()='EventData']/*[local-name()='Data'] | .//*[local-name()='UserData']//*[not(*)]")){
   string key=field.HasAttribute("Name")?field.GetAttribute("Name"):field.LocalName;
   if(String.Equals(key,name,StringComparison.OrdinalIgnoreCase))return field.InnerText.Trim();
  }
  return "";
 }
 static string Activity(XmlNode e){
  var a=e.SelectSingleNode("./*[local-name()='System']/*[local-name()='Correlation']/@ActivityID");
  Guid id;
  return a!=null && Guid.TryParse(a.Value,out id) && id!=Guid.Empty?id.ToString():"";
 }
 static int EventId(XmlNode e){
  var n=e.SelectSingleNode("./*[local-name()='System']/*[local-name()='EventID']");
  return n==null?-1:Number(n.InnerText);
 }
 static bool SingleLogon(int sid,DateTime when){
  const string fmt="yyyy-MM-ddTHH:mm:ss.fffZ";
  string window="*[System[(EventID=21 or EventID=25) and TimeCreated[@SystemTime>='"+when.AddSeconds(-10).ToString(fmt,System.Globalization.CultureInfo.InvariantCulture)+"' and @SystemTime<='"+when.AddSeconds(45).ToString(fmt,System.Globalization.CultureInfo.InvariantCulture)+"']]]";
  string raw=ReadEvents("TerminalServices-LocalSessionManager",window,2,false);
  var logons=Document(raw).SelectNodes("//*[local-name()='Event']");
  return logons.Count==1 && Number(Field(logons[0],"SessionID"))==sid;
 }
 void Parse(string xml,DateTime when){
  codec=color="未确认";
  var events=Document(xml).SelectNodes("//*[local-name()='Event']");
  profileNote="连接时段无事件 162";
  if(events.Count==0)return;
  if(events.Count>=64){profileNote="连接事件过多，无法排除其他会话";return;}
  int sid;using(var self=Process.GetCurrentProcess())sid=self.SessionId;
  var mine=new HashSet<string>();
  var other=new HashSet<string>();
  int anchors=0,starts=0,profiles=0;
  bool ownAnchor=false;
  foreach(XmlNode e in events){
   int type=EventId(e);
   if(type==162)profiles++;
   if(type==131)starts++;
   if(type!=66)continue;
   anchors++;
   int owner=Number(Field(e,"SessionID"));
   string activity=Activity(e);
   if(owner==sid)ownAnchor=true;
   if(activity!=""){
    if(owner==sid)mine.Add(activity);else other.Add(activity);
   }
  }
  if(profiles==0)return;
  string source="";
  XmlNode selected=null;
  int best=0,count=0;
  foreach(XmlNode e in events){
   if(EventId(e)!=162)continue;
   string raw=Field(e,"SessionID"),activity=Activity(e);
   if(raw!="" && Number(raw)!=sid)continue;
   if(other.Contains(activity))continue;
   int rank=0;
   if(raw!="")rank=3;
   else if(mine.Contains(activity))rank=2;
   else if(profiles==1 && anchors==1 && ownAnchor && starts<=1 && (activity=="" || mine.Count==0))rank=1;
   else if(profiles==1 && anchors==0 && starts<=1 && SingleLogon(sid,when))rank=1;
   if(rank==0 || rank<best)continue;
   if(rank>best){best=rank;count=0;}
   selected=e;count++;
  }
  if(selected==null || count!=1){profileNote="无法唯一匹配本次连接 · 162 记录 "+profiles+"，66 记录 "+anchors;return;}
  source=best==3?"会话 ID":best==2?"连接活动 ID":"单次会话关联（时间匹配）";
  string detail="",avc="",profile="";
  bool disabled=false;
  foreach(XmlElement field in selected.SelectNodes(".//*[local-name()='EventData']/*[local-name()='Data'] | .//*[local-name()='UserData']//*[not(*)]")){
   string k=(field.HasAttribute("Name")?field.GetAttribute("Name"):field.LocalName).ToLowerInvariant();
   string v=field.InnerText.Trim().ToLowerInvariant();
   if(k=="avcenabled" || k=="avcavailable" || k=="isavcavailable"){
    avc=v;disabled|=Number(v)==0 || v=="false";
   }
   if(k=="profileidnum" || k=="initialprofile" || k=="profileid" || k=="profile"){
    if(Number(v)>=0)profile=v;
   }
   if(k=="profile" || k=="initialprofile" || k=="profilename" || k=="codec" || k=="profileid" || k=="profileidnum" ||
      k=="chromasubsampling" || k=="chroma" || k=="codecname" || k=="data" || k==""){
    if(Regex.IsMatch(v,@"^(?:(?:avc|hevc)(?:444|420)?(?:v2)?(?:fullscreen)?(?:profile)?|4:4:4|4:2:0|h\.?26[45])$"))detail+=" "+v;
   }
  }
  var message=selected.SelectSingleNode(".//*[local-name()='RenderingInfo']/*[local-name()='Message']");
  if(message!=null){
   string text=message.InnerText.ToLowerInvariant();
   if(avc=="")avc=Regex.Match(text,@"avc\s+(?:available|enabled)\s*[:：=]\s*(true|false|[01])\b").Groups[1].Value;
   if(profile=="")profile=Regex.Match(text,@"initial\s+profile\s*[:：=]\s*(0x[0-9a-f]+|\d+)\b").Groups[1].Value;
   foreach(Match m in Regex.Matches(text,@"(?:initial\s+profile|初始配置文件名|初始配置文件|初始配置|初始模式|初始配置档|初始配置檔|codec|编码格式|chroma(?:\s+subsampling)?|色度采样)\s*[:：=]\s*((?:avc|hevc)(?:444|420)?(?:v2)?(?:fullscreen)?(?:profile)?|h\.?26[45]|4:4:4|4:2:0)(?![a-z0-9])"))
    detail+=" "+m.Groups[1].Value;
   disabled|=Regex.IsMatch(text,@"avc\s+(?:available|enabled)\s*[:：=]\s*(?:0|false)\b");
  }
  bool h264=detail.Contains("avc") || Regex.IsMatch(detail,@"\bh\.?264\b");
  bool h265=detail.Contains("hevc") || Regex.IsMatch(detail,@"\bh\.?265\b");
  bool c444=detail.Contains("444") || detail.Contains("4:4:4");
  bool c420=detail.Contains("420") || detail.Contains("4:2:0");
  // Microsoft RDP 10 event 162: AVC Available=1 AND Initial Profile=2048.
  bool legacy=!disabled && !h265 && (Number(avc)==1 || avc=="true") && Number(profile)==2048;
  if(legacy){h264=true;c444=true;}
  if(h264!=h265 && !(h264 && disabled))codec=h264?"H.264":"H.265";
  if(c444!=c420 && !(disabled && h264 && !h265))color=c444?"4:4:4":"4:2:0";
  profileNote="事件 162 · "+source+"\nAVC="+(avc==""?"--":avc)+"  Profile="+(profile==""?"--":profile)
   +"\n有效字段："+(detail.Length==0?"无命名配置":detail.Trim())+"\n初始协商："+codec+" / "+color+"。不代表逐帧采样。";
 }
 [DllImport("wtsapi32.dll",EntryPoint="WTSQuerySessionInformationW")]
 static extern bool Query(IntPtr server,int sessionId,int info,out IntPtr buffer,out int size);
 [DllImport("wtsapi32.dll")] static extern void WTSFreeMemory(IntPtr buffer);
 uint previous;
 long last;
 void Rate(out double mbps,out long connectedAt){
  connectedAt=0;
  mbps=-1;
  IntPtr ptr;int size;
  if(!Query(IntPtr.Zero,-1,24,out ptr,out size)){note+=" WTS 统计不可用";last=0;return;}
  try{
   if(size<16)return;
   // WTSINFOW ends with five LARGE_INTEGER fields, starting with ConnectTime.
   long start=size>=208?Marshal.ReadInt64(ptr,size-40):0;
   if(start>0 && start<=DateTime.UtcNow.ToFileTimeUtc()){
    connectedAt=start;
    if(start!=connect){connect=start;ResetSample();}
   }
   uint current=unchecked((uint)Marshal.ReadInt32(ptr,12));
   long now=System.Diagnostics.Stopwatch.GetTimestamp();
   double seconds=(now-last)/(double)System.Diagnostics.Stopwatch.Frequency;
   if(last!=0 && seconds>0 && current>=previous)mbps=(current-previous)*8.0/seconds/1000000;
   previous=current;last=now;
  }finally{WTSFreeMemory(ptr);}
 }
 string recent="";
 DateTime seen;
 string Transport(double tcp,double udp){
  if(tcp>0 || udp>0){
   recent=udp>0?(tcp>0?"TCP + UDP":"UDP"):"TCP";
   seen=DateTime.UtcNow;return recent;
  }
  if(tcp<0 && udp<0)return "--";
  return recent!="" && (DateTime.UtcNow-seen).TotalSeconds<=15?recent:"暂无发送";
 }
 void ResetSample(){
  recent="";prior.Clear();last=0;check=DateTime.MinValue;profileNote="";
  codec=color="未确认";
 }
 DateTime started;
 void ClearMetrics(string reason){
  shownProfile="";miniConnectedAt=0;fps=latency=rate="--";values=new string[7];Record(reason);Invalidate();
 }
 void Tick(object sender,EventArgs e){
  if(Interlocked.Exchange(ref busy,1)!=0){
   if((DateTime.UtcNow-started).TotalSeconds>5)ClearMetrics("采样超时，等待读取恢复");
   return;
  }
  started=DateTime.UtcNow;
  ThreadPool.QueueUserWorkItem(delegate{
   try{
    string id=CurrentName();
    if(id!=session){session=id;connect=0;ResetSample();}
    if(id=="" || id=="Console"){
     BeginInvoke((MethodInvoker)delegate{ClearMetrics(id==""?"未检测到活动 RDP 会话":"本地 Console · 请在远程桌面内打开");});
     return;
    }
    note="";
    double mbps;long connectedAt;Rate(out mbps,out connectedAt);
    var g=Read("Graphics");var n=Read("Network");
    Profile();
    double tcp=Get(n,"TCPSentRate"),udp=Get(n,"UDPSentRate"),loss=Get(n,"LossRate");
    string protocol=Transport(tcp,udp);
    double t=Get(n,"CurrentTCPRTT"),u=Get(n,"CurrentUDPRTT");
    double rt=(udp>0 || (tcp<=0 && protocol.Contains("UDP")))?u:t;
    if(rt<=0)rt=Math.Max(t,u);
    if(Get(g,"OutputFramesPerSecond")<0)note+=" FPS 无数据";
    if(t<=0 && u<=0)note+=" RTT 无数据";
    if(loss<0 || loss>100)note+=" 丢包率不可用";
    if(Get(n,"CurrentTCPBandwidth")<=0 && Get(n,"CurrentUDPBandwidth")<=0)note+=" 无带宽估计";
    if(mbps<0 && tcp>=0 && udp>=0)mbps=(tcp+udp)/1000000;
    double available=Get(n,udp>0?"CurrentUDPBandwidth":"CurrentTCPBandwidth");
    if(available<=0 && udp<=0 && tcp<=0)available=Get(n,"CurrentUDPBandwidth");
    string r=mbps<0?"--":Math.Max(0.01,mbps).ToString("0.00",System.Globalization.CultureInfo.InvariantCulture);
    string estimate=available>0?(available/1000).ToString("0.##")+" Mbps":"-- Mbps";
    var a=new string[]{"",Metric(Get(g,"AverageEncodingTime")," ms"),codec,color,protocol,
     loss<=100?Metric(loss," %"):"--",
     Channels(Get(n,"CurrentTCPBandwidth")/1000,Get(n,"CurrentUDPBandwidth")/1000," Mbps")};
    string evidence=profileNote;
    string report=id+" "+note+" "+evidence.Replace("\n"," ");
    if(CurrentName()!=id || (DateTime.UtcNow-started).TotalSeconds>5){
     ResetSample();BeginInvoke((MethodInvoker)delegate{ClearMetrics("会话变化或采样超时，正在重新匹配");});return;
    }
    BeginInvoke((MethodInvoker)delegate{shownProfile=evidence;Record(report);latency=rt>0?Metric(rt,""):"--";fps=Metric(Get(g,"OutputFramesPerSecond"),"");rate=r;miniConnectedAt=connectedAt;miniBandwidth=estimate;values=a;Invalidate();});
   }catch(Exception ex){
    string err="采样异常 "+ex.GetType().Name;
    if(!IsDisposed && IsHandleCreated)try{BeginInvoke((MethodInvoker)delegate{ClearMetrics(err);});}catch(InvalidOperationException){}
   }finally{Interlocked.Exchange(ref busy,0);}
  });
 }
 const int DetailTop=68, RowHeight=22;
 const int MiniWidth=148, MiniLine=16;
 static readonly string[] MiniLabels={"时间","分辨率","协议","帧率","编码","色彩","码率","延迟","编码耗时","丢包率","带宽"};
 bool compact=true,inactive;
 long miniConnectedAt;
 string miniBandwidth="-- Mbps";
 static string ConnectionTime(long start,long now){
  if(start<=0 || start>now)return "--:--:--";
  TimeSpan t=TimeSpan.FromTicks(now-start);
  return String.Format("{0:00}:{1:00}:{2:00}",(long)t.TotalHours,t.Minutes,t.Seconds);
 }
 void PaintMini(Graphics g){
  string timer=ConnectionTime(miniConnectedAt,DateTime.UtcNow.ToFileTimeUtc());
  string transport=(values[4]??"--").Replace("TCP + UDP","TCP+UDP");
  Rectangle screen=Screen.FromControl(this).Bounds;
  string resolution=screen.Width+"×"+screen.Height;
  string[] rows={timer,resolution,transport,fps+" fps",values[2]??"--",values[3]??"--",rate+" Mbps",latency+" ms",values[1]??"--",(values[5]??"--").Replace(" %","%"),miniBandwidth};
  using(var label=new Font("Microsoft YaHei UI",11,GraphicsUnit.Pixel))
  using(var font=new Font("Consolas",12,GraphicsUnit.Pixel))
  using(var muted=new SolidBrush(Color.FromArgb(240,240,240)))
  using(var ink=new SolidBrush(Color.FromArgb(255,255,255))){
   for(int i=0;i<rows.Length;i++){
    int y=4+i*MiniLine;
    Label(g,MiniLabels[i],label,muted,4,y,52,MiniLine,StringAlignment.Near);
    Label(g,rows[i],i==2 || i==3 || i==4?label:font,ink,56,y,MiniWidth-60,MiniLine,StringAlignment.Far);
   }
  }
 }
 float scale=1;
 string latency="--";
 bool defaultCorner=true;
 void FitPanel(){
  bool mini=compact && !inactive;
  int width=inactive?188:mini?MiniWidth:336;
  int height=inactive?36:mini?MiniLabels.Length*MiniLine+8:DetailTop+labels.Length*RowHeight+10;
  ClientSize=new Size((int)Math.Ceiling(width*scale),(int)Math.Ceiling(height*scale));
  int r=(int)((mini || inactive?6:24)*scale),w=ClientSize.Width,h=ClientSize.Height;
  using(var outline=new System.Drawing.Drawing2D.GraphicsPath()){
   outline.AddArc(0,0,r,r,180,90);
   outline.AddArc(w-r,0,r,r,270,90);
   outline.AddArc(w-r,h-r,r,r,0,90);
   outline.AddArc(0,h-r,r,r,90,90);
   outline.CloseFigure();
   Region=new Region(outline);
  }
  var area=defaultCorner?Screen.PrimaryScreen.WorkingArea:Screen.FromControl(this).WorkingArea;
  int gap=(int)Math.Ceiling(16*scale);
  int x=defaultCorner?area.Right-w-gap:Left;
  int y=defaultCorner?area.Bottom-h-gap:Top;
  Location=new Point(Math.Max(area.Left,Math.Min(x,area.Right-w)),Math.Max(area.Top,Math.Min(y,area.Bottom-h)));
  Invalidate();
 }
 protected override void OnMouseDoubleClick(MouseEventArgs e){
  if(e.Button!=MouseButtons.Left)return;
  if(inactive)return;
  int right=Right;
  bool alignRight=Left+Width/2>Screen.FromControl(this).WorkingArea.Left+Screen.FromControl(this).WorkingArea.Width/2;
  compact=!compact;FitPanel();
  if(!defaultCorner && alignRight)Left=Math.Max(Screen.FromControl(this).WorkingArea.Left,right-Width);
 }
 public Overlay(){
  FormBorderStyle=FormBorderStyle.None;ControlBox=false;TopMost=true;ShowInTaskbar=false;
  DoubleBuffered=true;Opacity=.60;BackColor=Color.FromArgb(82,82,82);
  AutoScaleMode=AutoScaleMode.None;StartPosition=FormStartPosition.Manual;
  using(var g=CreateGraphics())scale=Math.Max(1f,g.DpiX/96f);
  inactive=session=="" || session=="Console";
  FitPanel();
  Cursor=Cursors.SizeAll;
  MouseDown+=delegate(object o,MouseEventArgs e){if(e.Button==MouseButtons.Left)anchor=e.Location;};
  MouseMove+=delegate(object o,MouseEventArgs e){if(e.Button==MouseButtons.Left && Capture && e.Location!=anchor){defaultCorner=false;Location=new Point(Left+e.X-anchor.X,Top+e.Y-anchor.Y);}};
  MouseClick+=delegate(object sender,MouseEventArgs e){
   if(e.Button==MouseButtons.Right && !inactive)
    System.Windows.Forms.MessageBox.Show(this,shownProfile==""?"等待读取本次连接事件":shownProfile,"MyRDP · 编码与色彩依据",MessageBoxButtons.OK,MessageBoxIcon.Information);
  };
  MouseWheel+=delegate(object o,MouseEventArgs e){Opacity=Math.Min(1,Math.Max(.35,Opacity+.05*Math.Sign(e.Delta)));};
  Shown+=delegate{startedOnce=true;hot=RegisterHotKey(Handle,1,0x4003,(uint)Keys.F10);clock.Interval=1000;clock.Tick+=Tick;clock.Start();Tick(null,null);};
  FormClosed+=delegate{clock.Stop();clock.Dispose();if(hot)UnregisterHotKey(Handle,1);};
 }
 public bool HotkeyReady {get{return hot;}}
 // Keep a native handle while waiting so Close still fires FormClosed before the first Show.
 public void SyncSession(){
  if(IsDisposed || Disposing)return;
  if(!IsHandleCreated)CreateHandle();
  string current=CurrentName();
  if(current=="" || current=="Console"){
   if(Visible){
    Hide();clock.Stop();
    if(hot){UnregisterHotKey(Handle,1);hot=false;}
    ClearMetrics("等待 RDP 接入");
   }
   return;
  }
  if(!Visible){
   FitPanel();
   Show();
   if(startedOnce && !clock.Enabled){
    hot=RegisterHotKey(Handle,1,0x4003,(uint)Keys.F10);
    clock.Start();Tick(null,null);
   }
  }
 }
 bool startedOnce;
 protected override void WndProc(ref Message m){
  if(m.Msg==0x312 && m.WParam.ToInt32()==1){Close();return;}base.WndProc(ref m);
 }
 static void Label(Graphics g,string text,Font font,Brush brush,int x,int y,int w,int h,StringAlignment align){
  using(var fmt=new StringFormat()){
   fmt.Alignment=align;fmt.LineAlignment=StringAlignment.Center;
   fmt.FormatFlags=StringFormatFlags.NoWrap;fmt.Trimming=StringTrimming.EllipsisCharacter;
   using(var shadow=new SolidBrush(Color.FromArgb(125,0,0,0)))
    g.DrawString(text,font,shadow,new RectangleF(x,y+1,w,h),fmt);
   g.DrawString(text,font,brush,new RectangleF(x,y,w,h),fmt);
  }
 }
 protected override void OnPaint(PaintEventArgs e){
  Graphics g=e.Graphics;g.ScaleTransform(scale,scale);
  g.TextRenderingHint=System.Drawing.Text.TextRenderingHint.AntiAliasGridFit;
  if(inactive || session=="" || session=="Console"){
   string message=status.Contains("Console")?"请在远程桌面内打开":status.StartsWith("采样")?"采样异常，正在重试":"等待 RDP 会话";
   using(var hint=new Font("Microsoft YaHei UI",12,GraphicsUnit.Pixel))
    Label(g,message,hint,Brushes.White,2,0,(int)(ClientSize.Width/scale)-4,(int)(ClientSize.Height/scale),StringAlignment.Center);
   return;
  }
  if(compact){PaintMini(g);return;}
  using(var small=new Font("Microsoft YaHei UI",12,GraphicsUnit.Pixel))
  using(var big=new Font("Segoe UI",21,FontStyle.Bold,GraphicsUnit.Pixel))
  using(var medium=new Font("Segoe UI",16,FontStyle.Bold,GraphicsUnit.Pixel))
  using(var muted=new SolidBrush(Color.FromArgb(238,238,238)))
  using(var accent=new SolidBrush(Color.FromArgb(202,255,232)))
  using(var line=new Pen(Color.FromArgb(130,130,130))){
   string[] stats={fps,rate,latency};
   string[] units={"帧率  FPS","码率  Mbps","延迟  ms"};
   for(int i=0;i<3;i++){
    if(i>0)g.DrawLine(line,i*112,15,i*112,45);
    Label(g,stats[i],stats[i].Length>7?medium:big,i==0?accent:Brushes.White,i*112,4,112,29,StringAlignment.Center);
    Label(g,units[i],small,muted,i*112,32,112,21,StringAlignment.Center);
   }
   g.DrawLine(line,15,60,321,60);
   Rectangle b=Screen.FromControl(this).Bounds;
   values[0]=b.Width+" × "+b.Height+(Screen.AllScreens.Length>1?"（所在屏）":"");
   for(int i=0;i<labels.Length;i++){
    int y=DetailTop+i*RowHeight;
    Label(g,labels[i],small,muted,14,y,99,RowHeight,StringAlignment.Near);
    string display=values[i]??"--";
    if((i==2 || i==3) && display!="未确认" && display!="--")display+="（初始协商）";
    Label(g,display,small,Brushes.White,113,y,209,RowHeight,StringAlignment.Far);
   }
  }
 }
}
}
'@
    } catch {
        Write-AppLog 'OSD 编译' $_.Exception.Message
        throw '悬浮监控组件加载失败，请查看运行日志。'
    }
}
$script:OsdSignalName='Local\MyRDP-OSD-'+[Security.Principal.WindowsIdentity]::GetCurrent().User.Value
function Read-LocalJson($path) {
    if (-not (Test-Path -LiteralPath $path -PathType Leaf)) { return $null }
    $file=Get-Item -LiteralPath $path -Force
    if ($file.Length -gt 1048576 -or ($file.Attributes -band [IO.FileAttributes]::ReparsePoint)) { throw '本地配置文件异常。' }
    Get-Content -LiteralPath $path -Raw -Encoding UTF8|ConvertFrom-Json
}
function Sync-OsdWindowPreferences {
    $path=Join-Path $env:LOCALAPPDATA 'MyRDP\Preferences.json'
    try {
        $stamp=[IO.File]::GetLastWriteTimeUtc($path)
        if ($script:OsdPrefsStamp -eq $stamp) { return }
        $prefs=Read-LocalJson $path
        $receive=($prefs.TrayRequests -is [bool] -and $prefs.TrayRequests)
        $immersive=($prefs.Immersive -is [bool] -and $prefs.Immersive)
        $key=if ($prefs.ExitKey -cin @('F6','F7','F8','F10','F11')) { $prefs.ExitKey } else { 'F8' }
        $script:OsdReceiver.SetDefault($immersive)
        $script:OsdReceiver.SetExitKey($key)
        $script:OsdReceiver.ReceiveRequests($receive)
        $script:OsdPrefsStamp=$stamp
    } catch {
        $script:OsdReceiver.ReceiveRequests($false)
        if ($null -ne $script:OsdPrefsStamp) { Write-AppLog 'OSD 窗口设置' $_.Exception.Message }
        $script:OsdPrefsStamp=$null
    }
}
if ($OsdOnly) {
    $first=$false
    $signal=[Threading.EventWaitHandle]::new($false,[Threading.EventResetMode]::ManualReset,$script:OsdSignalName,[ref]$first)
    try {
        if (!$first) { return }
        Write-AppLog '独立 OSD' '收到启动请求，正在加载组件'
        Add-Type -AssemblyName System.Windows.Forms,System.Drawing
        Initialize-SessionOsd
        [Windows.Forms.Application]::EnableVisualStyles()
        $context=[MyRDP.OsdContext]::new($signal)
        Write-AppLog '独立 OSD' ('托盘启动成功，版本 '+$script:AppVersion+' PID='+$PID+' Console='+[MyRDP.OsdContext]::HasConsole)
        $script:OsdReceiver=$null
        $prefsTimer=$null
        try {
            try {
                $script:OsdReceiver=[MyRDP.ConnectionBarControl]::new($false,$true)
                Sync-OsdWindowPreferences
                $prefsTimer=[Windows.Forms.Timer]::new()
                $prefsTimer.Interval=1000
                $prefsTimer.Add_Tick({ Sync-OsdWindowPreferences })
                $prefsTimer.Start()
            } catch {
                if ($script:OsdReceiver) { $script:OsdReceiver.Dispose(); $script:OsdReceiver=$null }
                Write-AppLog 'OSD 窗口控制' $_.Exception.Message
            }
            [Windows.Forms.Application]::Run($context)
        } finally {
            if ($prefsTimer) { $prefsTimer.Stop(); $prefsTimer.Dispose() }
            if ($script:OsdReceiver) { $script:OsdReceiver.Dispose() }
            $context.Dispose()
        }
    } catch {
        Add-Type -AssemblyName System.Windows.Forms
        Write-AppLog '独立 OSD' $_.Exception.Message
        [void][Windows.Forms.MessageBox]::Show('启动失败，请在 MyRDP 设置中查看运行日志。','MyRDP OSD')
    } finally { $signal.Dispose() }
    return
}
$principal = New-Object Security.Principal.WindowsPrincipal([Security.Principal.WindowsIdentity]::GetCurrent())
if (-not $principal.IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)) {
    Start-Process "$PSHOME\powershell.exe" -Verb RunAs -WindowStyle Hidden -ArgumentList ('-NoProfile -STA -ExecutionPolicy Bypass -File "' + $PSCommandPath + '"')
    return
}
Add-Type -AssemblyName PresentationFramework,PresentationCore,WindowsBase
try {
    if (-not ('MyRDP.ShellAppIdentity' -as [type])) {
        Add-Type -TypeDefinition 'using System.Runtime.InteropServices; namespace MyRDP { public static class ShellAppIdentity { [DllImport("shell32.dll", CharSet = CharSet.Unicode)] public static extern int SetCurrentProcessExplicitAppUserModelID(string appID); } }' -Language CSharp
    }
    [void][MyRDP.ShellAppIdentity]::SetCurrentProcessExplicitAppUserModelID('yeqiu233.MyRDP')
} catch {}
$created=$false
$mutexName='Local\MyRDP-'+[System.Security.Principal.WindowsIdentity]::GetCurrent().User.Value
$script:PanelMutex=[Threading.Mutex]::new($true,$mutexName,[ref]$created)
$script:ResumePanel=$null
if ($env:MYRDP_TRANSFER) {
    $script:ResumePanel=ConvertFrom-Json $env:MYRDP_TRANSFER
    Remove-Item Env:MYRDP_TRANSFER
    if ($script:ResumePanel.Version -ne $script:AppVersion -or $script:ResumePanel.Key -notmatch '^Local\\MyRDP-[a-f0-9]{32}$') { exit 1 }
    $script:ReadySignal=[Threading.EventWaitHandle]::OpenExisting($script:ResumePanel.Key)
}
if(-not $created -and -not $script:ResumePanel){$script:PanelMutex.Dispose();[void][Windows.MessageBox]::Show('MyRDP 已在当前会话运行，请查看任务栏或系统托盘。','MyRDP');return}
$script:AppPath = $PSCommandPath
$script:RunningSource=[IO.File]::ReadAllText($script:AppPath)
$script:Release = $null
$repo = 'yeqiu233/myrdp'
$policy = 'HKLM:\SOFTWARE\Policies\Microsoft\Windows NT\Terminal Services'
$client = "$policy\Client"
$stations = 'HKLM:\SYSTEM\CurrentControlSet\Control\Terminal Server\WinStations'
$ts = 'HKLM:\SYSTEM\CurrentControlSet\Control\Terminal Server'
$nl = [Environment]::NewLine
[xml]$xaml = @'
<Window xmlns="http://schemas.microsoft.com/winfx/2006/xaml/presentation" xmlns:x="http://schemas.microsoft.com/winfx/2006/xaml" xmlns:shell="clr-namespace:System.Windows.Shell;assembly=PresentationFramework" Title="MyRDP" Width="1440" Height="900" MinWidth="1120" MinHeight="700" WindowStartupLocation="CenterScreen" WindowStyle="None" ResizeMode="CanResize" Background="{DynamicResource ThemePage}" FontFamily="Segoe UI, Microsoft YaHei UI" FontSize="13" Foreground="{DynamicResource ThemeText}" UseLayoutRounding="True" SnapsToDevicePixels="True" ShowInTaskbar="True"><shell:WindowChrome.WindowChrome><shell:WindowChrome CaptionHeight="44" ResizeBorderThickness="6" GlassFrameThickness="0" UseAeroCaptionButtons="False"/></shell:WindowChrome.WindowChrome>
<Window.Resources>
<SolidColorBrush x:Key="ThemePage" Color="#F4F6FA"/><SolidColorBrush x:Key="ThemeSurface" Color="#FFFFFF"/><SolidColorBrush x:Key="ThemeSubtle" Color="#F7F9FC"/><SolidColorBrush x:Key="ThemeNavBg" Color="#FBFCFE"/><SolidColorBrush x:Key="ThemeLine" Color="#E7ECF2"/><SolidColorBrush x:Key="ThemeBorder" Color="#DCE4ED"/><SolidColorBrush x:Key="ThemeText" Color="#182230"/><SolidColorBrush x:Key="ThemeSecondary" Color="#64748B"/><SolidColorBrush x:Key="ThemeNavText" Color="#66758A"/><SolidColorBrush x:Key="ThemeHover" Color="#F1F5F9"/><SolidColorBrush x:Key="ThemeSelection" Color="#EAF2FF"/><SolidColorBrush x:Key="ThemeSelectionText" Color="#245EC7"/><SolidColorBrush x:Key="ThemeAccent" Color="#2563EB"/><SolidColorBrush x:Key="ThemeLightText" Color="#FFFFFF"/><SolidColorBrush x:Key="ThemeSuccess" Color="#16794A"/><SolidColorBrush x:Key="ThemeWarning" Color="#9A5B00"/>
<Style TargetType="TextBlock"><Setter Property="TextWrapping" Value="Wrap"/></Style>
<Style x:Key="Heading" TargetType="TextBlock"><Setter Property="FontSize" Value="14.5"/><Setter Property="FontWeight" Value="SemiBold"/><Setter Property="Margin" Value="0,0,0,10"/><Setter Property="Foreground" Value="{DynamicResource ThemeText}"/></Style>
<Style x:Key="Hint" TargetType="TextBlock"><Setter Property="Foreground" Value="{DynamicResource ThemeSecondary}"/><Setter Property="FontSize" Value="12"/><Setter Property="Margin" Value="0,4,0,0"/></Style>
<Style x:Key="Card" TargetType="Border"><Setter Property="Background" Value="{DynamicResource ThemeSurface}"/><Setter Property="BorderBrush" Value="{DynamicResource ThemeLine}"/><Setter Property="BorderThickness" Value="1"/><Setter Property="CornerRadius" Value="10"/><Setter Property="Padding" Value="16,14"/><Setter Property="Margin" Value="0,0,0,10"/><Setter Property="SnapsToDevicePixels" Value="True"/></Style>
<Style TargetType="Button"><Setter Property="Background" Value="{DynamicResource ThemeSurface}"/><Setter Property="Foreground" Value="{DynamicResource ThemeText}"/><Setter Property="BorderBrush" Value="{DynamicResource ThemeBorder}"/><Setter Property="BorderThickness" Value="1"/><Setter Property="Padding" Value="15,8"/><Setter Property="MinHeight" Value="38"/><Setter Property="FontSize" Value="12.5"/><Setter Property="FontWeight" Value="Medium"/><Setter Property="Margin" Value="0,0,8,8"/><Setter Property="Cursor" Value="Hand"/><Setter Property="Template"><Setter.Value><ControlTemplate TargetType="Button"><Border x:Name="Surface" Background="{TemplateBinding Background}" BorderBrush="{TemplateBinding BorderBrush}" BorderThickness="{TemplateBinding BorderThickness}" Padding="{TemplateBinding Padding}" CornerRadius="8"><ContentPresenter HorizontalAlignment="Center" VerticalAlignment="Center" RecognizesAccessKey="True"/></Border><ControlTemplate.Triggers><Trigger Property="IsMouseOver" Value="True"><Setter TargetName="Surface" Property="Opacity" Value=".88"/><Setter TargetName="Surface" Property="BorderBrush" Value="{DynamicResource ThemeAccent}"/></Trigger><Trigger Property="IsPressed" Value="True"><Setter TargetName="Surface" Property="Opacity" Value=".72"/></Trigger><Trigger Property="IsKeyboardFocused" Value="True"><Setter TargetName="Surface" Property="BorderBrush" Value="{DynamicResource ThemeAccent}"/></Trigger><Trigger Property="IsEnabled" Value="False"><Setter TargetName="Surface" Property="Opacity" Value=".42"/></Trigger></ControlTemplate.Triggers></ControlTemplate></Setter.Value></Setter></Style>
<Style x:Key="Primary" TargetType="Button" BasedOn="{StaticResource {x:Type Button}}"><Setter Property="Background" Value="{DynamicResource ThemeAccent}"/><Setter Property="Foreground" Value="{DynamicResource ThemeLightText}"/><Setter Property="BorderBrush" Value="{DynamicResource ThemeAccent}"/></Style>
<Style x:Key="SectionNav" TargetType="Button" BasedOn="{StaticResource {x:Type Button}}"><Setter Property="Background" Value="{DynamicResource ThemeSurface}"/><Setter Property="Foreground" Value="{DynamicResource ThemeNavText}"/><Setter Property="BorderBrush" Value="{DynamicResource ThemeLine}"/><Setter Property="Padding" Value="13,7"/><Setter Property="MinHeight" Value="35"/><Setter Property="Margin" Value="0,0,8,6"/><Setter Property="FontSize" Value="12"/></Style><Style x:Key="SectionTab" TargetType="Button" BasedOn="{StaticResource {x:Type Button}}"><Setter Property="Background" Value="Transparent"/><Setter Property="Foreground" Value="{DynamicResource ThemeSecondary}"/><Setter Property="BorderBrush" Value="{DynamicResource ThemePage}"/><Setter Property="BorderThickness" Value="0"/><Setter Property="Padding" Value="12,10"/><Setter Property="MinHeight" Value="42"/><Setter Property="Margin" Value="0,0,14,0"/><Setter Property="FontSize" Value="13"/><Setter Property="FontWeight" Value="Normal"/><Setter Property="Template"><Setter.Value><ControlTemplate TargetType="Button"><Grid SnapsToDevicePixels="True"><Border x:Name="SectionSurface" Background="{TemplateBinding Background}" CornerRadius="5,5,0,0" Padding="{TemplateBinding Padding}"><ContentPresenter HorizontalAlignment="Center" VerticalAlignment="Center" RecognizesAccessKey="True"/></Border><Border x:Name="SectionIndicator" Width="18" Height="2" Background="{TemplateBinding BorderBrush}" CornerRadius="1" HorizontalAlignment="Center" VerticalAlignment="Bottom"/></Grid><ControlTemplate.Triggers><Trigger Property="IsMouseOver" Value="True"><Setter TargetName="SectionSurface" Property="Background" Value="{DynamicResource ThemeHover}"/></Trigger><Trigger Property="IsPressed" Value="True"><Setter TargetName="SectionSurface" Property="Opacity" Value=".76"/></Trigger><Trigger Property="IsEnabled" Value="False"><Setter TargetName="SectionSurface" Property="Opacity" Value=".45"/></Trigger><Trigger Property="Tag" Value="True"><Setter Property="Foreground" Value="{DynamicResource ThemeAccent}"/><Setter Property="FontWeight" Value="SemiBold"/><Setter TargetName="SectionIndicator" Property="Background" Value="{DynamicResource ThemeAccent}"/></Trigger></ControlTemplate.Triggers></ControlTemplate></Setter.Value></Setter></Style><Style x:Key="SettingGroup" TargetType="Border"><Setter Property="Background" Value="{DynamicResource ThemeSurface}"/><Setter Property="BorderBrush" Value="{DynamicResource ThemeLine}"/><Setter Property="BorderThickness" Value="1"/><Setter Property="CornerRadius" Value="12"/><Setter Property="Padding" Value="16,14"/><Setter Property="Margin" Value="0,0,0,14"/><Setter Property="SnapsToDevicePixels" Value="True"/></Style><Style x:Key="SettingRow" TargetType="Border"><Setter Property="Background" Value="Transparent"/><Setter Property="BorderBrush" Value="{DynamicResource ThemeLine}"/><Setter Property="BorderThickness" Value="0,0,0,1"/><Setter Property="CornerRadius" Value="0"/><Setter Property="Padding" Value="12,10"/><Setter Property="Margin" Value="0"/><Setter Property="SnapsToDevicePixels" Value="True"/><Style.Triggers><Trigger Property="IsMouseOver" Value="True"><Setter Property="Background" Value="{DynamicResource ThemeSubtle}"/><Setter Property="BorderBrush" Value="{DynamicResource ThemeBorder}"/></Trigger></Style.Triggers></Style><Style x:Key="SettingToggle" TargetType="CheckBox"><Setter Property="Cursor" Value="Hand"/><Setter Property="HorizontalAlignment" Value="Right"/><Setter Property="VerticalAlignment" Value="Center"/><Setter Property="MinWidth" Value="72"/><Setter Property="Template"><Setter.Value><ControlTemplate TargetType="CheckBox"><StackPanel Orientation="Horizontal" VerticalAlignment="Center"><TextBlock x:Name="StateLabel" Text="关" FontSize="11" Foreground="{DynamicResource ThemeSecondary}" VerticalAlignment="Center" Margin="0,0,8,0"/><Border x:Name="Track" Width="40" Height="22" CornerRadius="11" Background="#CBD5E1"><Grid><Ellipse x:Name="Thumb" Width="16" Height="16" Fill="#FFFFFF" Margin="2" HorizontalAlignment="Left" VerticalAlignment="Center"/></Grid></Border></StackPanel><ControlTemplate.Triggers><Trigger Property="IsChecked" Value="True"><Setter TargetName="StateLabel" Property="Text" Value="开"/><Setter TargetName="StateLabel" Property="Foreground" Value="{DynamicResource ThemeAccent}"/><Setter TargetName="Track" Property="Background" Value="{DynamicResource ThemeAccent}"/><Setter TargetName="Thumb" Property="HorizontalAlignment" Value="Right"/></Trigger><Trigger Property="IsEnabled" Value="False"><Setter TargetName="Track" Property="Opacity" Value=".45"/></Trigger></ControlTemplate.Triggers></ControlTemplate></Setter.Value></Setter></Style><Style x:Key="SidebarButton" TargetType="Button" BasedOn="{StaticResource {x:Type Button}}"><Setter Property="Background" Value="{DynamicResource ThemeNavBg}"/><Setter Property="Foreground" Value="{DynamicResource ThemeNavText}"/><Setter Property="BorderBrush" Value="Transparent"/><Setter Property="BorderThickness" Value="0"/><Setter Property="Padding" Value="8,7"/><Setter Property="Margin" Value="0"/><Setter Property="MinHeight" Value="38"/><Setter Property="HorizontalContentAlignment" Value="Stretch"/><Setter Property="Template"><Setter.Value><ControlTemplate TargetType="Button"><Grid SnapsToDevicePixels="True"><Border x:Name="SidebarSurface" Background="{TemplateBinding Background}" CornerRadius="7"><Grid><Grid.ColumnDefinitions><ColumnDefinition Width="3"/><ColumnDefinition Width="*"/></Grid.ColumnDefinitions><Border x:Name="SidebarIndicator" Grid.Column="0" Width="3" CornerRadius="2" Background="{DynamicResource ThemeAccent}" HorizontalAlignment="Center" VerticalAlignment="Stretch" Margin="0,7" Visibility="Collapsed"/><ContentPresenter Grid.Column="1" Margin="8,0,8,0" HorizontalAlignment="{TemplateBinding HorizontalContentAlignment}" VerticalAlignment="{TemplateBinding VerticalContentAlignment}" RecognizesAccessKey="True"/></Grid></Border></Grid><ControlTemplate.Triggers><Trigger Property="IsMouseOver" Value="True"><Setter TargetName="SidebarSurface" Property="Background" Value="{DynamicResource ThemeHover}"/></Trigger><Trigger Property="Tag" Value="True"><Setter TargetName="SidebarSurface" Property="Background" Value="{DynamicResource ThemeHover}"/><Setter TargetName="SidebarIndicator" Property="Visibility" Value="Visible"/><Setter Property="Foreground" Value="{DynamicResource ThemeText}"/></Trigger><Trigger Property="IsPressed" Value="True"><Setter TargetName="SidebarSurface" Property="Opacity" Value=".78"/></Trigger><Trigger Property="IsEnabled" Value="False"><Setter TargetName="SidebarSurface" Property="Opacity" Value=".45"/></Trigger></ControlTemplate.Triggers></ControlTemplate></Setter.Value></Setter></Style><Style x:Key="IconButton" TargetType="Button" BasedOn="{StaticResource {x:Type Button}}"><Setter Property="Width" Value="40"/><Setter Property="Height" Value="40"/><Setter Property="MinHeight" Value="40"/><Setter Property="Padding" Value="0"/><Setter Property="Margin" Value="0"/></Style>
<Style x:Key="ChromeButton" TargetType="Button" BasedOn="{StaticResource {x:Type Button}}"><Setter Property="Background" Value="Transparent"/><Setter Property="Foreground" Value="{DynamicResource ThemeText}"/><Setter Property="BorderBrush" Value="Transparent"/><Setter Property="BorderThickness" Value="0"/><Setter Property="Padding" Value="0"/><Setter Property="Margin" Value="0"/><Setter Property="MinHeight" Value="44"/><Setter Property="Width" Value="46"/><Setter Property="Height" Value="44"/><Setter Property="Template"><Setter.Value><ControlTemplate TargetType="Button"><Border x:Name="ChromeSurface" Background="{TemplateBinding Background}"><ContentPresenter HorizontalAlignment="Center" VerticalAlignment="Center"/></Border><ControlTemplate.Triggers><Trigger Property="IsMouseOver" Value="True"><Setter TargetName="ChromeSurface" Property="Background" Value="{DynamicResource ThemeHover}"/></Trigger><Trigger Property="IsPressed" Value="True"><Setter TargetName="ChromeSurface" Property="Opacity" Value=".72"/></Trigger><Trigger Property="IsEnabled" Value="False"><Setter TargetName="ChromeSurface" Property="Opacity" Value=".42"/></Trigger></ControlTemplate.Triggers></ControlTemplate></Setter.Value></Setter></Style><Style x:Key="ChromeCloseButton" TargetType="Button" BasedOn="{StaticResource ChromeButton}"><Style.Triggers><Trigger Property="IsMouseOver" Value="True"><Setter Property="Background" Value="#E81123"/><Setter Property="Foreground" Value="#FFFFFF"/></Trigger></Style.Triggers></Style><Style x:Key="ChromeSearchButton" TargetType="Button" BasedOn="{StaticResource IconButton}"><Setter Property="Width" Value="36"/><Setter Property="Height" Value="34"/><Setter Property="MinHeight" Value="34"/><Setter Property="Margin" Value="0,0,8,0"/><Setter Property="Background" Value="{DynamicResource ThemeSubtle}"/><Setter Property="BorderBrush" Value="{DynamicResource ThemeLine}"/></Style><Style TargetType="ComboBox"><Setter Property="MinWidth" Value="140"/><Setter Property="Foreground" Value="{DynamicResource ThemeText}"/><Setter Property="Background" Value="{DynamicResource ThemeSurface}"/><Setter Property="BorderBrush" Value="{DynamicResource ThemeBorder}"/><Setter Property="BorderThickness" Value="1"/><Setter Property="Height" Value="36"/><Setter Property="MinHeight" Value="36"/><Setter Property="Padding" Value="10,4"/><Setter Property="VerticalContentAlignment" Value="Center"/><Setter Property="Template"><Setter.Value><ControlTemplate TargetType="ComboBox"><Grid SnapsToDevicePixels="True"><Border x:Name="ComboSurface" Background="{TemplateBinding Background}" BorderBrush="{TemplateBinding BorderBrush}" BorderThickness="{TemplateBinding BorderThickness}" CornerRadius="8"/><ToggleButton x:Name="DropDownToggle" Focusable="False" IsChecked="{Binding IsDropDownOpen,Mode=TwoWay,RelativeSource={RelativeSource TemplatedParent}}" ClickMode="Press" Background="Transparent" BorderThickness="0"><ToggleButton.Template><ControlTemplate TargetType="ToggleButton"><Grid Background="Transparent"><Path Data="M 0 0 L 4 4 L 8 0" Stroke="{DynamicResource ThemeSecondary}" StrokeThickness="1.5" StrokeStartLineCap="Round" StrokeEndLineCap="Round" HorizontalAlignment="Right" VerticalAlignment="Center" Margin="0,0,12,0"/></Grid></ControlTemplate></ToggleButton.Template></ToggleButton><ContentPresenter x:Name="SelectionPresenter" Margin="10,0,34,0" VerticalAlignment="Center" HorizontalAlignment="Left" Content="{TemplateBinding SelectionBoxItem}" ContentTemplate="{TemplateBinding SelectionBoxItemTemplate}" ContentStringFormat="{TemplateBinding SelectionBoxItemStringFormat}" IsHitTestVisible="False"/><TextBox x:Name="PART_EditableTextBox" Visibility="Collapsed" Background="Transparent" BorderThickness="0" Margin="9,0,32,0" VerticalContentAlignment="Center" Foreground="{TemplateBinding Foreground}" Focusable="True"/><Popup x:Name="PART_Popup" Placement="Bottom" IsOpen="{TemplateBinding IsDropDownOpen}" AllowsTransparency="True" Focusable="False" PopupAnimation="Fade"><Border Background="{DynamicResource ThemeSurface}" BorderBrush="{DynamicResource ThemeBorder}" BorderThickness="1" CornerRadius="9" Padding="4" MinWidth="{Binding ActualWidth,RelativeSource={RelativeSource TemplatedParent}}"><ScrollViewer CanContentScroll="True" MaxHeight="{TemplateBinding MaxDropDownHeight}"><ItemsPresenter KeyboardNavigation.DirectionalNavigation="Contained"/></ScrollViewer></Border></Popup></Grid><ControlTemplate.Triggers><Trigger Property="IsEditable" Value="True"><Setter TargetName="SelectionPresenter" Property="Visibility" Value="Collapsed"/><Setter TargetName="PART_EditableTextBox" Property="Visibility" Value="Visible"/></Trigger><Trigger Property="IsMouseOver" Value="True"><Setter TargetName="ComboSurface" Property="BorderBrush" Value="{DynamicResource ThemeAccent}"/></Trigger><Trigger Property="IsKeyboardFocusWithin" Value="True"><Setter TargetName="ComboSurface" Property="BorderBrush" Value="{DynamicResource ThemeAccent}"/></Trigger><Trigger Property="IsEnabled" Value="False"><Setter TargetName="ComboSurface" Property="Opacity" Value=".5"/></Trigger></ControlTemplate.Triggers></ControlTemplate></Setter.Value></Setter></Style>
<Style TargetType="ComboBoxItem"><Setter Property="Background" Value="{DynamicResource ThemeSurface}"/><Setter Property="Foreground" Value="{DynamicResource ThemeText}"/><Setter Property="Padding" Value="10,7"/></Style>
<Style TargetType="TextBox"><Setter Property="Foreground" Value="{DynamicResource ThemeText}"/><Setter Property="MinHeight" Value="38"/><Setter Property="Padding" Value="10,7"/><Setter Property="Background" Value="{DynamicResource ThemeSubtle}"/><Setter Property="BorderBrush" Value="{DynamicResource ThemeBorder}"/><Setter Property="BorderThickness" Value="1"/><Setter Property="Template"><Setter.Value><ControlTemplate TargetType="TextBox"><Border x:Name="Box" Background="{TemplateBinding Background}" BorderBrush="{TemplateBinding BorderBrush}" BorderThickness="{TemplateBinding BorderThickness}" CornerRadius="8"><ScrollViewer x:Name="PART_ContentHost" Margin="1"/></Border><ControlTemplate.Triggers><Trigger Property="IsKeyboardFocused" Value="True"><Setter TargetName="Box" Property="BorderBrush" Value="{DynamicResource ThemeAccent}"/><Setter TargetName="Box" Property="Background" Value="{DynamicResource ThemeSurface}"/></Trigger><Trigger Property="IsEnabled" Value="False"><Setter TargetName="Box" Property="Opacity" Value=".55"/></Trigger></ControlTemplate.Triggers></ControlTemplate></Setter.Value></Setter></Style>
<Style x:Key="Report" TargetType="TextBox" BasedOn="{StaticResource {x:Type TextBox}}"><Setter Property="IsReadOnly" Value="True"/><Setter Property="TextWrapping" Value="Wrap"/><Setter Property="VerticalScrollBarVisibility" Value="Auto"/><Setter Property="HorizontalScrollBarVisibility" Value="Disabled"/><Setter Property="FontFamily" Value="Consolas, Microsoft YaHei UI"/><Setter Property="FontSize" Value="12"/><Setter Property="Padding" Value="13"/><Setter Property="Background" Value="{DynamicResource ThemeSubtle}"/></Style>
<Style TargetType="CheckBox"><Setter Property="Foreground" Value="{DynamicResource ThemeText}"/><Setter Property="Cursor" Value="Hand"/><Setter Property="Padding" Value="2,3"/><Setter Property="Margin" Value="0,2,8,6"/></Style>
<Style TargetType="DataGridColumnHeader"><Setter Property="Background" Value="{DynamicResource ThemeSubtle}"/><Setter Property="Foreground" Value="{DynamicResource ThemeSecondary}"/><Setter Property="FontWeight" Value="SemiBold"/><Setter Property="FontSize" Value="11.5"/><Setter Property="Padding" Value="12,9"/><Setter Property="BorderBrush" Value="{DynamicResource ThemeLine}"/><Setter Property="BorderThickness" Value="0,0,0,1"/></Style>
<Style TargetType="DataGridCell"><Setter Property="Padding" Value="10,7"/><Setter Property="BorderThickness" Value="0"/><Setter Property="Foreground" Value="{DynamicResource ThemeText}"/><Setter Property="VerticalContentAlignment" Value="Center"/></Style>
<Style TargetType="DataGridRow"><Setter Property="MinHeight" Value="38"/><Setter Property="Foreground" Value="{DynamicResource ThemeText}"/><Setter Property="BorderThickness" Value="0"/><Style.Triggers><Trigger Property="IsMouseOver" Value="True"><Setter Property="Background" Value="{DynamicResource ThemeHover}"/></Trigger><Trigger Property="IsSelected" Value="True"><Setter Property="Background" Value="{DynamicResource ThemeSelection}"/><Setter Property="Foreground" Value="{DynamicResource ThemeSelectionText}"/></Trigger></Style.Triggers></Style>
<Style TargetType="ListBox"><Setter Property="BorderBrush" Value="{DynamicResource ThemeLine}"/><Setter Property="Background" Value="{DynamicResource ThemeSurface}"/><Setter Property="Foreground" Value="{DynamicResource ThemeText}"/><Setter Property="Padding" Value="7"/></Style>
<Style TargetType="ListBoxItem"><Setter Property="Padding" Value="12,9"/><Setter Property="Margin" Value="0,0,0,5"/><Setter Property="HorizontalContentAlignment" Value="Stretch"/><Setter Property="Background" Value="{DynamicResource ThemeSubtle}"/><Setter Property="Foreground" Value="{DynamicResource ThemeText}"/><Setter Property="Template"><Setter.Value><ControlTemplate TargetType="ListBoxItem"><Border x:Name="ItemSurface" Background="{TemplateBinding Background}" CornerRadius="8" Padding="{TemplateBinding Padding}"><ContentPresenter/></Border><ControlTemplate.Triggers><Trigger Property="IsSelected" Value="True"><Setter TargetName="ItemSurface" Property="Background" Value="{DynamicResource ThemeSelection}"/><Setter Property="Foreground" Value="{DynamicResource ThemeSelectionText}"/></Trigger><Trigger Property="IsMouseOver" Value="True"><Setter TargetName="ItemSurface" Property="Background" Value="{DynamicResource ThemeHover}"/></Trigger></ControlTemplate.Triggers></ControlTemplate></Setter.Value></Setter></Style>
<Style TargetType="TabItem"><Setter Property="Foreground" Value="{DynamicResource ThemeNavText}"/><Setter Property="Background" Value="Transparent"/><Setter Property="Padding" Value="8,5"/><Setter Property="Margin" Value="0,0,0,4"/><Setter Property="MinHeight" Value="42"/><Setter Property="Cursor" Value="Hand"/><Setter Property="Template"><Setter.Value><ControlTemplate TargetType="TabItem"><Border x:Name="Nav" Background="{TemplateBinding Background}" CornerRadius="8" Padding="{TemplateBinding Padding}"><ContentPresenter ContentSource="Header" HorizontalAlignment="Stretch" VerticalAlignment="Center"/></Border><ControlTemplate.Triggers><Trigger Property="IsSelected" Value="True"><Setter TargetName="Nav" Property="Background" Value="{DynamicResource ThemeHover}"/><Setter Property="Foreground" Value="{DynamicResource ThemeText}"/><Setter Property="FontWeight" Value="SemiBold"/></Trigger><Trigger Property="IsMouseOver" Value="True"><Setter TargetName="Nav" Property="Background" Value="{DynamicResource ThemeHover}"/></Trigger></ControlTemplate.Triggers></ControlTemplate></Setter.Value></Setter></Style>
<Style TargetType="TabControl"><Setter Property="TabStripPlacement" Value="Left"/><Setter Property="Background" Value="{DynamicResource ThemePage}"/><Setter Property="BorderThickness" Value="0"/><Setter Property="Template"><Setter.Value><ControlTemplate TargetType="TabControl"><Grid Background="{DynamicResource ThemePage}"><Grid.ColumnDefinitions><ColumnDefinition Width="236"/><ColumnDefinition Width="*"/></Grid.ColumnDefinitions><Border Grid.Column="0" Background="{DynamicResource ThemeNavBg}" BorderBrush="{DynamicResource ThemeLine}" BorderThickness="0,0,1,0" Padding="12,12,12,12"><DockPanel LastChildFill="True"><StackPanel DockPanel.Dock="Bottom" Margin="4,8,4,4"><Border Height="1" Background="{DynamicResource ThemeLine}" Margin="4,0,4,12"/><Button x:Name="SidebarSettingsButton" Style="{StaticResource SidebarButton}"><StackPanel Orientation="Horizontal" VerticalAlignment="Center"><Border Width="28" Height="28" CornerRadius="7" Background="{DynamicResource ThemeSelection}" Margin="0,0,11,0"><TextBlock FontFamily="Segoe MDL2 Assets" Text="&#xE713;" FontSize="16" Foreground="{DynamicResource ThemeAccent}" HorizontalAlignment="Center" VerticalAlignment="Center"/></Border><TextBlock Text="设置" VerticalAlignment="Center" FontSize="13"/></StackPanel></Button></StackPanel><TabPanel IsItemsHost="True" KeyboardNavigation.TabIndex="1" VerticalAlignment="Top"/></DockPanel></Border><Border Grid.Column="1" Background="{DynamicResource ThemePage}"><ContentPresenter x:Name="PART_SelectedContentHost" ContentSource="SelectedContent" SnapsToDevicePixels="{TemplateBinding SnapsToDevicePixels}"/></Border></Grid></ControlTemplate></Setter.Value></Setter></Style>
<DataTemplate x:Key="ToolLabel">
<DockPanel VerticalAlignment="Center">
<TextBlock FontFamily="Segoe MDL2 Assets" Text="{Binding Tag, RelativeSource={RelativeSource AncestorType={x:Type Button}}}" FontSize="14" Margin="0,0,7,0" VerticalAlignment="Center"/>
<TextBlock Text="{Binding}" TextAlignment="Center" TextWrapping="Wrap" VerticalAlignment="Center"/>
</DockPanel>
</DataTemplate>
</Window.Resources>
<Grid><Grid.RowDefinitions><RowDefinition Height="44"/><RowDefinition Height="*"/><RowDefinition Height="32"/></Grid.RowDefinitions><Border Grid.Row="0" Background="{DynamicResource ThemeBar}" BorderBrush="{DynamicResource ThemeBarEdge}" BorderThickness="1,1,1,1"><Grid VerticalAlignment="Center"><Grid.ColumnDefinitions><ColumnDefinition Width="*"/><ColumnDefinition Width="Auto"/></Grid.ColumnDefinitions><StackPanel Orientation="Horizontal" VerticalAlignment="Center" Margin="18,0,0,0"><Border Width="28" Height="28" CornerRadius="8" Background="{DynamicResource ThemeSelection}" Margin="0,0,9,0"><Image x:Name="WindowBrandIcon" Width="26" Height="26" Stretch="Uniform"/></Border><TextBlock Text="MyRDP" FontSize="14" FontWeight="SemiBold" Foreground="{DynamicResource ThemeText}" VerticalAlignment="Center"/></StackPanel><StackPanel Grid.Column="1" Orientation="Horizontal" VerticalAlignment="Center" Margin="0,0,5,0"><Button x:Name="SearchToggle" shell:WindowChrome.IsHitTestVisibleInChrome="True" Style="{StaticResource ChromeSearchButton}" ToolTip="搜索设置（Ctrl+K）"><TextBlock FontFamily="Segoe MDL2 Assets" Text="&#xE721;" FontSize="16"/></Button><Border Width="1" Height="20" Background="{DynamicResource ThemeLine}" Margin="0,0,6,0"/><Button x:Name="WindowMinimize" shell:WindowChrome.IsHitTestVisibleInChrome="True" Style="{StaticResource ChromeButton}" ToolTip="最小化"><TextBlock FontFamily="Segoe MDL2 Assets" Text="&#xE921;" FontSize="10"/></Button><Button x:Name="WindowMaximize" shell:WindowChrome.IsHitTestVisibleInChrome="True" Style="{StaticResource ChromeButton}" ToolTip="最大化"><TextBlock x:Name="WindowMaximizeGlyph" FontFamily="Segoe MDL2 Assets" Text="&#xE922;" FontSize="10"/></Button><Button x:Name="WindowClose" shell:WindowChrome.IsHitTestVisibleInChrome="True" Style="{StaticResource ChromeCloseButton}" ToolTip="关闭"><TextBlock FontFamily="Segoe MDL2 Assets" Text="&#xE8BB;" FontSize="12"/></Button></StackPanel><TextBlock x:Name="PageTitle" Visibility="Collapsed" Text="概览"/><TextBlock x:Name="PageSubtitle" Visibility="Collapsed" Text=""/></Grid></Border><Border x:Name="SearchPanel" Grid.Row="0" Grid.RowSpan="2" HorizontalAlignment="Right" VerticalAlignment="Top" Margin="0,48,148,0" Width="420" Visibility="Collapsed" Background="{DynamicResource ThemeSurface}" BorderBrush="{DynamicResource ThemeLine}" BorderThickness="1" CornerRadius="12" Padding="16" Panel.ZIndex="100"><Border.Effect><DropShadowEffect BlurRadius="22" ShadowDepth="4" Opacity=".16" Color="#26364B"/></Border.Effect><StackPanel><TextBlock Text="搜索设置" FontSize="14" FontWeight="SemiBold" Foreground="{DynamicResource ThemeText}"/><Grid Margin="0,12,0,0"><Grid.ColumnDefinitions><ColumnDefinition Width="*"/><ColumnDefinition Width="Auto"/></Grid.ColumnDefinitions><ComboBox x:Name="GlobalSearch" IsEditable="True" IsTextSearchEnabled="True" MinWidth="250" Height="40" VerticalContentAlignment="Center" ToolTip="搜索设置项"/><Button x:Name="GlobalFind" Grid.Column="1" Content="定位" Style="{StaticResource Primary}" Margin="9,0,0,0" VerticalAlignment="Center"/></Grid><TextBlock Text="输入关键词后按 Enter 定位 · Ctrl+K 打开搜索" Style="{StaticResource Hint}" Margin="0,9,0,0"/></StackPanel></Border><TabControl x:Name="MainTabs" Grid.Row="1">
<TabItem><TabItem.Header><StackPanel Orientation="Horizontal" VerticalAlignment="Center"><Border Width="28" Height="28" CornerRadius="7" Background="{DynamicResource ThemeSelection}" Margin="0,0,11,0"><TextBlock FontFamily="Segoe MDL2 Assets" FontSize="16" Foreground="{DynamicResource ThemeAccent}" Text="&#xE80F;" HorizontalAlignment="Center" VerticalAlignment="Center"/></Border><TextBlock Text="概览" VerticalAlignment="Center" FontSize="13"/></StackPanel></TabItem.Header><ScrollViewer VerticalScrollBarVisibility="Auto" HorizontalScrollBarVisibility="Disabled"><Grid x:Name="OverviewLayout" Margin="12" HorizontalAlignment="Stretch"><Grid.RowDefinitions><RowDefinition Height="Auto"/><RowDefinition Height="Auto"/><RowDefinition Height="Auto"/><RowDefinition Height="Auto"/></Grid.RowDefinitions>
<Border Grid.Row="0" Background="{DynamicResource ThemeSelection}" BorderBrush="{DynamicResource ThemeLine}" BorderThickness="1" CornerRadius="10" Padding="16,13" Margin="0,0,0,10"><Grid><Grid.ColumnDefinitions><ColumnDefinition Width="*"/><ColumnDefinition Width="Auto"/></Grid.ColumnDefinitions><StackPanel VerticalAlignment="Center" Margin="0,0,12,0"><TextBlock Text="本机运行状态" FontSize="12" FontWeight="Medium" Foreground="{DynamicResource ThemeSelectionText}"/><TextBlock x:Name="OverviewHealth" Text="尚未检测" FontSize="18" FontWeight="SemiBold" Margin="0,3,0,0"/><TextBlock x:Name="HealthTime" Style="{StaticResource Hint}" Text="点击重新检测，分析本机 RDP 状态。" Margin="0,4,0,0" TextWrapping="Wrap"/></StackPanel><Button x:Name="HealthRefresh" Grid.Column="1" Content="重新检测" Style="{StaticResource Primary}" VerticalAlignment="Center" Margin="0"/></Grid></Border>
<Grid Grid.Row="1" Margin="0,0,0,12"><Grid.ColumnDefinitions><ColumnDefinition Width="*"/><ColumnDefinition Width="9"/><ColumnDefinition Width="*"/><ColumnDefinition Width="9"/><ColumnDefinition Width="*"/></Grid.ColumnDefinitions>
<Border Grid.Column="0" Style="{StaticResource Card}" Padding="13,12" Margin="0"><Grid><Grid.ColumnDefinitions><ColumnDefinition Width="38"/><ColumnDefinition Width="*"/></Grid.ColumnDefinitions><Border Width="32" Height="32" Background="{DynamicResource ThemeSelection}" CornerRadius="9" VerticalAlignment="Center"><TextBlock FontFamily="Segoe MDL2 Assets" Text="&#xE7F4;" FontSize="16" Foreground="{DynamicResource ThemeAccent}" HorizontalAlignment="Center" VerticalAlignment="Center"/></Border><StackPanel Grid.Column="1" VerticalAlignment="Center"><TextBlock Text="远程桌面服务" FontSize="12" Foreground="{DynamicResource ThemeSecondary}"/><TextBlock x:Name="OverviewRdpMetric" Text="—" FontSize="20" FontWeight="SemiBold" Margin="0,2,0,0"/></StackPanel></Grid></Border>
<Border Grid.Column="2" Style="{StaticResource Card}" Padding="13,12" Margin="0"><Grid><Grid.ColumnDefinitions><ColumnDefinition Width="38"/><ColumnDefinition Width="*"/></Grid.ColumnDefinitions><Border Width="32" Height="32" Background="{DynamicResource ThemeSelection}" CornerRadius="9" VerticalAlignment="Center"><TextBlock FontFamily="Segoe MDL2 Assets" Text="&#xE968;" FontSize="16" Foreground="{DynamicResource ThemeAccent}" HorizontalAlignment="Center" VerticalAlignment="Center"/></Border><StackPanel Grid.Column="1" VerticalAlignment="Center"><TextBlock Text="TCP 监听端点" FontSize="12" Foreground="{DynamicResource ThemeSecondary}"/><TextBlock x:Name="OverviewTcpMetric" Text="—" FontSize="20" FontWeight="SemiBold" Margin="0,2,0,0"/></StackPanel></Grid></Border>
<Border Grid.Column="4" Style="{StaticResource Card}" Padding="13,12" Margin="0"><Grid><Grid.ColumnDefinitions><ColumnDefinition Width="38"/><ColumnDefinition Width="*"/></Grid.ColumnDefinitions><Border Width="32" Height="32" Background="{DynamicResource ThemeSelection}" CornerRadius="9" VerticalAlignment="Center"><TextBlock FontFamily="Segoe MDL2 Assets" Text="&#xE839;" FontSize="16" Foreground="{DynamicResource ThemeAccent}" HorizontalAlignment="Center" VerticalAlignment="Center"/></Border><StackPanel Grid.Column="1" VerticalAlignment="Center"><TextBlock Text="UDP 绑定端点" FontSize="12" Foreground="{DynamicResource ThemeSecondary}"/><TextBlock x:Name="OverviewUdpMetric" Text="—" FontSize="20" FontWeight="SemiBold" Margin="0,2,0,0"/></StackPanel></Grid></Border>
</Grid>
<Border x:Name="OverviewConfigModule" Grid.Row="2" Style="{StaticResource Card}" Padding="14,13" Margin="0,0,0,12"><StackPanel><Grid Margin="0,0,0,11"><Grid.ColumnDefinitions><ColumnDefinition Width="*"/><ColumnDefinition Width="Auto"/></Grid.ColumnDefinitions><StackPanel VerticalAlignment="Center"><TextBlock Text="当前配置" FontSize="16" FontWeight="SemiBold"/><TextBlock Text="本机正在使用的远程桌面与图形策略" FontSize="11" Foreground="{DynamicResource ThemeSecondary}" Margin="0,3,0,0"/></StackPanel><WrapPanel Grid.Column="1" VerticalAlignment="Center"><Button x:Name="OverviewToggle" Content="原始数据" Style="{StaticResource SectionNav}" Padding="9,5" MinHeight="30" Margin="0,0,5,0"/><Button x:Name="OverviewExport" Content="导出" Style="{StaticResource SectionNav}" Padding="9,5" MinHeight="30" Margin="0"/></WrapPanel></Grid>
<StackPanel x:Name="OverviewDetails">
<Grid x:Name="OverviewConfigGrid"><Grid.ColumnDefinitions><ColumnDefinition Width="*"/><ColumnDefinition Width="12"/><ColumnDefinition Width="*"/></Grid.ColumnDefinitions>
<StackPanel Grid.Column="0">
<Border Background="{DynamicResource ThemeSubtle}" CornerRadius="9" Padding="13,11" Margin="0,0,0,10"><StackPanel><TextBlock Text="远程桌面与连接" FontSize="12" FontWeight="SemiBold" Foreground="{DynamicResource ThemeAccent}" Margin="0,0,0,6"/><StackPanel x:Name="OverviewConnectionRows"/></StackPanel></Border>
<Border Background="{DynamicResource ThemeSubtle}" CornerRadius="9" Padding="13,11" Margin="0"><StackPanel><TextBlock Text="安全与会话" FontSize="12" FontWeight="SemiBold" Foreground="{DynamicResource ThemeAccent}" Margin="0,0,0,6"/><StackPanel x:Name="OverviewSecurityRows"/></StackPanel></Border>
</StackPanel>
<StackPanel Grid.Column="2">
<Border Background="{DynamicResource ThemeSubtle}" CornerRadius="9" Padding="13,11" Margin="0,0,0,10"><StackPanel><TextBlock Text="图形与显示" FontSize="12" FontWeight="SemiBold" Foreground="{DynamicResource ThemeAccent}" Margin="0,0,0,6"/><StackPanel x:Name="OverviewGraphicsRows"/></StackPanel></Border>
<Border Background="{DynamicResource ThemeSubtle}" CornerRadius="9" Padding="13,11" Margin="0"><StackPanel><TextBlock Text="设备与资源重定向" FontSize="12" FontWeight="SemiBold" Foreground="{DynamicResource ThemeAccent}" Margin="0,0,0,6"/><StackPanel x:Name="OverviewResourcesRows"/></StackPanel></Border>
</StackPanel>
</Grid>
</StackPanel>
<TextBox x:Name="OverviewSummary" Style="{StaticResource Report}" Height="230" Visibility="Collapsed" Margin="0,8,0,0"/>
<Grid Margin="0,9,0,0"><Grid.ColumnDefinitions><ColumnDefinition Width="*"/></Grid.ColumnDefinitions><TextBlock x:Name="OverviewChecked" Foreground="{DynamicResource ThemeSecondary}" FontSize="11" VerticalAlignment="Center" TextWrapping="Wrap"/></Grid>
</StackPanel></Border>
<Border x:Name="OverviewHealthModule" Grid.Row="3" Style="{StaticResource Card}" Padding="14,13" Margin="0"><StackPanel><Grid Margin="0,0,0,11"><Grid.ColumnDefinitions><ColumnDefinition Width="*"/><ColumnDefinition Width="Auto"/></Grid.ColumnDefinitions><StackPanel VerticalAlignment="Center"><TextBlock Text="环境检查" FontSize="16" FontWeight="SemiBold"/><TextBlock Text="检查服务、端口、安全策略与图形配置；不代表公网端到端连通性。" FontSize="11" Foreground="{DynamicResource ThemeSecondary}" Margin="0,3,0,0" TextWrapping="Wrap"/></StackPanel><WrapPanel Grid.Column="1" VerticalAlignment="Center"><Button x:Name="HealthLocate" Content="定位设置" Style="{StaticResource SectionNav}" Padding="9,5" MinHeight="30" Margin="0,0,5,0"/><Button x:Name="HealthPreset" Content="图形设置" Style="{StaticResource SectionNav}" Padding="9,5" MinHeight="30" Margin="0"/></WrapPanel></Grid>
<Border x:Name="HealthEmptyState" Background="{DynamicResource ThemeSubtle}" CornerRadius="9" Padding="15,14"><Grid><Grid.ColumnDefinitions><ColumnDefinition Width="42"/><ColumnDefinition Width="*"/></Grid.ColumnDefinitions><Border Width="34" Height="34" Background="{DynamicResource ThemeSelection}" CornerRadius="9" VerticalAlignment="Center"><TextBlock FontFamily="Segoe MDL2 Assets" Text="&#xE9D9;" FontSize="16" Foreground="{DynamicResource ThemeAccent}" HorizontalAlignment="Center" VerticalAlignment="Center"/></Border><StackPanel Grid.Column="1" VerticalAlignment="Center"><TextBlock Text="尚未执行环境检查" FontSize="13" FontWeight="SemiBold"/><TextBlock Text="点击页面上方「重新检测」，查看本机 RDP 服务、TCP / UDP 监听、图形策略与安全设置。" FontSize="12" Foreground="{DynamicResource ThemeSecondary}" Margin="0,4,0,0" TextWrapping="Wrap"/></StackPanel></Grid></Border>
<StackPanel x:Name="HealthResultsPanel" Visibility="Collapsed"><Grid Margin="0,0,0,10"><Grid.ColumnDefinitions><ColumnDefinition Width="*"/><ColumnDefinition Width="8"/><ColumnDefinition Width="*"/><ColumnDefinition Width="8"/><ColumnDefinition Width="*"/></Grid.ColumnDefinitions><Border Grid.Column="0" Background="{DynamicResource ThemeSubtle}" CornerRadius="8" Padding="11,9"><StackPanel><TextBlock Text="正常" FontSize="11" Foreground="{DynamicResource ThemeSecondary}"/><TextBlock x:Name="HealthOK" Text="—" FontSize="20" FontWeight="SemiBold" Foreground="{DynamicResource ThemeSuccess}" Margin="0,2,0,0"/></StackPanel></Border><Border Grid.Column="2" Background="{DynamicResource ThemeSubtle}" CornerRadius="8" Padding="11,9"><StackPanel><TextBlock Text="建议检查" FontSize="11" Foreground="{DynamicResource ThemeSecondary}"/><TextBlock x:Name="HealthWarn" Text="—" FontSize="20" FontWeight="SemiBold" Foreground="{DynamicResource ThemeWarning}" Margin="0,2,0,0"/></StackPanel></Border><Border Grid.Column="4" Background="{DynamicResource ThemeSubtle}" CornerRadius="8" Padding="11,9"><StackPanel><TextBlock Text="未确认" FontSize="11" Foreground="{DynamicResource ThemeSecondary}"/><TextBlock x:Name="HealthUnknown" Text="—" FontSize="20" FontWeight="SemiBold" Foreground="{DynamicResource ThemeSecondary}" Margin="0,2,0,0"/></StackPanel></Border></Grid><ListBox x:Name="HealthGrid" BorderThickness="0" Background="Transparent" Padding="0" ScrollViewer.VerticalScrollBarVisibility="Disabled" ScrollViewer.HorizontalScrollBarVisibility="Disabled" ScrollViewer.CanContentScroll="False" SelectionMode="Single">
<ListBox.ItemsPanel><ItemsPanelTemplate><StackPanel/></ItemsPanelTemplate></ListBox.ItemsPanel>
<ListBox.ItemContainerStyle><Style TargetType="ListBoxItem"><Setter Property="HorizontalContentAlignment" Value="Stretch"/><Setter Property="Padding" Value="9,8"/><Setter Property="Margin" Value="0"/><Setter Property="Background" Value="Transparent"/><Setter Property="Template"><Setter.Value><ControlTemplate TargetType="ListBoxItem"><Border x:Name="HealthRowSurface" Background="{TemplateBinding Background}" CornerRadius="6" BorderBrush="{DynamicResource ThemeLine}" BorderThickness="0,0,0,1" Padding="{TemplateBinding Padding}"><ContentPresenter HorizontalAlignment="Stretch" VerticalAlignment="Center"/></Border><ControlTemplate.Triggers><Trigger Property="IsMouseOver" Value="True"><Setter TargetName="HealthRowSurface" Property="Background" Value="{DynamicResource ThemeHover}"/></Trigger><Trigger Property="IsSelected" Value="True"><Setter TargetName="HealthRowSurface" Property="Background" Value="{DynamicResource ThemeSelection}"/></Trigger><Trigger Property="IsKeyboardFocused" Value="True"><Setter TargetName="HealthRowSurface" Property="BorderBrush" Value="{DynamicResource ThemeAccent}"/></Trigger></ControlTemplate.Triggers></ControlTemplate></Setter.Value></Setter></Style></ListBox.ItemContainerStyle>
<ListBox.ItemTemplate><DataTemplate><Grid><Grid.ColumnDefinitions><ColumnDefinition Width="27"/><ColumnDefinition Width="*"/></Grid.ColumnDefinitions><TextBlock x:Name="HealthGlyph" Text="?" FontSize="15" FontWeight="SemiBold" Foreground="{DynamicResource ThemeSecondary}" HorizontalAlignment="Center" VerticalAlignment="Top" Margin="0,1,5,0"/><StackPanel Grid.Column="1"><Grid><Grid.ColumnDefinitions><ColumnDefinition Width="*"/><ColumnDefinition Width="Auto"/></Grid.ColumnDefinitions><TextBlock Text="{Binding Title}" FontSize="13" FontWeight="SemiBold" Margin="0,0,10,0" Foreground="{DynamicResource ThemeText}" TextWrapping="Wrap"/><TextBlock x:Name="HealthStateLabel" Grid.Column="1" Text="{Binding State}" FontSize="11" Foreground="{DynamicResource ThemeSecondary}" VerticalAlignment="Center"/></Grid><TextBlock Text="{Binding Advice}" FontSize="12" Foreground="{DynamicResource ThemeSecondary}" TextWrapping="Wrap" Margin="0,4,0,0"/></StackPanel></Grid><DataTemplate.Triggers><DataTrigger Binding="{Binding State}" Value="正常"><Setter TargetName="HealthGlyph" Property="Text" Value="✓"/><Setter TargetName="HealthGlyph" Property="Foreground" Value="{DynamicResource ThemeSuccess}"/><Setter TargetName="HealthStateLabel" Property="Foreground" Value="{DynamicResource ThemeSuccess}"/></DataTrigger><DataTrigger Binding="{Binding State}" Value="建议检查"><Setter TargetName="HealthGlyph" Property="Text" Value="!"/><Setter TargetName="HealthGlyph" Property="Foreground" Value="{DynamicResource ThemeWarning}"/><Setter TargetName="HealthStateLabel" Property="Foreground" Value="{DynamicResource ThemeWarning}"/></DataTrigger></DataTemplate.Triggers></DataTemplate></ListBox.ItemTemplate>
</ListBox></StackPanel>
</StackPanel></Border>
</Grid></ScrollViewer></TabItem><TabItem><TabItem.Header><StackPanel Orientation="Horizontal" VerticalAlignment="Center"><Border Width="28" Height="28" CornerRadius="7" Background="{DynamicResource ThemeSelection}" Margin="0,0,11,0"><TextBlock FontFamily="Segoe MDL2 Assets" FontSize="16" Foreground="{DynamicResource ThemeAccent}" Text="&#xE7F4;" HorizontalAlignment="Center" VerticalAlignment="Center"/></Border><TextBlock Text="被控端" VerticalAlignment="Center" FontSize="13"/></StackPanel></TabItem.Header><DockPanel Margin="16,12,16,8" MaxWidth="1280" LastChildFill="True"><Border DockPanel.Dock="Top" Background="Transparent" BorderBrush="{DynamicResource ThemeLine}" BorderThickness="0,0,0,1" CornerRadius="0" Padding="0" Margin="0,0,0,10"><WrapPanel Margin="0"><Button x:Name="HostNavGraphics" Content="图形性能" Style="{StaticResource SectionTab}" Margin="0,0,14,0"/><Button x:Name="HostNavConnection" Content="连接网络" Style="{StaticResource SectionTab}" Margin="0,0,14,0"/><Button x:Name="HostNavSession" Content="会话管理" Style="{StaticResource SectionTab}" Margin="0,0,14,0"/><Button x:Name="HostNavResources" Content="资源重定向" Style="{StaticResource SectionTab}" Margin="0,0,14,0"/><Button x:Name="HostNavSecurity" Content="安全设置" Style="{StaticResource SectionTab}" Margin="0,0,14,0"/><Button x:Name="HostNavPower" Content="电源管理" Style="{StaticResource SectionTab}" Margin="0,0,14,0"/><Button x:Name="HostNavCheck" Content="本机检查" Style="{StaticResource SectionTab}" Margin="0,0,14,0"/></WrapPanel></Border><ScrollViewer x:Name="HostScroll" VerticalScrollBarVisibility="Auto" HorizontalScrollBarVisibility="Disabled" Padding="0,0,14,0"><StackPanel><StackPanel x:Name="HostSectionGraphics" Visibility="Visible"><Border x:Name="GraphicsModule" Style="{StaticResource Card}" Padding="14,12"><StackPanel><DockPanel Margin="0,0,0,10"><Border CornerRadius="8" Width="28" Height="28" Background="{DynamicResource ThemeSelection}" Margin="0,0,9,0"><TextBlock FontFamily="Segoe MDL2 Assets" Text="&#xE7F8;" FontSize="15" Foreground="{DynamicResource ThemeAccent}" HorizontalAlignment="Center" VerticalAlignment="Center"/></Border><TextBlock Style="{StaticResource Heading}" Text="图形性能" VerticalAlignment="Center" Margin="0"/></DockPanel><TextBlock Style="{StaticResource Hint}" TextWrapping="Wrap" Text="集中管理优化方案、GPU 渲染、硬件编码、帧率与兼容性策略。" Margin="0,0,0,12"/>
<StackPanel><TextBlock Text="优化方案" FontSize="14" FontWeight="SemiBold"/><TextBlock Style="{StaticResource Hint}" TextWrapping="Wrap" Text="按使用环境选择预设；应用前可先检查参数。" Margin="0,3,0,0"/><UniformGrid Columns="3" Margin="-4,8,-4,0">
<Button x:Name="Preset60" Content="局域网高性能 · 60 FPS" Tag="&#xE968;" ContentTemplate="{StaticResource ToolLabel}" HorizontalAlignment="Stretch" Padding="5,7" Margin="4,4"/>
<Button x:Name="Preset120" Content="高帧率 · 实验" Tag="&#xE945;" ContentTemplate="{StaticResource ToolLabel}" HorizontalAlignment="Stretch" Padding="5,7" Margin="4,4"/>
<Button x:Name="PresetQuality" Content="高画质 · 30 FPS" Tag="&#xE91B;" ContentTemplate="{StaticResource ToolLabel}" HorizontalAlignment="Stretch" Padding="5,7" Margin="4,4"/>
<Button x:Name="PresetLow" Content="低带宽 · 30 FPS" Tag="&#xE701;" ContentTemplate="{StaticResource ToolLabel}" HorizontalAlignment="Stretch" Padding="5,7" Margin="4,4"/>
<Button x:Name="PresetTail" Content="远程办公 · 60 FPS" Tag="&#xE821;" ContentTemplate="{StaticResource ToolLabel}" HorizontalAlignment="Stretch" Padding="5,7" Margin="4,4"/>
<Button x:Name="Defaults" Content="系统默认" Tag="&#xE777;" ContentTemplate="{StaticResource ToolLabel}" HorizontalAlignment="Stretch" Padding="5,7" Margin="4,4"/></UniformGrid></StackPanel>
<Border Height="1" Background="{DynamicResource ThemeLine}" Margin="0,8,0,10"/>
<StackPanel><DockPanel Margin="0,0,0,5">
<Button x:Name="ChromaTest" DockPanel.Dock="Right" Content="色彩测试图" MinHeight="32" Padding="12,5" Margin="0"/>
<TextBlock Text="图形与编码" FontSize="14" FontWeight="SemiBold" VerticalAlignment="Center"/></DockPanel>
<Border x:Name="ChromaPattern" Visibility="Collapsed" Background="{DynamicResource ThemeSubtle}" Padding="14,12" CornerRadius="9" Margin="0,4,0,8" UseLayoutRounding="True" SnapsToDevicePixels="True">
<StackPanel><TextBlock FontWeight="SemiBold" Text="色彩细节对照 · 请在远程桌面按原始大小查看"/>
<TextBlock Style="{StaticResource Hint}" TextWrapping="Wrap" Text="上半部为 1 像素细线，下半部为 4 像素粗线。每组左侧是竖线，右侧是横线。"/>
<UniformGrid Columns="3" Margin="0,12,0,6">
<StackPanel><Image x:Name="ChromaRef" Stretch="Fill" RenderOptions.BitmapScalingMode="NearestNeighbor" SnapsToDevicePixels="True" HorizontalAlignment="Center"/><TextBlock Text="黑白基准" TextAlignment="Center" Margin="0,6,0,0"/></StackPanel><StackPanel><Image x:Name="ChromaRed" Stretch="Fill" RenderOptions.BitmapScalingMode="NearestNeighbor" SnapsToDevicePixels="True" HorizontalAlignment="Center"/><TextBlock Text="红绿对照" TextAlignment="Center" Margin="0,6,0,0"/></StackPanel><StackPanel><Image x:Name="ChromaBlue" Stretch="Fill" RenderOptions.BitmapScalingMode="NearestNeighbor" SnapsToDevicePixels="True" HorizontalAlignment="Center"/><TextBlock Text="蓝绿对照" TextAlignment="Center" Margin="0,6,0,0"/></StackPanel>
</UniformGrid>
<TextBlock Style="{StaticResource Hint}" TextWrapping="Wrap" Text="黑白细线也模糊时，先检查缩放。若黑白清晰，彩色细线却混成色块，说明色彩细节可能丢失。测试图仅供观察，不能证明编码模式。"/>
</StackPanel></Border>
<Border BorderBrush="{DynamicResource ThemeLine}" BorderThickness="0,0,0,1" Padding="4,8"><Grid MinHeight="52"><Grid.ColumnDefinitions><ColumnDefinition Width="48"/><ColumnDefinition Width="*"/><ColumnDefinition Width="190"/></Grid.ColumnDefinitions><Border Grid.Column="0" Width="32" Height="32" CornerRadius="9" Background="{DynamicResource ThemeSubtle}" VerticalAlignment="Center" Margin="0,0,14,0"><TextBlock FontFamily="Segoe MDL2 Assets" FontSize="15" Foreground="{DynamicResource ThemeSecondary}" Text="&#xE7F4;" HorizontalAlignment="Center" VerticalAlignment="Center"/></Border><StackPanel Grid.Column="1" VerticalAlignment="Center" Margin="0,0,12,0"><TextBlock Text="GPU 硬件渲染" FontWeight="Medium"/><TextBlock Style="{StaticResource Hint}" TextWrapping="Wrap" Text="控制远程桌面图形处理所使用的 GPU 策略。"/></StackPanel><ComboBox x:Name="Gpu" Grid.Column="2" MinWidth="140" Width="180" HorizontalAlignment="Right" VerticalAlignment="Center"/></Grid></Border><Border BorderBrush="{DynamicResource ThemeLine}" BorderThickness="0,0,0,1" Padding="4,8"><Grid MinHeight="52"><Grid.ColumnDefinitions><ColumnDefinition Width="48"/><ColumnDefinition Width="*"/><ColumnDefinition Width="190"/></Grid.ColumnDefinitions><Border Grid.Column="0" Width="32" Height="32" CornerRadius="9" Background="{DynamicResource ThemeSubtle}" VerticalAlignment="Center" Margin="0,0,14,0"><TextBlock FontFamily="Segoe MDL2 Assets" FontSize="15" Foreground="{DynamicResource ThemeSecondary}" Text="&#xE714;" HorizontalAlignment="Center" VerticalAlignment="Center"/></Border><StackPanel Grid.Column="1" VerticalAlignment="Center" Margin="0,0,12,0"><TextBlock Text="H.264 硬件编码" FontWeight="Medium"/><TextBlock Style="{StaticResource Hint}" TextWrapping="Wrap" Text="优先使用系统和显卡支持的硬件编码能力。"/></StackPanel><ComboBox x:Name="Encode" Grid.Column="2" MinWidth="140" Width="180" HorizontalAlignment="Right" VerticalAlignment="Center"/></Grid></Border><Border BorderBrush="{DynamicResource ThemeLine}" BorderThickness="0,0,0,1" Padding="4,8"><Grid MinHeight="52"><Grid.ColumnDefinitions><ColumnDefinition Width="48"/><ColumnDefinition Width="*"/><ColumnDefinition Width="190"/></Grid.ColumnDefinitions><Border Grid.Column="0" Width="32" Height="32" CornerRadius="9" Background="{DynamicResource ThemeSubtle}" VerticalAlignment="Center" Margin="0,0,14,0"><TextBlock FontFamily="Segoe MDL2 Assets" FontSize="15" Foreground="{DynamicResource ThemeSecondary}" Text="&#xE91B;" HorizontalAlignment="Center" VerticalAlignment="Center"/></Border><StackPanel Grid.Column="1" VerticalAlignment="Center" Margin="0,0,12,0"><TextBlock Text="AVC444 优先" FontWeight="Medium"/><TextBlock Style="{StaticResource Hint}" TextWrapping="Wrap" Text="仅设置优先级。OSD 色彩取自初始协商，无法代表每一帧。"/></StackPanel><ComboBox x:Name="Chroma" Grid.Column="2" MinWidth="140" Width="180" HorizontalAlignment="Right" VerticalAlignment="Center"/></Grid></Border><Border BorderBrush="{DynamicResource ThemeLine}" BorderThickness="0,0,0,1" Padding="4,8"><Grid MinHeight="52"><Grid.ColumnDefinitions><ColumnDefinition Width="48"/><ColumnDefinition Width="*"/><ColumnDefinition Width="190"/></Grid.ColumnDefinitions><Border Grid.Column="0" Width="32" Height="32" CornerRadius="9" Background="{DynamicResource ThemeSubtle}" VerticalAlignment="Center" Margin="0,0,14,0"><TextBlock FontFamily="Segoe MDL2 Assets" FontSize="15" Foreground="{DynamicResource ThemeSecondary}" Text="&#xE8A5;" HorizontalAlignment="Center" VerticalAlignment="Center"/></Border><StackPanel Grid.Column="1" VerticalAlignment="Center" Margin="0,0,12,0"><TextBlock Text="WDDM 图形驱动" FontWeight="Medium"/><TextBlock Style="{StaticResource Hint}" TextWrapping="Wrap" Text="控制远程桌面会话使用的 Windows 图形驱动模型。"/></StackPanel><ComboBox x:Name="Wddm" Grid.Column="2" MinWidth="140" Width="180" HorizontalAlignment="Right" VerticalAlignment="Center"/></Grid></Border><Border BorderBrush="{DynamicResource ThemeLine}" BorderThickness="0" Padding="4,8"><Grid MinHeight="52"><Grid.ColumnDefinitions><ColumnDefinition Width="48"/><ColumnDefinition Width="*"/><ColumnDefinition Width="190"/></Grid.ColumnDefinitions><Border Grid.Column="0" Width="32" Height="32" CornerRadius="9" Background="{DynamicResource ThemeSubtle}" VerticalAlignment="Center" Margin="0,0,14,0"><TextBlock FontFamily="Segoe MDL2 Assets" FontSize="15" Foreground="{DynamicResource ThemeSecondary}" Text="&#xE9D9;" HorizontalAlignment="Center" VerticalAlignment="Center"/></Border><StackPanel Grid.Column="1" VerticalAlignment="Center" Margin="0,0,12,0"><TextBlock Text="帧率参数" FontWeight="Medium"/><TextBlock Style="{StaticResource Hint}" TextWrapping="Wrap" Text="控制远程桌面帧率策略；90 FPS 及以上为实验值。"/></StackPanel><ComboBox x:Name="Frame" Grid.Column="2" MinWidth="140" Width="180" HorizontalAlignment="Right" VerticalAlignment="Center"/></Grid></Border><WrapPanel HorizontalAlignment="Right" Margin="0,10,0,0"><Button x:Name="ReloadHost" Content="重新读取" Margin="0,0,8,0"/><Button x:Name="ApplyHost" Content="应用基础设置" Style="{StaticResource Primary}" Margin="0,0,0,8"/></WrapPanel></StackPanel>
<Border Height="1" Background="{DynamicResource ThemeLine}" Margin="0,8,0,10"/>
<StackPanel><TextBlock Text="高级图形策略" FontSize="14" FontWeight="SemiBold" Margin="0,0,0,4"/><TextBlock Style="{StaticResource Hint}" TextWrapping="Wrap" Text="用于调整传统图形兼容性、压缩与显示能力限制。"/><Border BorderBrush="{DynamicResource ThemeLine}" BorderThickness="0,0,0,1" Padding="4,8"><Grid MinHeight="52"><Grid.ColumnDefinitions><ColumnDefinition Width="48"/><ColumnDefinition Width="*"/><ColumnDefinition Width="190"/></Grid.ColumnDefinitions><Border Grid.Column="0" Width="32" Height="32" CornerRadius="9" Background="{DynamicResource ThemeSubtle}" VerticalAlignment="Center" Margin="0,0,14,0"><TextBlock FontFamily="Segoe MDL2 Assets" FontSize="15" Foreground="{DynamicResource ThemeSecondary}" Text="&#xE8D8;" HorizontalAlignment="Center" VerticalAlignment="Center"/></Border><StackPanel Grid.Column="1" VerticalAlignment="Center" Margin="0,0,12,0"><TextBlock Text="数据压缩策略" FontWeight="Medium"/><TextBlock Style="{StaticResource Hint}" TextWrapping="Wrap" Text="部分图形数据仍可能压缩"/></StackPanel><ComboBox x:Name="Compression" Grid.Column="2" MinWidth="140" Width="180" HorizontalAlignment="Right" VerticalAlignment="Center"/></Grid></Border><Border BorderBrush="{DynamicResource ThemeLine}" BorderThickness="0,0,0,1" Padding="4,8"><Grid MinHeight="52"><Grid.ColumnDefinitions><ColumnDefinition Width="48"/><ColumnDefinition Width="*"/><ColumnDefinition Width="190"/></Grid.ColumnDefinitions><Border Grid.Column="0" Width="32" Height="32" CornerRadius="9" Background="{DynamicResource ThemeSubtle}" VerticalAlignment="Center" Margin="0,0,14,0"><TextBlock FontFamily="Segoe MDL2 Assets" FontSize="15" Foreground="{DynamicResource ThemeSecondary}" Text="&#xE9CE;" HorizontalAlignment="Center" VerticalAlignment="Center"/></Border><StackPanel Grid.Column="1" VerticalAlignment="Center" Margin="0,0,12,0"><TextBlock Text="自适应图形质量" FontWeight="Medium"/><TextBlock Style="{StaticResource Hint}" TextWrapping="Wrap" Text="RemoteFX 兼容策略，不保证 AVC444 生效"/></StackPanel><ComboBox x:Name="ImageQuality" Grid.Column="2" MinWidth="140" Width="180" HorizontalAlignment="Right" VerticalAlignment="Center"/></Grid></Border><Border BorderBrush="{DynamicResource ThemeLine}" BorderThickness="0,0,0,1" Padding="4,8"><Grid MinHeight="52"><Grid.ColumnDefinitions><ColumnDefinition Width="48"/><ColumnDefinition Width="*"/><ColumnDefinition Width="190"/></Grid.ColumnDefinitions><Border Grid.Column="0" Width="32" Height="32" CornerRadius="9" Background="{DynamicResource ThemeSubtle}" VerticalAlignment="Center" Margin="0,0,14,0"><TextBlock FontFamily="Segoe MDL2 Assets" FontSize="15" Foreground="{DynamicResource ThemeSecondary}" Text="&#xE8A7;" HorizontalAlignment="Center" VerticalAlignment="Center"/></Border><StackPanel Grid.Column="1" VerticalAlignment="Center" Margin="0,0,12,0"><TextBlock Text="图形体验" FontWeight="Medium"/><TextBlock Style="{StaticResource Hint}" TextWrapping="Wrap" Text="传统 RemoteFX 策略"/></StackPanel><ComboBox x:Name="VisualExperience" Grid.Column="2" MinWidth="140" Width="180" HorizontalAlignment="Right" VerticalAlignment="Center"/></Grid></Border><Border BorderBrush="{DynamicResource ThemeLine}" BorderThickness="0,0,0,1" Padding="4,8"><Grid MinHeight="52"><Grid.ColumnDefinitions><ColumnDefinition Width="48"/><ColumnDefinition Width="*"/><ColumnDefinition Width="190"/></Grid.ColumnDefinitions><Border Grid.Column="0" Width="32" Height="32" CornerRadius="9" Background="{DynamicResource ThemeSubtle}" VerticalAlignment="Center" Margin="0,0,14,0"><TextBlock FontFamily="Segoe MDL2 Assets" FontSize="15" Foreground="{DynamicResource ThemeSecondary}" Text="&#xE91B;" HorizontalAlignment="Center" VerticalAlignment="Center"/></Border><StackPanel Grid.Column="1" VerticalAlignment="Center" Margin="0,0,12,0"><TextBlock Text="最大色深" FontWeight="Medium"/><TextBlock Style="{StaticResource Hint}" TextWrapping="Wrap" Text="传统客户端策略，现代 RDP 可能忽略"/></StackPanel><ComboBox x:Name="ColorLimit" Grid.Column="2" MinWidth="140" Width="180" HorizontalAlignment="Right" VerticalAlignment="Center"/></Grid></Border><Border BorderBrush="{DynamicResource ThemeLine}" BorderThickness="0,0,0,1" Padding="4,8"><Grid MinHeight="52"><Grid.ColumnDefinitions><ColumnDefinition Width="48"/><ColumnDefinition Width="*"/><ColumnDefinition Width="190"/></Grid.ColumnDefinitions><Border Grid.Column="0" Width="32" Height="32" CornerRadius="9" Background="{DynamicResource ThemeSubtle}" VerticalAlignment="Center" Margin="0,0,14,0"><TextBlock FontFamily="Segoe MDL2 Assets" FontSize="15" Foreground="{DynamicResource ThemeSecondary}" Text="&#xE8B7;" HorizontalAlignment="Center" VerticalAlignment="Center"/></Border><StackPanel Grid.Column="1" VerticalAlignment="Center" Margin="0,0,12,0"><TextBlock Text="最大显示器数量" FontWeight="Medium"/></StackPanel><ComboBox x:Name="MonitorLimit" Grid.Column="2" MinWidth="140" Width="180" HorizontalAlignment="Right" VerticalAlignment="Center"/></Grid></Border><Border BorderBrush="{DynamicResource ThemeLine}" BorderThickness="0" Padding="4,8"><Grid MinHeight="52"><Grid.ColumnDefinitions><ColumnDefinition Width="48"/><ColumnDefinition Width="*"/><ColumnDefinition Width="190"/></Grid.ColumnDefinitions><Border Grid.Column="0" Width="32" Height="32" CornerRadius="9" Background="{DynamicResource ThemeSubtle}" VerticalAlignment="Center" Margin="0,0,14,0"><TextBlock FontFamily="Segoe MDL2 Assets" FontSize="15" Foreground="{DynamicResource ThemeSecondary}" Text="&#xE8E1;" HorizontalAlignment="Center" VerticalAlignment="Center"/></Border><StackPanel Grid.Column="1" VerticalAlignment="Center" Margin="0,0,12,0"><TextBlock Text="最大显示分辨率" FontWeight="Medium"/><TextBlock Style="{StaticResource Hint}" TextWrapping="Wrap" Text="每台显示器的宽高限制"/></StackPanel><ComboBox x:Name="ResolutionLimit" Grid.Column="2" MinWidth="140" Width="180" HorizontalAlignment="Right" VerticalAlignment="Center"/></Grid></Border><WrapPanel HorizontalAlignment="Right" Margin="0,10,0,0"><Button x:Name="DefaultGraphics" Content="恢复未配置"/><Button x:Name="ReadGraphics" Content="重新读取"/><Button x:Name="ApplyGraphics" Content="应用本组" Style="{StaticResource Primary}" Margin="0,0,0,8"/></WrapPanel></StackPanel>
</StackPanel></Border></StackPanel><StackPanel x:Name="HostSectionConnection" Visibility="Collapsed"><Border x:Name="HostTransportModule" Style="{StaticResource SettingGroup}"><StackPanel><DockPanel Margin="0,0,0,10"><Border CornerRadius="8" Width="28" Height="28" Background="{DynamicResource ThemeSelection}" Margin="0,0,9,0"><TextBlock FontFamily="Segoe MDL2 Assets" Text="&#xE968;" FontSize="15" Foreground="{DynamicResource ThemeAccent}" HorizontalAlignment="Center" VerticalAlignment="Center"/></Border><TextBlock Style="{StaticResource Heading}" Text="连接设置" VerticalAlignment="Center" Margin="0"/></DockPanel><Border Style="{StaticResource SettingRow}"><Grid MinHeight="49"><Grid.ColumnDefinitions><ColumnDefinition Width="48"/><ColumnDefinition Width="4*"/><ColumnDefinition Width="1*"/></Grid.ColumnDefinitions><Border Grid.Column="0" Width="32" Height="32" CornerRadius="9" Background="{DynamicResource ThemeSubtle}" VerticalAlignment="Center" Margin="0,0,14,0"><TextBlock FontFamily="Segoe MDL2 Assets" FontSize="15" Foreground="{DynamicResource ThemeSecondary}" Text="&#xE968;" HorizontalAlignment="Center" VerticalAlignment="Center"/></Border><StackPanel Grid.Column="1" VerticalAlignment="Center" Margin="0,0,12,0"><TextBlock Text="传输协议" FontWeight="Medium"/></StackPanel><Grid Grid.Column="2" VerticalAlignment="Center"><ComboBox x:Name="Transport"/></Grid></Grid></Border><WrapPanel HorizontalAlignment="Right" Margin="0,12,0,6"><Button x:Name="ReadTransport" Content="重新读取"/><Button x:Name="ApplyTransport" Content="应用传输协议" Style="{StaticResource Primary}"/></WrapPanel></StackPanel></Border><Border x:Name="HostSystemOperationsModule" Style="{StaticResource SettingGroup}"><StackPanel><DockPanel Margin="0,0,0,10"><Border CornerRadius="8" Width="28" Height="28" Background="{DynamicResource ThemeSelection}" Margin="0,0,9,0"><TextBlock FontFamily="Segoe MDL2 Assets" Text="&#xE713;" FontSize="15" Foreground="{DynamicResource ThemeAccent}" HorizontalAlignment="Center" VerticalAlignment="Center"/></Border><TextBlock Style="{StaticResource Heading}" Text="系统操作" VerticalAlignment="Center" Margin="0"/></DockPanel><Border Style="{StaticResource SettingRow}"><Grid MinHeight="52"><Grid.ColumnDefinitions><ColumnDefinition Width="48"/><ColumnDefinition Width="4*"/><ColumnDefinition Width="1*"/></Grid.ColumnDefinitions><Border Grid.Column="0" Width="32" Height="32" CornerRadius="9" Background="{DynamicResource ThemeSubtle}" VerticalAlignment="Center" Margin="0,0,14,0"><TextBlock FontFamily="Segoe MDL2 Assets" FontSize="15" Foreground="{DynamicResource ThemeSecondary}" Text="&#xE839;" HorizontalAlignment="Center" VerticalAlignment="Center"/></Border><StackPanel Grid.Column="1" VerticalAlignment="Center" Margin="0,5,12,5"><TextBlock Text="RDP 防火墙规则" FontWeight="Medium"/><TextBlock Text="启用 Windows 内置入站规则" Style="{StaticResource Hint}"/></StackPanel><Button Grid.Column="2" x:Name="EnableRules" Content="启用规则" Margin="0,5,0,5" VerticalAlignment="Center"/></Grid></Border><Border Style="{StaticResource SettingRow}"><Grid MinHeight="52"><Grid.ColumnDefinitions><ColumnDefinition Width="48"/><ColumnDefinition Width="4*"/><ColumnDefinition Width="1*"/></Grid.ColumnDefinitions><Border Grid.Column="0" Width="32" Height="32" CornerRadius="9" Background="{DynamicResource ThemeSubtle}" VerticalAlignment="Center" Margin="0,0,14,0"><TextBlock FontFamily="Segoe MDL2 Assets" FontSize="15" Foreground="{DynamicResource ThemeSecondary}" Text="&#xE8A5;" HorizontalAlignment="Center" VerticalAlignment="Center"/></Border><StackPanel Grid.Column="1" VerticalAlignment="Center" Margin="0,5,12,5"><TextBlock Text="远程桌面" FontWeight="Medium"/><TextBlock Text="打开 Windows 系统设置" Style="{StaticResource Hint}"/></StackPanel><Button Grid.Column="2" x:Name="Settings" Content="打开设置" Margin="0,5,0,5" VerticalAlignment="Center"/></Grid></Border><Border Style="{StaticResource SettingRow}"><Grid MinHeight="52"><Grid.ColumnDefinitions><ColumnDefinition Width="48"/><ColumnDefinition Width="4*"/><ColumnDefinition Width="1*"/></Grid.ColumnDefinitions><Border Grid.Column="0" Width="32" Height="32" CornerRadius="9" Background="{DynamicResource ThemeSubtle}" VerticalAlignment="Center" Margin="0,0,14,0"><TextBlock FontFamily="Segoe MDL2 Assets" FontSize="15" Foreground="{DynamicResource ThemeSecondary}" Text="&#xE8E5;" HorizontalAlignment="Center" VerticalAlignment="Center"/></Border><StackPanel Grid.Column="1" VerticalAlignment="Center" Margin="0,5,12,5"><TextBlock Text="重启系统" FontWeight="Medium"/><TextBlock Text="将断开当前远程会话" Style="{StaticResource Hint}"/></StackPanel><Button Grid.Column="2" x:Name="Restart" Content="重启电脑" Margin="0,5,0,5" VerticalAlignment="Center"/></Grid></Border></StackPanel></Border><Border Style="{StaticResource SettingGroup}"><StackPanel><DockPanel Margin="0,0,0,10"><Border CornerRadius="8" Width="28" Height="28" Background="{DynamicResource ThemeSelection}" Margin="0,0,9,0"><TextBlock FontFamily="Segoe MDL2 Assets" Text="&#xE8AB;" FontSize="15" Foreground="{DynamicResource ThemeAccent}" HorizontalAlignment="Center" VerticalAlignment="Center"/></Border><TextBlock Style="{StaticResource Heading}" Text="连接策略" VerticalAlignment="Center" Margin="0"/></DockPanel><Border Style="{StaticResource SettingRow}"><Grid MinHeight="48"><Grid.ColumnDefinitions><ColumnDefinition Width="48"/><ColumnDefinition Width="4*"/><ColumnDefinition Width="1*"/></Grid.ColumnDefinitions><Border Grid.Column="0" Width="32" Height="32" CornerRadius="9" Background="{DynamicResource ThemeSubtle}" VerticalAlignment="Center" Margin="0,0,14,0"><TextBlock FontFamily="Segoe MDL2 Assets" FontSize="15" Foreground="{DynamicResource ThemeSecondary}" Text="&#xE8EC;" HorizontalAlignment="Center" VerticalAlignment="Center"/></Border><StackPanel Grid.Column="1" VerticalAlignment="Center" Margin="0,0,12,0"><TextBlock Text="自动重连" FontWeight="Medium"/></StackPanel><Grid Grid.Column="2" VerticalAlignment="Center"><ComboBox x:Name="AutoReconnect"/></Grid></Grid></Border><Border Style="{StaticResource SettingRow}"><Grid MinHeight="48"><Grid.ColumnDefinitions><ColumnDefinition Width="48"/><ColumnDefinition Width="4*"/><ColumnDefinition Width="1*"/></Grid.ColumnDefinitions><Border Grid.Column="0" Width="32" Height="32" CornerRadius="9" Background="{DynamicResource ThemeSubtle}" VerticalAlignment="Center" Margin="0,0,14,0"><TextBlock FontFamily="Segoe MDL2 Assets" FontSize="15" Foreground="{DynamicResource ThemeSecondary}" Text="&#xE823;" HorizontalAlignment="Center" VerticalAlignment="Center"/></Border><StackPanel Grid.Column="1" VerticalAlignment="Center" Margin="0,0,12,0"><TextBlock Text="连接保活" FontWeight="Medium"/><TextBlock Style="{StaticResource Hint}" TextWrapping="Wrap" Text="间隔单位：分钟"/></StackPanel><Grid Grid.Column="2" VerticalAlignment="Center"><ComboBox x:Name="KeepAlive"/></Grid></Grid></Border><WrapPanel HorizontalAlignment="Right" Margin="0,12,0,0"><Button x:Name="DefaultConnection" Content="恢复未配置"/><Button x:Name="ReadConnection" Content="重新读取"/><Button x:Name="ApplyConnection" Content="应用本组" Style="{StaticResource Primary}"/></WrapPanel></StackPanel></Border><Border Style="{StaticResource SettingGroup}"><StackPanel><DockPanel Margin="0,0,0,10"><Border CornerRadius="8" Width="28" Height="28" Background="{DynamicResource ThemeSelection}" Margin="0,0,9,0"><TextBlock FontFamily="Segoe MDL2 Assets" Text="&#xE8A7;" FontSize="15" Foreground="{DynamicResource ThemeAccent}" HorizontalAlignment="Center" VerticalAlignment="Center"/></Border><TextBlock Style="{StaticResource Heading}" Text="远程访问" VerticalAlignment="Center" Margin="0"/></DockPanel><Border Style="{StaticResource SettingRow}"><Grid MinHeight="48"><Grid.ColumnDefinitions><ColumnDefinition Width="48"/><ColumnDefinition Width="4*"/><ColumnDefinition Width="1*"/></Grid.ColumnDefinitions><Border Grid.Column="0" Width="32" Height="32" CornerRadius="9" Background="{DynamicResource ThemeSubtle}" VerticalAlignment="Center" Margin="0,0,14,0"><TextBlock FontFamily="Segoe MDL2 Assets" FontSize="15" Foreground="{DynamicResource ThemeSecondary}" Text="&#xE8A7;" HorizontalAlignment="Center" VerticalAlignment="Center"/></Border><StackPanel Grid.Column="1" VerticalAlignment="Center" Margin="0,0,12,0"><TextBlock Text="远程桌面开关" FontWeight="Medium"/><TextBlock Style="{StaticResource Hint}" TextWrapping="Wrap" Text="仅在本地控制台修改"/></StackPanel><Grid Grid.Column="2" VerticalAlignment="Center"><ComboBox x:Name="RemoteAccess"/></Grid></Grid></Border><Border Style="{StaticResource SettingRow}"><Grid MinHeight="48"><Grid.ColumnDefinitions><ColumnDefinition Width="48"/><ColumnDefinition Width="4*"/><ColumnDefinition Width="1*"/></Grid.ColumnDefinitions><Border Grid.Column="0" Width="32" Height="32" CornerRadius="9" Background="{DynamicResource ThemeSubtle}" VerticalAlignment="Center" Margin="0,0,14,0"><TextBlock FontFamily="Segoe MDL2 Assets" FontSize="15" Foreground="{DynamicResource ThemeSecondary}" Text="&#xE839;" HorizontalAlignment="Center" VerticalAlignment="Center"/></Border><StackPanel Grid.Column="1" VerticalAlignment="Center" Margin="0,0,12,0"><TextBlock Text="监听端口" FontWeight="Medium"/><TextBlock Style="{StaticResource Hint}" TextWrapping="Wrap" Text="修改前须确认新端口防火墙和路由"/></StackPanel><Grid Grid.Column="2" VerticalAlignment="Center"><TextBox x:Name="ListenPort" Text="3389"/></Grid></Grid></Border><Border Style="{StaticResource SettingRow}"><Grid MinHeight="48"><Grid.ColumnDefinitions><ColumnDefinition Width="48"/><ColumnDefinition Width="4*"/><ColumnDefinition Width="1*"/></Grid.ColumnDefinitions><Border Grid.Column="0" Width="32" Height="32" CornerRadius="9" Background="{DynamicResource ThemeSubtle}" VerticalAlignment="Center" Margin="0,0,14,0"><TextBlock FontFamily="Segoe MDL2 Assets" FontSize="15" Foreground="{DynamicResource ThemeSecondary}" Text="&#xE8D4;" HorizontalAlignment="Center" VerticalAlignment="Center"/></Border><StackPanel Grid.Column="1" VerticalAlignment="Center" Margin="0,0,12,0"><TextBlock Text="防火墙访问范围" FontWeight="Medium"/><TextBlock Style="{StaticResource Hint}" Text="仅对 MyRDP 创建的规则生效，其他允许规则不受影响。" TextWrapping="Wrap"/></StackPanel>
<ComboBox Grid.Column="2" MinWidth="190" VerticalAlignment="Center" x:Name="FirewallScopeMode" SelectedIndex="0">
  <ComboBoxItem Content="仅限本地子网（推荐）"/>
  <ComboBoxItem Content="允许所有 IP"/>
  <ComboBoxItem Content="指定 IP 或网段"/>
</ComboBox></Grid></Border>
<TextBlock x:Name="FirewallWarning" Visibility="Collapsed" Margin="48,8,0,0" Foreground="#D97706" TextWrapping="Wrap" Text="允许所有 IP 后，公网设备也可能尝试连接远程桌面。"/>
<StackPanel x:Name="FirewallCustom" Visibility="Collapsed" Margin="48,8,0,0">
  <TextBlock Style="{StaticResource Hint}" TextWrapping="Wrap" Text="多个 IP 或网段用逗号分隔，例如 192.168.9.0/24, 10.0.0.100"/>
  <TextBox x:Name="FirewallScope" Margin="0,6,0,0" AutomationProperties.Name="允许访问的 IP 或网段"/>
</StackPanel><UniformGrid Columns="4" Margin="-4,8,-4,0">
<Button x:Name="ApplyRemoteAccess" Content="应用远程开关" Tag="&#xE7E8;" ContentTemplate="{StaticResource ToolLabel}" HorizontalAlignment="Stretch" Padding="5,7" Margin="4,4"/>
<Button x:Name="ApplyListenPort" Content="应用端口" Tag="&#xE839;" ContentTemplate="{StaticResource ToolLabel}" HorizontalAlignment="Stretch" Padding="5,7" Margin="4,4"/>
<Button x:Name="ApplyFirewallScope" Content="设置入站范围" Tag="&#xE8D4;" ContentTemplate="{StaticResource ToolLabel}" HorizontalAlignment="Stretch" Padding="5,7" Margin="4,4"/>
<Button x:Name="DisableFirewall" Content="禁用内置入站规则" Tag="&#xE8D0;" ContentTemplate="{StaticResource ToolLabel}" HorizontalAlignment="Stretch" Padding="5,7" Margin="4,4"/></UniformGrid><Border Style="{StaticResource SettingRow}"><Grid MinHeight="48"><Grid.ColumnDefinitions><ColumnDefinition Width="48"/><ColumnDefinition Width="4*"/><ColumnDefinition Width="1*"/></Grid.ColumnDefinitions><Border Grid.Column="0" Width="32" Height="32" CornerRadius="9" Background="{DynamicResource ThemeSubtle}" VerticalAlignment="Center" Margin="0,0,14,0"><TextBlock FontFamily="Segoe MDL2 Assets" FontSize="15" Foreground="{DynamicResource ThemeSecondary}" Text="&#xE8B7;" HorizontalAlignment="Center" VerticalAlignment="Center"/></Border><StackPanel Grid.Column="1" VerticalAlignment="Center" Margin="0,0,12,0"><TextBlock Text="远程桌面服务" FontWeight="Medium"/></StackPanel><Grid Grid.Column="2" VerticalAlignment="Center"><Button x:Name="OpenServices" Content="打开服务管理"/></Grid></Grid></Border></StackPanel></Border></StackPanel><StackPanel x:Name="HostSectionSession" Visibility="Collapsed"><Border Style="{StaticResource SettingGroup}"><StackPanel><DockPanel Margin="0,0,0,10"><Border CornerRadius="8" Width="28" Height="28" Background="{DynamicResource ThemeSelection}" Margin="0,0,9,0"><TextBlock FontFamily="Segoe MDL2 Assets" Text="&#xE823;" FontSize="15" Foreground="{DynamicResource ThemeAccent}" HorizontalAlignment="Center" VerticalAlignment="Center"/></Border><TextBlock Style="{StaticResource Heading}" Text="会话时限" VerticalAlignment="Center" Margin="0"/></DockPanel><Border Style="{StaticResource SettingRow}"><Grid MinHeight="48"><Grid.ColumnDefinitions><ColumnDefinition Width="48"/><ColumnDefinition Width="4*"/><ColumnDefinition Width="1*"/></Grid.ColumnDefinitions><Border Grid.Column="0" Width="32" Height="32" CornerRadius="9" Background="{DynamicResource ThemeSubtle}" VerticalAlignment="Center" Margin="0,0,14,0"><TextBlock FontFamily="Segoe MDL2 Assets" FontSize="15" Foreground="{DynamicResource ThemeSecondary}" Text="&#xE823;" HorizontalAlignment="Center" VerticalAlignment="Center"/></Border><StackPanel Grid.Column="1" VerticalAlignment="Center" Margin="0,0,12,0"><TextBlock Text="空闲会话时限" FontWeight="Medium"/></StackPanel><Grid Grid.Column="2" VerticalAlignment="Center"><ComboBox x:Name="IdleLimit"/></Grid></Grid></Border><Border Style="{StaticResource SettingRow}"><Grid MinHeight="48"><Grid.ColumnDefinitions><ColumnDefinition Width="48"/><ColumnDefinition Width="4*"/><ColumnDefinition Width="1*"/></Grid.ColumnDefinitions><Border Grid.Column="0" Width="32" Height="32" CornerRadius="9" Background="{DynamicResource ThemeSubtle}" VerticalAlignment="Center" Margin="0,0,14,0"><TextBlock FontFamily="Segoe MDL2 Assets" FontSize="15" Foreground="{DynamicResource ThemeSecondary}" Text="&#xE8C7;" HorizontalAlignment="Center" VerticalAlignment="Center"/></Border><StackPanel Grid.Column="1" VerticalAlignment="Center" Margin="0,0,12,0"><TextBlock Text="活动会话时限" FontWeight="Medium"/></StackPanel><Grid Grid.Column="2" VerticalAlignment="Center"><ComboBox x:Name="ActiveLimit"/></Grid></Grid></Border><Border Style="{StaticResource SettingRow}"><Grid MinHeight="48"><Grid.ColumnDefinitions><ColumnDefinition Width="48"/><ColumnDefinition Width="4*"/><ColumnDefinition Width="1*"/></Grid.ColumnDefinitions><Border Grid.Column="0" Width="32" Height="32" CornerRadius="9" Background="{DynamicResource ThemeSubtle}" VerticalAlignment="Center" Margin="0,0,14,0"><TextBlock FontFamily="Segoe MDL2 Assets" FontSize="15" Foreground="{DynamicResource ThemeSecondary}" Text="&#xE8E6;" HorizontalAlignment="Center" VerticalAlignment="Center"/></Border><StackPanel Grid.Column="1" VerticalAlignment="Center" Margin="0,0,12,0"><TextBlock Text="断开会话保留时间" FontWeight="Medium"/><TextBlock Style="{StaticResource Hint}" TextWrapping="Wrap" Text="超过时限可能注销并关闭程序"/></StackPanel><Grid Grid.Column="2" VerticalAlignment="Center"><ComboBox x:Name="DisconnectedLimit"/></Grid></Grid></Border><Border Style="{StaticResource SettingRow}"><Grid MinHeight="48"><Grid.ColumnDefinitions><ColumnDefinition Width="48"/><ColumnDefinition Width="4*"/><ColumnDefinition Width="1*"/></Grid.ColumnDefinitions><Border Grid.Column="0" Width="32" Height="32" CornerRadius="9" Background="{DynamicResource ThemeSubtle}" VerticalAlignment="Center" Margin="0,0,14,0"><TextBlock FontFamily="Segoe MDL2 Assets" FontSize="15" Foreground="{DynamicResource ThemeSecondary}" Text="&#xE8E7;" HorizontalAlignment="Center" VerticalAlignment="Center"/></Border><StackPanel Grid.Column="1" VerticalAlignment="Center" Margin="0,0,12,0"><TextBlock Text="活动或空闲超时处理" FontWeight="Medium"/></StackPanel><Grid Grid.Column="2" VerticalAlignment="Center"><ComboBox x:Name="EndOnLimit"/></Grid></Grid></Border><WrapPanel HorizontalAlignment="Right" Margin="0,12,0,0"><Button x:Name="DefaultSession" Content="恢复未配置"/><Button x:Name="ReadSession" Content="重新读取"/><Button x:Name="ApplySession" Content="应用本组" Style="{StaticResource Primary}"/></WrapPanel></StackPanel></Border><Border Style="{StaticResource SettingGroup}"><StackPanel><DockPanel Margin="0,0,0,10"><Border CornerRadius="8" Width="28" Height="28" Background="{DynamicResource ThemeSelection}" Margin="0,0,9,0"><TextBlock FontFamily="Segoe MDL2 Assets" Text="&#xE77B;" FontSize="15" Foreground="{DynamicResource ThemeAccent}" HorizontalAlignment="Center" VerticalAlignment="Center"/></Border><TextBlock Style="{StaticResource Heading}" Text="当前登录会话" VerticalAlignment="Center" Margin="0"/></DockPanel><DataGrid x:Name="HostSessionList" MaxHeight="244" CanUserSortColumns="False" VerticalAlignment="Stretch" AutoGenerateColumns="False" IsReadOnly="True" CanUserAddRows="False" CanUserDeleteRows="False" CanUserResizeColumns="True" CanUserReorderColumns="False" SelectionMode="Single" SelectionUnit="FullRow" HeadersVisibility="Column" GridLinesVisibility="Horizontal" HorizontalGridLinesBrush="{DynamicResource ThemeLine}" BorderThickness="0" Background="{DynamicResource ThemeSurface}" RowBackground="{DynamicResource ThemeSurface}" AlternatingRowBackground="{DynamicResource ThemeSubtle}" RowHeight="38" ColumnHeaderHeight="40" FontSize="12" ScrollViewer.HorizontalScrollBarVisibility="Auto" ScrollViewer.VerticalScrollBarVisibility="Auto">
<DataGrid.ColumnHeaderStyle><Style TargetType="DataGridColumnHeader" BasedOn="{StaticResource {x:Type DataGridColumnHeader}}"><Setter Property="HorizontalContentAlignment" Value="Center"/><Setter Property="Padding" Value="4,0"/></Style></DataGrid.ColumnHeaderStyle>
<DataGrid.Columns>
<DataGridTemplateColumn Header="用户名" Width="1.3*" MinWidth="108">
<DataGridTemplateColumn.CellTemplate><DataTemplate><TextBlock Text="{Binding UserName}" ToolTip="{Binding UserName}" TextAlignment="Center" VerticalAlignment="Center" TextTrimming="CharacterEllipsis" Margin="4,0"/></DataTemplate></DataGridTemplateColumn.CellTemplate>
</DataGridTemplateColumn>
<DataGridTemplateColumn Header="会话名" Width="1.1*" MinWidth="92">
<DataGridTemplateColumn.CellTemplate><DataTemplate><TextBlock Text="{Binding Station}" ToolTip="{Binding Station}" TextAlignment="Center" VerticalAlignment="Center" TextTrimming="CharacterEllipsis" Margin="4,0"/></DataTemplate></DataGridTemplateColumn.CellTemplate>
</DataGridTemplateColumn>
<DataGridTemplateColumn Header="ID" Width="58" MinWidth="48">
<DataGridTemplateColumn.CellTemplate><DataTemplate><TextBlock Text="{Binding Id}" ToolTip="{Binding Id}" TextAlignment="Center" VerticalAlignment="Center" TextTrimming="CharacterEllipsis" Margin="4,0"/></DataTemplate></DataGridTemplateColumn.CellTemplate>
</DataGridTemplateColumn>
<DataGridTemplateColumn Header="状态" Width="*" MinWidth="78">
<DataGridTemplateColumn.CellTemplate><DataTemplate><TextBlock Text="{Binding State}" ToolTip="{Binding State}" TextAlignment="Center" VerticalAlignment="Center" TextTrimming="CharacterEllipsis" Margin="4,0"/></DataTemplate></DataGridTemplateColumn.CellTemplate>
</DataGridTemplateColumn>
<DataGridTemplateColumn Header="空闲时间" Width="*" MinWidth="86">
<DataGridTemplateColumn.CellTemplate><DataTemplate><TextBlock Text="{Binding Idle}" ToolTip="{Binding Idle}" TextAlignment="Center" VerticalAlignment="Center" TextTrimming="CharacterEllipsis" Margin="4,0"/></DataTemplate></DataGridTemplateColumn.CellTemplate>
</DataGridTemplateColumn>
<DataGridTemplateColumn Header="登录时间" Width="1.6*" MinWidth="150">
<DataGridTemplateColumn.CellTemplate><DataTemplate><TextBlock Text="{Binding Logon}" ToolTip="{Binding Logon}" TextAlignment="Center" VerticalAlignment="Center" TextTrimming="CharacterEllipsis" Margin="4,0"/></DataTemplate></DataGridTemplateColumn.CellTemplate>
</DataGridTemplateColumn>
</DataGrid.Columns></DataGrid>
<TextBlock x:Name="HostSessionNote" Style="{StaticResource Hint}" Margin="0,8" TextWrapping="Wrap" Text="点击「读取会话」查看登录用户。"/>
<TextBox x:Name="HostSessionRaw" Style="{StaticResource Report}" Visibility="Collapsed" MaxHeight="160" IsReadOnly="True"/><Border Style="{StaticResource SettingRow}"><Grid MinHeight="48"><Grid.ColumnDefinitions><ColumnDefinition Width="48"/><ColumnDefinition Width="4*"/><ColumnDefinition Width="1*"/></Grid.ColumnDefinitions><Border Grid.Column="0" Width="32" Height="32" CornerRadius="9" Background="{DynamicResource ThemeSubtle}" VerticalAlignment="Center" Margin="0,0,14,0"><TextBlock FontFamily="Segoe MDL2 Assets" FontSize="15" Foreground="{DynamicResource ThemeSecondary}" Text="&#xE8D2;" HorizontalAlignment="Center" VerticalAlignment="Center"/></Border><StackPanel Grid.Column="1" VerticalAlignment="Center" Margin="0,0,12,0"><TextBlock Text="目标会话 ID" FontWeight="Medium"/><TextBlock Style="{StaticResource Hint}" TextWrapping="Wrap" Text="禁止操作当前 MyRDP 会话"/></StackPanel><Grid Grid.Column="2" VerticalAlignment="Center"><TextBox x:Name="HostSessionId" Text=""/></Grid></Grid></Border><UniformGrid Columns="3" Margin="-4,8,-4,0">
<Button x:Name="RefreshSessions" Content="读取会话" Tag="&#xE72C;" ContentTemplate="{StaticResource ToolLabel}" HorizontalAlignment="Stretch" Padding="5,7" Margin="4,4"/>
<Button x:Name="DisconnectSession" Content="断开会话" Tag="&#xE8CD;" ContentTemplate="{StaticResource ToolLabel}" HorizontalAlignment="Stretch" Padding="5,7" Margin="4,4"/>
<Button x:Name="LogoffSession" Content="注销会话" Tag="&#xE8AC;" ContentTemplate="{StaticResource ToolLabel}" HorizontalAlignment="Stretch" Padding="5,7" Margin="4,4"/></UniformGrid></StackPanel></Border></StackPanel><StackPanel x:Name="HostSectionResources" Visibility="Collapsed"><Border Style="{StaticResource SettingGroup}"><StackPanel><DockPanel Margin="0,0,0,10"><Border CornerRadius="8" Width="28" Height="28" Background="{DynamicResource ThemeSelection}" Margin="0,0,9,0"><TextBlock FontFamily="Segoe MDL2 Assets" Text="&#xE8B7;" FontSize="15" Foreground="{DynamicResource ThemeAccent}" HorizontalAlignment="Center" VerticalAlignment="Center"/></Border><TextBlock Style="{StaticResource Heading}" Text="允许的客户端资源" VerticalAlignment="Center" Margin="0"/></DockPanel><Border Style="{StaticResource SettingRow}"><Grid MinHeight="48"><Grid.ColumnDefinitions><ColumnDefinition Width="48"/><ColumnDefinition Width="4*"/><ColumnDefinition Width="1*"/></Grid.ColumnDefinitions><Border Grid.Column="0" Width="32" Height="32" CornerRadius="9" Background="{DynamicResource ThemeSubtle}" VerticalAlignment="Center" Margin="0,0,14,0"><TextBlock FontFamily="Segoe MDL2 Assets" FontSize="15" Foreground="{DynamicResource ThemeSecondary}" Text="&#xE8D7;" HorizontalAlignment="Center" VerticalAlignment="Center"/></Border><StackPanel Grid.Column="1" VerticalAlignment="Center" Margin="0,0,12,0"><TextBlock Text="剪贴板" FontWeight="Medium"/></StackPanel><Grid Grid.Column="2" VerticalAlignment="Center"><ComboBox x:Name="Clipboard"/></Grid></Grid></Border><Border Style="{StaticResource SettingRow}"><Grid MinHeight="48"><Grid.ColumnDefinitions><ColumnDefinition Width="48"/><ColumnDefinition Width="4*"/><ColumnDefinition Width="1*"/></Grid.ColumnDefinitions><Border Grid.Column="0" Width="32" Height="32" CornerRadius="9" Background="{DynamicResource ThemeSubtle}" VerticalAlignment="Center" Margin="0,0,14,0"><TextBlock FontFamily="Segoe MDL2 Assets" FontSize="15" Foreground="{DynamicResource ThemeSecondary}" Text="&#xE8E3;" HorizontalAlignment="Center" VerticalAlignment="Center"/></Border><StackPanel Grid.Column="1" VerticalAlignment="Center" Margin="0,0,12,0"><TextBlock Text="磁盘映射" FontWeight="Medium"/></StackPanel><Grid Grid.Column="2" VerticalAlignment="Center"><ComboBox x:Name="Drive"/></Grid></Grid></Border><Border Style="{StaticResource SettingRow}"><Grid MinHeight="48"><Grid.ColumnDefinitions><ColumnDefinition Width="48"/><ColumnDefinition Width="4*"/><ColumnDefinition Width="1*"/></Grid.ColumnDefinitions><Border Grid.Column="0" Width="32" Height="32" CornerRadius="9" Background="{DynamicResource ThemeSubtle}" VerticalAlignment="Center" Margin="0,0,14,0"><TextBlock FontFamily="Segoe MDL2 Assets" FontSize="15" Foreground="{DynamicResource ThemeSecondary}" Text="&#xE8C8;" HorizontalAlignment="Center" VerticalAlignment="Center"/></Border><StackPanel Grid.Column="1" VerticalAlignment="Center" Margin="0,0,12,0"><TextBlock Text="打印机" FontWeight="Medium"/></StackPanel><Grid Grid.Column="2" VerticalAlignment="Center"><ComboBox x:Name="Printer"/></Grid></Grid></Border><Border Style="{StaticResource SettingRow}"><Grid MinHeight="48"><Grid.ColumnDefinitions><ColumnDefinition Width="48"/><ColumnDefinition Width="4*"/><ColumnDefinition Width="1*"/></Grid.ColumnDefinitions><Border Grid.Column="0" Width="32" Height="32" CornerRadius="9" Background="{DynamicResource ThemeSubtle}" VerticalAlignment="Center" Margin="0,0,14,0"><TextBlock FontFamily="Segoe MDL2 Assets" FontSize="15" Foreground="{DynamicResource ThemeSecondary}" Text="&#xE720;" HorizontalAlignment="Center" VerticalAlignment="Center"/></Border><StackPanel Grid.Column="1" VerticalAlignment="Center" Margin="0,0,12,0"><TextBlock Text="音频播放" FontWeight="Medium"/></StackPanel><Grid Grid.Column="2" VerticalAlignment="Center"><ComboBox x:Name="Audio"/></Grid></Grid></Border><Border Style="{StaticResource SettingRow}"><Grid MinHeight="48"><Grid.ColumnDefinitions><ColumnDefinition Width="48"/><ColumnDefinition Width="4*"/><ColumnDefinition Width="1*"/></Grid.ColumnDefinitions><Border Grid.Column="0" Width="32" Height="32" CornerRadius="9" Background="{DynamicResource ThemeSubtle}" VerticalAlignment="Center" Margin="0,0,14,0"><TextBlock FontFamily="Segoe MDL2 Assets" FontSize="15" Foreground="{DynamicResource ThemeSecondary}" Text="&#xE767;" HorizontalAlignment="Center" VerticalAlignment="Center"/></Border><StackPanel Grid.Column="1" VerticalAlignment="Center" Margin="0,0,12,0"><TextBlock Text="麦克风" FontWeight="Medium"/></StackPanel><Grid Grid.Column="2" VerticalAlignment="Center"><ComboBox x:Name="Mic"/></Grid></Grid></Border><Border Style="{StaticResource SettingRow}"><Grid MinHeight="48"><Grid.ColumnDefinitions><ColumnDefinition Width="48"/><ColumnDefinition Width="4*"/><ColumnDefinition Width="1*"/></Grid.ColumnDefinitions><Border Grid.Column="0" Width="32" Height="32" CornerRadius="9" Background="{DynamicResource ThemeSubtle}" VerticalAlignment="Center" Margin="0,0,14,0"><TextBlock FontFamily="Segoe MDL2 Assets" FontSize="15" Foreground="{DynamicResource ThemeSecondary}" Text="&#xE8B9;" HorizontalAlignment="Center" VerticalAlignment="Center"/></Border><StackPanel Grid.Column="1" VerticalAlignment="Center" Margin="0,0,12,0"><TextBlock Text="摄像头" FontWeight="Medium"/></StackPanel><Grid Grid.Column="2" VerticalAlignment="Center"><ComboBox x:Name="Camera"/></Grid></Grid></Border><Border Style="{StaticResource SettingRow}"><Grid MinHeight="48"><Grid.ColumnDefinitions><ColumnDefinition Width="48"/><ColumnDefinition Width="4*"/><ColumnDefinition Width="1*"/></Grid.ColumnDefinitions><Border Grid.Column="0" Width="32" Height="32" CornerRadius="9" Background="{DynamicResource ThemeSubtle}" VerticalAlignment="Center" Margin="0,0,14,0"><TextBlock FontFamily="Segoe MDL2 Assets" FontSize="15" Foreground="{DynamicResource ThemeSecondary}" Text="&#xE839;" HorizontalAlignment="Center" VerticalAlignment="Center"/></Border><StackPanel Grid.Column="1" VerticalAlignment="Center" Margin="0,0,12,0"><TextBlock Text="COM 端口" FontWeight="Medium"/></StackPanel><Grid Grid.Column="2" VerticalAlignment="Center"><ComboBox x:Name="Com"/></Grid></Grid></Border><Border Style="{StaticResource SettingRow}"><Grid MinHeight="48"><Grid.ColumnDefinitions><ColumnDefinition Width="48"/><ColumnDefinition Width="4*"/><ColumnDefinition Width="1*"/></Grid.ColumnDefinitions><Border Grid.Column="0" Width="32" Height="32" CornerRadius="9" Background="{DynamicResource ThemeSubtle}" VerticalAlignment="Center" Margin="0,0,14,0"><TextBlock FontFamily="Segoe MDL2 Assets" FontSize="15" Foreground="{DynamicResource ThemeSecondary}" Text="&#xE8A9;" HorizontalAlignment="Center" VerticalAlignment="Center"/></Border><StackPanel Grid.Column="1" VerticalAlignment="Center" Margin="0,0,12,0"><TextBlock Text="智能卡" FontWeight="Medium"/></StackPanel><Grid Grid.Column="2" VerticalAlignment="Center"><ComboBox x:Name="SmartCard"/></Grid></Grid></Border><Border Style="{StaticResource SettingRow}"><Grid MinHeight="48"><Grid.ColumnDefinitions><ColumnDefinition Width="48"/><ColumnDefinition Width="4*"/><ColumnDefinition Width="1*"/></Grid.ColumnDefinitions><Border Grid.Column="0" Width="32" Height="32" CornerRadius="9" Background="{DynamicResource ThemeSubtle}" VerticalAlignment="Center" Margin="0,0,14,0"><TextBlock FontFamily="Segoe MDL2 Assets" FontSize="15" Foreground="{DynamicResource ThemeSecondary}" Text="&#xE7F8;" HorizontalAlignment="Center" VerticalAlignment="Center"/></Border><StackPanel Grid.Column="1" VerticalAlignment="Center" Margin="0,0,12,0"><TextBlock Text="即插即用设备" FontWeight="Medium"/></StackPanel><Grid Grid.Column="2" VerticalAlignment="Center"><ComboBox x:Name="Pnp"/></Grid></Grid></Border><WrapPanel HorizontalAlignment="Right" Margin="0,12,0,0"><Button x:Name="DefaultResources" Content="恢复未配置"/><Button x:Name="ReadResources" Content="重新读取"/><Button x:Name="ApplyResources" Content="应用本组" Style="{StaticResource Primary}"/></WrapPanel></StackPanel></Border></StackPanel><StackPanel x:Name="HostSectionSecurity" Visibility="Collapsed"><Border Style="{StaticResource SettingGroup}"><StackPanel><DockPanel Margin="0,0,0,10"><Border CornerRadius="8" Width="28" Height="28" Background="{DynamicResource ThemeSelection}" Margin="0,0,9,0"><TextBlock FontFamily="Segoe MDL2 Assets" Text="&#xE72E;" FontSize="15" Foreground="{DynamicResource ThemeAccent}" HorizontalAlignment="Center" VerticalAlignment="Center"/></Border><TextBlock Style="{StaticResource Heading}" Text="连接安全" VerticalAlignment="Center" Margin="0"/></DockPanel><Border Style="{StaticResource SettingRow}"><Grid MinHeight="48"><Grid.ColumnDefinitions><ColumnDefinition Width="48"/><ColumnDefinition Width="4*"/><ColumnDefinition Width="1*"/></Grid.ColumnDefinitions><Border Grid.Column="0" Width="32" Height="32" CornerRadius="9" Background="{DynamicResource ThemeSubtle}" VerticalAlignment="Center" Margin="0,0,14,0"><TextBlock FontFamily="Segoe MDL2 Assets" FontSize="15" Foreground="{DynamicResource ThemeSecondary}" Text="&#xE72E;" HorizontalAlignment="Center" VerticalAlignment="Center"/></Border><StackPanel Grid.Column="1" VerticalAlignment="Center" Margin="0,0,12,0"><TextBlock Text="网络级别身份验证（NLA）" FontWeight="Medium"/><TextBlock Style="{StaticResource Hint}" TextWrapping="Wrap" Text="建议启用"/></StackPanel><Grid Grid.Column="2" VerticalAlignment="Center"><ComboBox x:Name="Nla"/></Grid></Grid></Border><Border Style="{StaticResource SettingRow}"><Grid MinHeight="48"><Grid.ColumnDefinitions><ColumnDefinition Width="48"/><ColumnDefinition Width="4*"/><ColumnDefinition Width="1*"/></Grid.ColumnDefinitions><Border Grid.Column="0" Width="32" Height="32" CornerRadius="9" Background="{DynamicResource ThemeSubtle}" VerticalAlignment="Center" Margin="0,0,14,0"><TextBlock FontFamily="Segoe MDL2 Assets" FontSize="15" Foreground="{DynamicResource ThemeSecondary}" Text="&#xE8A9;" HorizontalAlignment="Center" VerticalAlignment="Center"/></Border><StackPanel Grid.Column="1" VerticalAlignment="Center" Margin="0,0,12,0"><TextBlock Text="安全层" FontWeight="Medium"/></StackPanel><Grid Grid.Column="2" VerticalAlignment="Center"><ComboBox x:Name="SecurityLayer"/></Grid></Grid></Border><Border Style="{StaticResource SettingRow}"><Grid MinHeight="48"><Grid.ColumnDefinitions><ColumnDefinition Width="48"/><ColumnDefinition Width="4*"/><ColumnDefinition Width="1*"/></Grid.ColumnDefinitions><Border Grid.Column="0" Width="32" Height="32" CornerRadius="9" Background="{DynamicResource ThemeSubtle}" VerticalAlignment="Center" Margin="0,0,14,0"><TextBlock FontFamily="Segoe MDL2 Assets" FontSize="15" Foreground="{DynamicResource ThemeSecondary}" Text="&#xE8C0;" HorizontalAlignment="Center" VerticalAlignment="Center"/></Border><StackPanel Grid.Column="1" VerticalAlignment="Center" Margin="0,0,12,0"><TextBlock Text="连接加密级别" FontWeight="Medium"/></StackPanel><Grid Grid.Column="2" VerticalAlignment="Center"><ComboBox x:Name="Encryption"/></Grid></Grid></Border><Border Style="{StaticResource SettingRow}"><Grid MinHeight="48"><Grid.ColumnDefinitions><ColumnDefinition Width="48"/><ColumnDefinition Width="4*"/><ColumnDefinition Width="1*"/></Grid.ColumnDefinitions><Border Grid.Column="0" Width="32" Height="32" CornerRadius="9" Background="{DynamicResource ThemeSubtle}" VerticalAlignment="Center" Margin="0,0,14,0"><TextBlock FontFamily="Segoe MDL2 Assets" FontSize="15" Foreground="{DynamicResource ThemeSecondary}" Text="&#xE8C0;" HorizontalAlignment="Center" VerticalAlignment="Center"/></Border><StackPanel Grid.Column="1" VerticalAlignment="Center" Margin="0,0,12,0"><TextBlock Text="始终要求密码" FontWeight="Medium"/></StackPanel><Grid Grid.Column="2" VerticalAlignment="Center"><ComboBox x:Name="PromptPassword"/></Grid></Grid></Border><WrapPanel HorizontalAlignment="Right" Margin="0,12,0,0"><Button x:Name="DefaultSecurity" Content="恢复未配置"/><Button x:Name="ReadSecurity" Content="重新读取"/><Button x:Name="ApplySecurity" Content="应用本组" Style="{StaticResource Primary}"/></WrapPanel><Border Style="{StaticResource SettingRow}"><Grid MinHeight="48"><Grid.ColumnDefinitions><ColumnDefinition Width="48"/><ColumnDefinition Width="4*"/><ColumnDefinition Width="1*"/></Grid.ColumnDefinitions><Border Grid.Column="0" Width="32" Height="32" CornerRadius="9" Background="{DynamicResource ThemeSubtle}" VerticalAlignment="Center" Margin="0,0,14,0"><TextBlock FontFamily="Segoe MDL2 Assets" FontSize="15" Foreground="{DynamicResource ThemeSecondary}" Text="&#xE77B;" HorizontalAlignment="Center" VerticalAlignment="Center"/></Border><StackPanel Grid.Column="1" VerticalAlignment="Center" Margin="0,0,12,0"><TextBlock Text="远程用户授权" FontWeight="Medium"/><TextBlock Style="{StaticResource Hint}" TextWrapping="Wrap" Text="通过 Windows 管理实际授权"/></StackPanel><Grid Grid.Column="2" VerticalAlignment="Center"><Button x:Name="OpenRemoteUsers" Content="系统远程桌面设置"/></Grid></Grid></Border></StackPanel></Border></StackPanel><StackPanel x:Name="HostSectionPower" Visibility="Collapsed"><Border Style="{StaticResource SettingGroup}"><StackPanel><DockPanel Margin="0,0,0,10"><Border CornerRadius="8" Width="28" Height="28" Background="{DynamicResource ThemeSelection}" Margin="0,0,9,0"><TextBlock FontFamily="Segoe MDL2 Assets" Text="&#xE7E8;" FontSize="15" Foreground="{DynamicResource ThemeAccent}" HorizontalAlignment="Center" VerticalAlignment="Center"/></Border><TextBlock Style="{StaticResource Heading}" Text="当前电源计划" VerticalAlignment="Center" Margin="0"/></DockPanel><Border Style="{StaticResource SettingRow}"><Grid MinHeight="48"><Grid.ColumnDefinitions><ColumnDefinition Width="48"/><ColumnDefinition Width="4*"/><ColumnDefinition Width="1*"/></Grid.ColumnDefinitions><Border Grid.Column="0" Width="32" Height="32" CornerRadius="9" Background="{DynamicResource ThemeSubtle}" VerticalAlignment="Center" Margin="0,0,14,0"><TextBlock FontFamily="Segoe MDL2 Assets" FontSize="15" Foreground="{DynamicResource ThemeSecondary}" Text="&#xE7E8;" HorizontalAlignment="Center" VerticalAlignment="Center"/></Border><StackPanel Grid.Column="1" VerticalAlignment="Center" Margin="0,0,12,0"><TextBlock Text="电源计划" FontWeight="Medium"/></StackPanel><Grid Grid.Column="2" VerticalAlignment="Center"><ComboBox x:Name="PowerPlan"/></Grid></Grid></Border><Border Style="{StaticResource SettingRow}"><Grid MinHeight="48"><Grid.ColumnDefinitions><ColumnDefinition Width="48"/><ColumnDefinition Width="4*"/><ColumnDefinition Width="1*"/></Grid.ColumnDefinitions><Border Grid.Column="0" Width="32" Height="32" CornerRadius="9" Background="{DynamicResource ThemeSubtle}" VerticalAlignment="Center" Margin="0,0,14,0"><TextBlock FontFamily="Segoe MDL2 Assets" FontSize="15" Foreground="{DynamicResource ThemeSecondary}" Text="&#xE8A7;" HorizontalAlignment="Center" VerticalAlignment="Center"/></Border><StackPanel Grid.Column="1" VerticalAlignment="Center" Margin="0,0,12,0"><TextBlock Text="接电时关闭屏幕" FontWeight="Medium"/></StackPanel><Grid Grid.Column="2" VerticalAlignment="Center"><ComboBox x:Name="MonitorTimeout"/></Grid></Grid></Border><Border Style="{StaticResource SettingRow}"><Grid MinHeight="48"><Grid.ColumnDefinitions><ColumnDefinition Width="48"/><ColumnDefinition Width="4*"/><ColumnDefinition Width="1*"/></Grid.ColumnDefinitions><Border Grid.Column="0" Width="32" Height="32" CornerRadius="9" Background="{DynamicResource ThemeSubtle}" VerticalAlignment="Center" Margin="0,0,14,0"><TextBlock FontFamily="Segoe MDL2 Assets" FontSize="15" Foreground="{DynamicResource ThemeSecondary}" Text="&#xE8E6;" HorizontalAlignment="Center" VerticalAlignment="Center"/></Border><StackPanel Grid.Column="1" VerticalAlignment="Center" Margin="0,0,12,0"><TextBlock Text="接电时睡眠" FontWeight="Medium"/></StackPanel><Grid Grid.Column="2" VerticalAlignment="Center"><ComboBox x:Name="SleepTimeout"/></Grid></Grid></Border><Border Style="{StaticResource SettingRow}"><Grid MinHeight="48"><Grid.ColumnDefinitions><ColumnDefinition Width="48"/><ColumnDefinition Width="4*"/><ColumnDefinition Width="1*"/></Grid.ColumnDefinitions><Border Grid.Column="0" Width="32" Height="32" CornerRadius="9" Background="{DynamicResource ThemeSubtle}" VerticalAlignment="Center" Margin="0,0,14,0"><TextBlock FontFamily="Segoe MDL2 Assets" FontSize="15" Foreground="{DynamicResource ThemeSecondary}" Text="&#xE8E7;" HorizontalAlignment="Center" VerticalAlignment="Center"/></Border><StackPanel Grid.Column="1" VerticalAlignment="Center" Margin="0,0,12,0"><TextBlock Text="接电时休眠" FontWeight="Medium"/></StackPanel><Grid Grid.Column="2" VerticalAlignment="Center"><ComboBox x:Name="HibernateTimeout"/></Grid></Grid></Border><TextBlock x:Name="PowerStatus" Style="{StaticResource Hint}" Text="尚未读取"/><WrapPanel HorizontalAlignment="Right" Margin="0,12,0,0"><Button x:Name="ReadPower" Content="重新读取"/><Button x:Name="ApplyPower" Content="应用电源设置" Style="{StaticResource Primary}"/></WrapPanel><Border Style="{StaticResource SettingRow}"><Grid MinHeight="48"><Grid.ColumnDefinitions><ColumnDefinition Width="48"/><ColumnDefinition Width="4*"/><ColumnDefinition Width="1*"/></Grid.ColumnDefinitions><Border Grid.Column="0" Width="32" Height="32" CornerRadius="9" Background="{DynamicResource ThemeSubtle}" VerticalAlignment="Center" Margin="0,0,14,0"><TextBlock FontFamily="Segoe MDL2 Assets" FontSize="15" Foreground="{DynamicResource ThemeSecondary}" Text="&#xE8B5;" HorizontalAlignment="Center" VerticalAlignment="Center"/></Border><StackPanel Grid.Column="1" VerticalAlignment="Center" Margin="0,0,12,0"><TextBlock Text="网卡节能" FontWeight="Medium"/><TextBlock Style="{StaticResource Hint}" TextWrapping="Wrap" Text="网卡驱动不同，通过系统工具调整"/></StackPanel><Grid Grid.Column="2" VerticalAlignment="Center"><Button x:Name="OpenDeviceManager" Content="打开设备管理器"/></Grid></Grid></Border></StackPanel></Border></StackPanel><StackPanel x:Name="HostSectionCheck" Visibility="Collapsed"><Border Style="{StaticResource SettingGroup}"><StackPanel><DockPanel LastChildFill="True" Margin="0,0,0,8"><WrapPanel DockPanel.Dock="Right" VerticalAlignment="Center"><Button x:Name="HostToggle" Content="查看原始报告"/><Button x:Name="HostExport" Content="导出报告"/><Button x:Name="RefreshHost" Content="检查" Style="{StaticResource Primary}"/></WrapPanel><DockPanel Margin="0,0,0,10"><Border CornerRadius="8" Width="28" Height="28" Background="{DynamicResource ThemeSelection}" Margin="0,0,9,0"><TextBlock FontFamily="Segoe MDL2 Assets" Text="&#xE9D9;" FontSize="15" Foreground="{DynamicResource ThemeAccent}" HorizontalAlignment="Center" VerticalAlignment="Center"/></Border><TextBlock Style="{StaticResource Heading}" Text="本机检查" VerticalAlignment="Center" Margin="0"/></DockPanel></DockPanel><UniformGrid Columns="3" Margin="0,0,0,12"><Border Background="{DynamicResource ThemeSurface}" BorderBrush="{DynamicResource ThemeLine}" BorderThickness="1" CornerRadius="9" Padding="15" Margin="0,0,8,0"><StackPanel><TextBlock Style="{StaticResource Hint}" TextWrapping="Wrap" Text="TCP 监听"/><TextBlock x:Name="TcpMetric" Text="—" FontSize="23" FontWeight="SemiBold" Margin="0,5,0,0"/></StackPanel></Border><Border Background="{DynamicResource ThemeSurface}" BorderBrush="{DynamicResource ThemeLine}" BorderThickness="1" CornerRadius="9" Padding="15" Margin="0,0,8,0"><StackPanel><TextBlock Style="{StaticResource Hint}" TextWrapping="Wrap" Text="UDP 绑定"/><TextBlock x:Name="UdpMetric" Text="—" FontSize="23" FontWeight="SemiBold" Margin="0,5,0,0"/></StackPanel></Border><Border Background="{DynamicResource ThemeSurface}" BorderBrush="{DynamicResource ThemeLine}" BorderThickness="1" CornerRadius="9" Padding="15" Margin="0,0,8,0"><StackPanel><TextBlock Style="{StaticResource Hint}" TextWrapping="Wrap" Text="已建立 TCP"/><TextBlock x:Name="ConnMetric" Text="—" FontSize="23" FontWeight="SemiBold" Margin="0,5,0,0"/></StackPanel></Border></UniformGrid><StackPanel x:Name="HostDetails"><Border Style="{StaticResource SettingRow}"><Grid MinHeight="39"><Grid.ColumnDefinitions><ColumnDefinition Width="48"/><ColumnDefinition Width="*"/><ColumnDefinition Width="1.3*"/></Grid.ColumnDefinitions><Border Grid.Column="0" Width="32" Height="32" CornerRadius="9" Background="{DynamicResource ThemeSubtle}" VerticalAlignment="Center" Margin="0,0,14,0"><TextBlock FontFamily="Segoe MDL2 Assets" FontSize="15" Foreground="{DynamicResource ThemeSecondary}" Text="&#xE9D9;" HorizontalAlignment="Center" VerticalAlignment="Center"/></Border><TextBlock Grid.Column="1" Text="远程桌面开关" Foreground="{DynamicResource ThemeSecondary}" VerticalAlignment="Center" Margin="0,4,10,4"/><TextBlock Grid.Column="2" x:Name="HostRdp" Text="—" FontWeight="Medium" VerticalAlignment="Center" Margin="0,4,0,4"/></Grid></Border><Border Style="{StaticResource SettingRow}"><Grid MinHeight="39"><Grid.ColumnDefinitions><ColumnDefinition Width="48"/><ColumnDefinition Width="*"/><ColumnDefinition Width="1.3*"/></Grid.ColumnDefinitions><Border Grid.Column="0" Width="32" Height="32" CornerRadius="9" Background="{DynamicResource ThemeSubtle}" VerticalAlignment="Center" Margin="0,0,14,0"><TextBlock FontFamily="Segoe MDL2 Assets" FontSize="15" Foreground="{DynamicResource ThemeSecondary}" Text="&#xE9D9;" HorizontalAlignment="Center" VerticalAlignment="Center"/></Border><TextBlock Grid.Column="1" Text="远程桌面服务" Foreground="{DynamicResource ThemeSecondary}" VerticalAlignment="Center" Margin="0,4,10,4"/><TextBlock Grid.Column="2" x:Name="HostService" Text="—" FontWeight="Medium" VerticalAlignment="Center" Margin="0,4,0,4"/></Grid></Border><Border Style="{StaticResource SettingRow}"><Grid MinHeight="39"><Grid.ColumnDefinitions><ColumnDefinition Width="48"/><ColumnDefinition Width="*"/><ColumnDefinition Width="1.3*"/></Grid.ColumnDefinitions><Border Grid.Column="0" Width="32" Height="32" CornerRadius="9" Background="{DynamicResource ThemeSubtle}" VerticalAlignment="Center" Margin="0,0,14,0"><TextBlock FontFamily="Segoe MDL2 Assets" FontSize="15" Foreground="{DynamicResource ThemeSecondary}" Text="&#xE9D9;" HorizontalAlignment="Center" VerticalAlignment="Center"/></Border><TextBlock Grid.Column="1" Text="监听端口" Foreground="{DynamicResource ThemeSecondary}" VerticalAlignment="Center" Margin="0,4,10,4"/><TextBlock Grid.Column="2" x:Name="HostPort" Text="—" FontWeight="Medium" VerticalAlignment="Center" Margin="0,4,0,4"/></Grid></Border><Border Style="{StaticResource SettingRow}"><Grid MinHeight="39"><Grid.ColumnDefinitions><ColumnDefinition Width="48"/><ColumnDefinition Width="*"/><ColumnDefinition Width="1.3*"/></Grid.ColumnDefinitions><Border Grid.Column="0" Width="32" Height="32" CornerRadius="9" Background="{DynamicResource ThemeSubtle}" VerticalAlignment="Center" Margin="0,0,14,0"><TextBlock FontFamily="Segoe MDL2 Assets" FontSize="15" Foreground="{DynamicResource ThemeSecondary}" Text="&#xE9D9;" HorizontalAlignment="Center" VerticalAlignment="Center"/></Border><TextBlock Grid.Column="1" Text="内置 TCP 入站规则" Foreground="{DynamicResource ThemeSecondary}" VerticalAlignment="Center" Margin="0,4,10,4"/><TextBlock Grid.Column="2" x:Name="HostTcpRule" Text="—" FontWeight="Medium" VerticalAlignment="Center" Margin="0,4,0,4"/></Grid></Border><Border Style="{StaticResource SettingRow}"><Grid MinHeight="39"><Grid.ColumnDefinitions><ColumnDefinition Width="48"/><ColumnDefinition Width="*"/><ColumnDefinition Width="1.3*"/></Grid.ColumnDefinitions><Border Grid.Column="0" Width="32" Height="32" CornerRadius="9" Background="{DynamicResource ThemeSubtle}" VerticalAlignment="Center" Margin="0,0,14,0"><TextBlock FontFamily="Segoe MDL2 Assets" FontSize="15" Foreground="{DynamicResource ThemeSecondary}" Text="&#xE9D9;" HorizontalAlignment="Center" VerticalAlignment="Center"/></Border><TextBlock Grid.Column="1" Text="内置 UDP 入站规则" Foreground="{DynamicResource ThemeSecondary}" VerticalAlignment="Center" Margin="0,4,10,4"/><TextBlock Grid.Column="2" x:Name="HostUdpRule" Text="—" FontWeight="Medium" VerticalAlignment="Center" Margin="0,4,0,4"/></Grid></Border><Border Style="{StaticResource SettingRow}"><Grid MinHeight="39"><Grid.ColumnDefinitions><ColumnDefinition Width="48"/><ColumnDefinition Width="*"/><ColumnDefinition Width="1.3*"/></Grid.ColumnDefinitions><Border Grid.Column="0" Width="32" Height="32" CornerRadius="9" Background="{DynamicResource ThemeSubtle}" VerticalAlignment="Center" Margin="0,0,14,0"><TextBlock FontFamily="Segoe MDL2 Assets" FontSize="15" Foreground="{DynamicResource ThemeSecondary}" Text="&#xE9D9;" HorizontalAlignment="Center" VerticalAlignment="Center"/></Border><TextBlock Grid.Column="1" Text="显卡" Foreground="{DynamicResource ThemeSecondary}" VerticalAlignment="Center" Margin="0,4,10,4"/><TextBlock Grid.Column="2" x:Name="HostGpu" Text="—" FontWeight="Medium" VerticalAlignment="Center" Margin="0,4,0,4"/></Grid></Border><Border Style="{StaticResource SettingRow}"><Grid MinHeight="39"><Grid.ColumnDefinitions><ColumnDefinition Width="48"/><ColumnDefinition Width="*"/><ColumnDefinition Width="1.3*"/></Grid.ColumnDefinitions><Border Grid.Column="0" Width="32" Height="32" CornerRadius="9" Background="{DynamicResource ThemeSubtle}" VerticalAlignment="Center" Margin="0,0,14,0"><TextBlock FontFamily="Segoe MDL2 Assets" FontSize="15" Foreground="{DynamicResource ThemeSecondary}" Text="&#xE9D9;" HorizontalAlignment="Center" VerticalAlignment="Center"/></Border><TextBlock Grid.Column="1" Text="检查时间" Foreground="{DynamicResource ThemeSecondary}" VerticalAlignment="Center" Margin="0,4,10,4"/><TextBlock Grid.Column="2" x:Name="HostChecked" Text="—" FontWeight="Medium" VerticalAlignment="Center" Margin="0,4,0,4"/></Grid></Border><TextBlock x:Name="HostNotice" Text="监听和防火墙规则不等于端到端可达。" Foreground="{DynamicResource ThemeSecondary}" FontSize="11" Margin="0,10,0,0"/></StackPanel><TextBox x:Name="HostReport" Style="{StaticResource Report}" Height="290" Visibility="Collapsed"/></StackPanel></Border></StackPanel></StackPanel></ScrollViewer></DockPanel></TabItem><TabItem><TabItem.Header><StackPanel Orientation="Horizontal" VerticalAlignment="Center"><Border Width="28" Height="28" CornerRadius="7" Background="{DynamicResource ThemeSelection}" Margin="0,0,11,0"><TextBlock FontFamily="Segoe MDL2 Assets" FontSize="16" Foreground="{DynamicResource ThemeAccent}" Text="&#xE8A5;" HorizontalAlignment="Center" VerticalAlignment="Center"/></Border><TextBlock Text="控制端" VerticalAlignment="Center" FontSize="13"/></StackPanel></TabItem.Header><DockPanel Margin="16,12,16,8" MaxWidth="1280" LastChildFill="True"><Border DockPanel.Dock="Top" Background="Transparent" BorderBrush="{DynamicResource ThemeLine}" BorderThickness="0,0,0,1" CornerRadius="0" Padding="0" Margin="0,0,0,10"><WrapPanel Margin="0"><Button x:Name="ClientNavRecords" Content="连接记录" Style="{StaticResource SectionTab}"/><Button x:Name="ClientNavDisplay" Content="显示设置" Style="{StaticResource SectionTab}"/><Button x:Name="ClientNavPerformance" Content="性能设置" Style="{StaticResource SectionTab}"/><Button x:Name="ClientNavResources" Content="资源重定向" Style="{StaticResource SectionTab}"/><Button x:Name="ClientNavSecurity" Content="安全与操作" Style="{StaticResource SectionTab}"/></WrapPanel></Border><Border x:Name="ClientProfileFooter" DockPanel.Dock="Bottom" Visibility="Collapsed"><Border Style="{StaticResource Card}"><StackPanel><DockPanel Margin="0,0,0,10"><Border CornerRadius="8" Width="28" Height="28" Background="{DynamicResource ThemeSelection}" Margin="0,0,9,0"><TextBlock FontFamily="Segoe MDL2 Assets" Text="&#xE74E;" FontSize="15" Foreground="{DynamicResource ThemeAccent}" HorizontalAlignment="Center" VerticalAlignment="Center"/></Border><TextBlock Style="{StaticResource Heading}" Text="使用连接配置" VerticalAlignment="Center" Margin="0"/></DockPanel><UniformGrid Columns="4" Margin="-4,8,-4,0">
<Button x:Name="ProfileRemove" Content="删除独立配置" Tag="&#xE74D;" ContentTemplate="{StaticResource ToolLabel}" HorizontalAlignment="Stretch" Padding="5,7" Margin="4,4"/>
<Button x:Name="ExportRdp" Content="导出 .rdp" Tag="&#xE896;" ContentTemplate="{StaticResource ToolLabel}" HorizontalAlignment="Stretch" Padding="5,7" Margin="4,4"/>
<Button x:Name="ProfileSave" Content="保存连接配置" Tag="&#xE74E;" ContentTemplate="{StaticResource ToolLabel}" HorizontalAlignment="Stretch" Padding="5,7" Margin="4,4"/>
<Button x:Name="RdpConnectAddress" Content="按当前配置连接" Style="{StaticResource Primary}" Tag="&#xE8A7;" ContentTemplate="{StaticResource ToolLabel}" HorizontalAlignment="Stretch" Padding="5,7" Margin="4,4"/></UniformGrid></StackPanel></Border></Border><ScrollViewer x:Name="ClientScroll" VerticalScrollBarVisibility="Auto" HorizontalScrollBarVisibility="Disabled" Padding="0,0,14,0"><StackPanel><StackPanel x:Name="ClientSectionRecords" Visibility="Visible">
<Border x:Name="ClientRecordsModule" Style="{StaticResource Card}" Padding="18" Margin="0,0,0,12">
<Grid x:Name="ClientRecordsLayout" HorizontalAlignment="Stretch">
<Grid.RowDefinitions><RowDefinition Height="Auto"/><RowDefinition Height="16"/><RowDefinition Height="Auto"/></Grid.RowDefinitions>
<Grid x:Name="ClientRecordsMain" Grid.Row="0" HorizontalAlignment="Stretch">
<Grid.ColumnDefinitions><ColumnDefinition Width="1.08*"/><ColumnDefinition Width="16"/><ColumnDefinition Width="0.96*"/></Grid.ColumnDefinitions>
<Border x:Name="ClientRecordsLeft" Grid.Column="0" VerticalAlignment="Stretch" Padding="0" Margin="0" MinHeight="360">
<Grid>
<Grid.RowDefinitions><RowDefinition Height="Auto"/><RowDefinition Height="Auto"/><RowDefinition Height="*"/></Grid.RowDefinitions>
<DockPanel Grid.Row="0" LastChildFill="True" Margin="0,0,0,10">
<Button DockPanel.Dock="Right" x:Name="RdpRefresh" Content="刷新" Margin="0" VerticalAlignment="Center" Height="34" MinWidth="64" Padding="10,5"/>
<TextBlock DockPanel.Dock="Right" x:Name="RdpRecordsStatus" Text="正在读取连接记录…" Style="{StaticResource Hint}" VerticalAlignment="Center" TextAlignment="Right" TextWrapping="Wrap" MaxWidth="190" Margin="0,0,12,0"/>
<StackPanel VerticalAlignment="Center"><TextBlock Text="连接记录" Style="{StaticResource Heading}" Margin="0"/><TextBlock Text="选择电脑，查看信息或直接连接。" Style="{StaticResource Hint}"/></StackPanel>
</DockPanel>
<DockPanel Grid.Row="1" Margin="0,0,0,10">
<Button DockPanel.Dock="Right" x:Name="ProfileNew" Content="＋ 新建连接" Style="{StaticResource Primary}" Margin="8,0,0,0" Height="34" MinWidth="98" Padding="12,5"/>
<TextBox x:Name="ProfileSearch" ToolTip="搜索电脑名称、远程地址或登录账号" Height="36" VerticalContentAlignment="Center"/>
</DockPanel>
<Grid Grid.Row="2" MinHeight="260">
<Border x:Name="RdpGridFrame" Background="{DynamicResource ThemeSurface}" BorderBrush="{DynamicResource ThemeLine}" BorderThickness="1" CornerRadius="10" ClipToBounds="True">
<DataGrid x:Name="RdpGrid" MinHeight="260" VerticalAlignment="Stretch" AutoGenerateColumns="False" IsReadOnly="True" CanUserAddRows="False" CanUserDeleteRows="False" CanUserResizeColumns="True" CanUserReorderColumns="False" SelectionMode="Single" SelectionUnit="FullRow" HeadersVisibility="Column" GridLinesVisibility="Horizontal" HorizontalGridLinesBrush="{DynamicResource ThemeLine}" BorderThickness="0" Background="{DynamicResource ThemeSurface}" RowBackground="{DynamicResource ThemeSurface}" AlternatingRowBackground="{DynamicResource ThemeSubtle}" RowHeight="44" ColumnHeaderHeight="40" FontSize="12" ScrollViewer.HorizontalScrollBarVisibility="Disabled" ScrollViewer.VerticalScrollBarVisibility="Auto">
<DataGrid.ColumnHeaderStyle><Style TargetType="DataGridColumnHeader"><Setter Property="HorizontalContentAlignment" Value="Center"/><Setter Property="VerticalContentAlignment" Value="Center"/><Setter Property="Padding" Value="6,0"/><Setter Property="FontWeight" Value="SemiBold"/></Style></DataGrid.ColumnHeaderStyle>
<DataGrid.Columns>
<DataGridTemplateColumn Header="名称 / 备注" Width="1.05*" MinWidth="88">
<DataGridTemplateColumn.CellTemplate><DataTemplate><TextBlock Text="{Binding Alias}" ToolTip="{Binding Alias}" TextTrimming="CharacterEllipsis" VerticalAlignment="Center" Margin="8,0"/></DataTemplate></DataGridTemplateColumn.CellTemplate>
</DataGridTemplateColumn>
<DataGridTemplateColumn Header="远程地址" Width="1.10*" MinWidth="92">
<DataGridTemplateColumn.CellTemplate><DataTemplate><TextBlock Text="{Binding Address}" ToolTip="{Binding Address}" TextTrimming="CharacterEllipsis" VerticalAlignment="Center" Margin="8,0"/></DataTemplate></DataGridTemplateColumn.CellTemplate>
</DataGridTemplateColumn>
<DataGridTemplateColumn Header="登录账号" Width="1.50*" MinWidth="135">
<DataGridTemplateColumn.CellTemplate><DataTemplate><TextBlock Text="{Binding UserName}" ToolTip="{Binding UserName}" TextTrimming="CharacterEllipsis" VerticalAlignment="Center" Margin="8,0"/></DataTemplate></DataGridTemplateColumn.CellTemplate>
</DataGridTemplateColumn>
<DataGridTemplateColumn Header="凭据" Width="72" MinWidth="64">
<DataGridTemplateColumn.CellTemplate><DataTemplate><TextBlock Text="{Binding CredentialState}" TextAlignment="Center" VerticalAlignment="Center" Margin="4,0"/></DataTemplate></DataGridTemplateColumn.CellTemplate>
</DataGridTemplateColumn>
</DataGrid.Columns>
</DataGrid>
</Border>
<StackPanel x:Name="RdpEmptyState" Visibility="Collapsed" IsHitTestVisible="False" HorizontalAlignment="Center" VerticalAlignment="Center" Margin="12">
<TextBlock Text="暂无连接记录" x:Name="RdpEmptyStateTitle" FontSize="14" FontWeight="SemiBold" Foreground="{DynamicResource ThemeSecondary}" TextAlignment="Center"/>
<TextBlock Text="点击“新建连接”添加第一台远程设备。" x:Name="RdpEmptyStateHint" Style="{StaticResource Hint}" TextAlignment="Center" Margin="0,6,0,0"/>
</StackPanel>
</Grid>
</Grid>
</Border>
<Border x:Name="ClientRecordsRight" Grid.Column="2" Background="{DynamicResource ThemeSubtle}" BorderBrush="{DynamicResource ThemeLine}" BorderThickness="1" CornerRadius="12" Padding="14" VerticalAlignment="Stretch" MinHeight="360">
<Grid VerticalAlignment="Center">
<Grid.RowDefinitions><RowDefinition Height="Auto"/><RowDefinition Height="Auto"/><RowDefinition Height="Auto"/><RowDefinition Height="Auto"/></Grid.RowDefinitions>
<StackPanel Grid.Row="0" HorizontalAlignment="Center">
<TextBlock Text="所选设备" FontSize="12" FontWeight="SemiBold" Foreground="{DynamicResource ThemeSecondary}" TextAlignment="Center" Margin="0,0,0,4"/>
<TextBlock x:Name="RdpSelection" Text="尚未选择设备" FontSize="19" FontWeight="SemiBold" TextAlignment="Center" TextWrapping="Wrap" HorizontalAlignment="Center"/>
<TextBlock x:Name="RdpCredentialHint" Text="选择设备查看连接信息。" Style="{StaticResource Hint}" Margin="0,4,0,0" TextAlignment="Center" TextWrapping="Wrap" HorizontalAlignment="Center"/>
</StackPanel>
<Border Grid.Row="1" Height="1" Background="{DynamicResource ThemeLine}" Margin="0,10,0,8"/>
<Grid x:Name="RdpDetailGrid" Grid.Row="2" HorizontalAlignment="Stretch">
<Grid.RowDefinitions><RowDefinition Height="Auto"/><RowDefinition Height="Auto"/><RowDefinition Height="Auto"/></Grid.RowDefinitions>
<Grid.ColumnDefinitions><ColumnDefinition Width="*"/><ColumnDefinition Width="*"/></Grid.ColumnDefinitions>
<Border Grid.Row="0" Grid.Column="0" Background="{DynamicResource ThemeSurface}" BorderBrush="{DynamicResource ThemeLine}" BorderThickness="1" CornerRadius="9" Padding="8,7" Margin="3" MinHeight="64">
<StackPanel VerticalAlignment="Center"><TextBlock Text="远程地址" Style="{StaticResource Hint}" TextAlignment="Center" Margin="0,0,0,4"/><TextBlock x:Name="RdpDetailAddress" Text="—" FontWeight="SemiBold" TextAlignment="Center" TextWrapping="Wrap" TextTrimming="CharacterEllipsis" MaxHeight="40" ToolTip="{Binding Text,RelativeSource={RelativeSource Self}}"/></StackPanel>
</Border>
<Border Grid.Row="0" Grid.Column="1" Background="{DynamicResource ThemeSurface}" BorderBrush="{DynamicResource ThemeLine}" BorderThickness="1" CornerRadius="9" Padding="8,7" Margin="3" MinHeight="64">
<StackPanel VerticalAlignment="Center"><TextBlock Text="登录账号" Style="{StaticResource Hint}" TextAlignment="Center" Margin="0,0,0,4"/><TextBlock x:Name="RdpDetailUserName" Text="—" FontWeight="SemiBold" TextAlignment="Center" TextWrapping="Wrap" TextTrimming="CharacterEllipsis" MaxHeight="40" ToolTip="{Binding Text,RelativeSource={RelativeSource Self}}"/></StackPanel>
</Border>
<Border Grid.Row="1" Grid.Column="0" Background="{DynamicResource ThemeSurface}" BorderBrush="{DynamicResource ThemeLine}" BorderThickness="1" CornerRadius="9" Padding="8,7" Margin="3" MinHeight="64">
<StackPanel VerticalAlignment="Center"><TextBlock Text="凭据状态" Style="{StaticResource Hint}" TextAlignment="Center" Margin="0,0,0,4"/><TextBlock x:Name="RdpDetailCredential" Text="—" FontWeight="SemiBold" TextAlignment="Center" TextWrapping="Wrap"/></StackPanel>
</Border>
<Border Grid.Row="1" Grid.Column="1" Background="{DynamicResource ThemeSurface}" BorderBrush="{DynamicResource ThemeLine}" BorderThickness="1" CornerRadius="9" Padding="8,7" Margin="3" MinHeight="64">
<StackPanel VerticalAlignment="Center"><TextBlock Text="连接配置" Style="{StaticResource Hint}" TextAlignment="Center" Margin="0,0,0,4"/><TextBlock x:Name="RdpDetailProfile" Text="—" FontWeight="SemiBold" TextAlignment="Center" TextWrapping="Wrap"/></StackPanel>
</Border>
<Border x:Name="RdpDetailHistoryTile" Grid.Row="2" Grid.Column="0" Grid.ColumnSpan="2" Background="{DynamicResource ThemeSurface}" BorderBrush="{DynamicResource ThemeLine}" BorderThickness="1" CornerRadius="9" Padding="8,6" Margin="3" MinHeight="54">
<StackPanel VerticalAlignment="Center"><TextBlock Text="历史记录" Style="{StaticResource Hint}" TextAlignment="Center" Margin="0,0,0,3"/><TextBlock x:Name="RdpDetailHistory" Text="—" FontWeight="SemiBold" TextAlignment="Center" TextWrapping="Wrap"/></StackPanel>
</Border>
</Grid>
<StackPanel Grid.Row="3" HorizontalAlignment="Center" Margin="0,8,0,0">
<TextBlock x:Name="RdpDetailConnectHint" Text="选择设备后可查看详情并连接。" Style="{StaticResource Hint}" TextWrapping="Wrap" TextAlignment="Center" HorizontalAlignment="Center" Margin="0,0,0,6" MaxWidth="320"/>
<WrapPanel HorizontalAlignment="Center">
<Button x:Name="RdpConnectSelected" Content="连接" Style="{StaticResource Primary}" IsEnabled="False" MinWidth="84" Height="34" Padding="12,5" Margin="0,0,6,0"/>
<Button x:Name="RdpUseAddress" Content="编辑配置" IsEnabled="False" MinWidth="84" Height="34" Padding="12,5" Margin="0"/>
</WrapPanel>
</StackPanel>
</Grid>
</Border>
</Grid>
<Grid x:Name="ClientRecordsTools" Grid.Row="2" HorizontalAlignment="Stretch">
<Grid.ColumnDefinitions><ColumnDefinition Width="*"/><ColumnDefinition Width="*"/></Grid.ColumnDefinitions>
<Border x:Name="ClientUdpCard" Grid.Column="0" Background="{DynamicResource ThemeSurface}" BorderBrush="{DynamicResource ThemeLine}" BorderThickness="1" CornerRadius="12" Padding="16" Margin="0,0,8,0" MinHeight="232">
<Grid>
<Grid.RowDefinitions><RowDefinition Height="Auto"/><RowDefinition Height="Auto"/><RowDefinition Height="*"/><RowDefinition Height="Auto"/></Grid.RowDefinitions>
<StackPanel Grid.Row="0">
<TextBlock Text="本机客户端策略" Style="{StaticResource Heading}" Margin="0,0,0,2"/>
<TextBlock Text="仅影响本机发起的 RDP 连接。" Style="{StaticResource Hint}" TextWrapping="Wrap"/>
</StackPanel>
<Border Grid.Row="1" Background="{DynamicResource ThemeSubtle}" BorderBrush="{DynamicResource ThemeLine}" BorderThickness="1" CornerRadius="9" Padding="11,9" Margin="0,10,0,0">
<Grid x:Name="ClientUdpLayout"><Grid.ColumnDefinitions><ColumnDefinition Width="*"/><ColumnDefinition Width="Auto"/></Grid.ColumnDefinitions>
<StackPanel VerticalAlignment="Center" Margin="0,0,10,0">
<TextBlock Text="UDP 传输" FontWeight="SemiBold"/>
<TextBlock x:Name="ClientUdpDescription" Text="设置本机连接的 UDP 方式。" Style="{StaticResource Hint}" TextWrapping="Wrap" Margin="0,3,0,0"/>
</StackPanel>
<ComboBox x:Name="ClientUdp" Grid.Column="1" MinWidth="150" MaxWidth="190" HorizontalAlignment="Right" VerticalAlignment="Center"/>
</Grid>
</Border>
<TextBlock x:Name="ClientUdpApplyHint" Grid.Row="2" Text="修改后点击“应用策略”。" Style="{StaticResource Hint}" TextWrapping="Wrap" VerticalAlignment="Center" Margin="0,8,0,6"/>
<StackPanel Grid.Row="3" Orientation="Horizontal" HorizontalAlignment="Right">
<Button x:Name="ApplyClient" Content="应用策略" Style="{StaticResource Primary}" Margin="0,0,8,0" Height="34" Padding="12,5"/>
<Button x:Name="ReloadClient" Content="重新读取" Margin="0" Height="34" Padding="12,5"/>
</StackPanel>
</Grid>
</Border>
<Border x:Name="ClientCleanupCard" Grid.Column="1" Background="{DynamicResource ThemeSurface}" BorderBrush="{DynamicResource ThemeLine}" BorderThickness="1" CornerRadius="12" Padding="16" Margin="8,0,0,0" MinHeight="232">
<Grid>
<Grid.RowDefinitions><RowDefinition Height="Auto"/><RowDefinition Height="*"/><RowDefinition Height="Auto"/></Grid.RowDefinitions>
<StackPanel Grid.Row="0">
<TextBlock Text="记录维护" Style="{StaticResource Heading}" Margin="0,0,0,2"/>
<TextBlock x:Name="ClientRecordsHelp" Text="仅清理本机 RDP 客户端记录。" Style="{StaticResource Hint}" TextWrapping="Wrap"/>
</StackPanel>
<StackPanel Grid.Row="1" Margin="0,9,0,9">
<Border Background="{DynamicResource ThemeSubtle}" BorderBrush="{DynamicResource ThemeLine}" BorderThickness="1" CornerRadius="8" Padding="9,7" Margin="0,0,0,5">
<Grid><Grid.ColumnDefinitions><ColumnDefinition Width="140"/><ColumnDefinition Width="*"/></Grid.ColumnDefinitions>
<CheckBox x:Name="RdpCleanCred" Content="已保存凭据" VerticalAlignment="Center" HorizontalAlignment="Left"/>
<TextBlock x:Name="RdpCleanCredHelp" Grid.Column="1" Text="删除本机保存的登录凭据。" Style="{StaticResource Hint}" TextWrapping="Wrap" Margin="8,0,0,0"/>
</Grid>
</Border>
<Border Background="{DynamicResource ThemeSubtle}" BorderBrush="{DynamicResource ThemeLine}" BorderThickness="1" CornerRadius="8" Padding="9,7" Margin="0,0,0,5">
<Grid><Grid.ColumnDefinitions><ColumnDefinition Width="140"/><ColumnDefinition Width="*"/></Grid.ColumnDefinitions>
<CheckBox x:Name="RdpCleanHistory" Content="历史地址和用户名" VerticalAlignment="Center" HorizontalAlignment="Left"/>
<TextBlock x:Name="RdpCleanHistoryHelp" Grid.Column="1" Text="清除地址和用户名历史。" Style="{StaticResource Hint}" TextWrapping="Wrap" Margin="8,0,0,0"/>
</Grid>
</Border>
<Border Background="{DynamicResource ThemeSubtle}" BorderBrush="{DynamicResource ThemeLine}" BorderThickness="1" CornerRadius="8" Padding="9,7" Margin="0">
<Grid><Grid.ColumnDefinitions><ColumnDefinition Width="140"/><ColumnDefinition Width="*"/></Grid.ColumnDefinitions>
<CheckBox x:Name="RdpCleanDefault" Content="默认连接文件" VerticalAlignment="Center" HorizontalAlignment="Left"/>
<TextBlock x:Name="RdpCleanDefaultHelp" Grid.Column="1" Text="删除 Default.rdp，重置设置。" Style="{StaticResource Hint}" TextWrapping="Wrap" Margin="8,0,0,0"/>
</Grid>
</Border>
</StackPanel>
<WrapPanel Grid.Row="2" HorizontalAlignment="Center" VerticalAlignment="Center">
<Button x:Name="RdpDeleteSelected" Content="清理选中记录" IsEnabled="False" Foreground="#B42318" BorderBrush="#E6B9B4" MinWidth="116" Height="36" Padding="8,5" Margin="0,0,8,0" HorizontalContentAlignment="Center"/>
<Button x:Name="RdpDeleteAll" Content="清理全部记录" IsEnabled="False" Foreground="#B42318" BorderBrush="#E6B9B4" MinWidth="116" Height="36" Padding="8,5" Margin="0" HorizontalContentAlignment="Center"/>
</WrapPanel>
</Grid>
</Border>
</Grid>
</Grid>
</Border>
</StackPanel><StackPanel x:Name="ClientSectionDisplay" Visibility="Collapsed"><Border Style="{StaticResource SettingGroup}"><StackPanel><DockPanel Margin="0,0,0,10"><Border CornerRadius="8" Width="28" Height="28" Background="{DynamicResource ThemeSelection}" Margin="0,0,9,0"><TextBlock FontFamily="Segoe MDL2 Assets" Text="&#xE713;" FontSize="15" Foreground="{DynamicResource ThemeAccent}" HorizontalAlignment="Center" VerticalAlignment="Center"/></Border><TextBlock Style="{StaticResource Heading}" Text="连接配置" VerticalAlignment="Center" Margin="0"/></DockPanel><Border Style="{StaticResource SettingRow}"><Grid MinHeight="47"><Grid.ColumnDefinitions><ColumnDefinition Width="48"/><ColumnDefinition Width="4*"/><ColumnDefinition Width="1*"/></Grid.ColumnDefinitions><Border Grid.Column="0" Width="32" Height="32" CornerRadius="9" Background="{DynamicResource ThemeSubtle}" VerticalAlignment="Center" Margin="0,0,14,0"><TextBlock FontFamily="Segoe MDL2 Assets" FontSize="15" Foreground="{DynamicResource ThemeSecondary}" Text="&#xE8D2;" HorizontalAlignment="Center" VerticalAlignment="Center"/></Border><StackPanel Grid.Column="1" VerticalAlignment="Center" Margin="0,4,12,4"><TextBlock Text="名称 / 备注" FontWeight="Medium"/></StackPanel><Grid Grid.Column="2" VerticalAlignment="Center"><TextBox x:Name="ProfileAlias" Text=""/></Grid></Grid></Border><Border Style="{StaticResource SettingRow}"><Grid MinHeight="47"><Grid.ColumnDefinitions><ColumnDefinition Width="48"/><ColumnDefinition Width="4*"/><ColumnDefinition Width="1*"/></Grid.ColumnDefinitions><Border Grid.Column="0" Width="32" Height="32" CornerRadius="9" Background="{DynamicResource ThemeSubtle}" VerticalAlignment="Center" Margin="0,0,14,0"><TextBlock FontFamily="Segoe MDL2 Assets" FontSize="15" Foreground="{DynamicResource ThemeSecondary}" Text="&#xE8C7;" HorizontalAlignment="Center" VerticalAlignment="Center"/></Border><StackPanel Grid.Column="1" VerticalAlignment="Center" Margin="0,4,12,4"><TextBlock Text="收藏连接" FontWeight="Medium"/></StackPanel><Grid Grid.Column="2" VerticalAlignment="Center"><CheckBox x:Name="ProfileFavorite" Style="{StaticResource SettingToggle}" IsChecked="False" HorizontalAlignment="Right" VerticalAlignment="Center"/></Grid></Grid></Border><Border Style="{StaticResource SettingRow}"><Grid MinHeight="47"><Grid.ColumnDefinitions><ColumnDefinition Width="48"/><ColumnDefinition Width="4*"/><ColumnDefinition Width="1*"/></Grid.ColumnDefinitions><Border Grid.Column="0" Width="32" Height="32" CornerRadius="9" Background="{DynamicResource ThemeSubtle}" VerticalAlignment="Center" Margin="0,0,14,0"><TextBlock FontFamily="Segoe MDL2 Assets" FontSize="15" Foreground="{DynamicResource ThemeSecondary}" Text="&#xE77B;" HorizontalAlignment="Center" VerticalAlignment="Center"/></Border><StackPanel Grid.Column="1" VerticalAlignment="Center" Margin="0,4,12,4"><TextBlock Text="登录账号提示" FontWeight="Medium"/><TextBlock Style="{StaticResource Hint}" TextWrapping="Wrap" Text="仅写入 .rdp 用户名字段，不保存密码"/></StackPanel><Grid Grid.Column="2" VerticalAlignment="Center"><TextBox x:Name="ProfileUserName" Text=""/></Grid></Grid></Border><TextBlock x:Name="ProfileState" Text="新建配置" Style="{StaticResource Hint}"/></StackPanel></Border><Border Style="{StaticResource SettingGroup}"><StackPanel><DockPanel Margin="0,0,0,10"><Border CornerRadius="8" Width="28" Height="28" Background="{DynamicResource ThemeSelection}" Margin="0,0,9,0"><TextBlock FontFamily="Segoe MDL2 Assets" Text="&#xE7F4;" FontSize="15" Foreground="{DynamicResource ThemeAccent}" HorizontalAlignment="Center" VerticalAlignment="Center"/></Border><TextBlock Style="{StaticResource Heading}" Text="显示设置" VerticalAlignment="Center" Margin="0"/></DockPanel><TextBlock Style="{StaticResource Hint}" TextWrapping="Wrap" Text="本机独立配置，不修改 Windows 全局显示参数。"/><Border Style="{StaticResource SettingRow}"><Grid MinHeight="49"><Grid.ColumnDefinitions><ColumnDefinition Width="48"/><ColumnDefinition Width="4*"/><ColumnDefinition Width="1*"/></Grid.ColumnDefinitions><Border Grid.Column="0" Width="32" Height="32" CornerRadius="9" Background="{DynamicResource ThemeSubtle}" VerticalAlignment="Center" Margin="0,0,14,0"><TextBlock FontFamily="Segoe MDL2 Assets" FontSize="15" Foreground="{DynamicResource ThemeSecondary}" Text="&#xE8EC;" HorizontalAlignment="Center" VerticalAlignment="Center"/></Border><StackPanel Grid.Column="1" VerticalAlignment="Center" Margin="0,0,12,0"><TextBlock Text="目标地址" FontWeight="Medium"/></StackPanel><Grid Grid.Column="2" VerticalAlignment="Center"><TextBox x:Name="ProfileAddress" Text=""/></Grid></Grid></Border><Border Style="{StaticResource SettingRow}"><Grid MinHeight="49"><Grid.ColumnDefinitions><ColumnDefinition Width="48"/><ColumnDefinition Width="4*"/><ColumnDefinition Width="1*"/></Grid.ColumnDefinitions><Border Grid.Column="0" Width="32" Height="32" CornerRadius="9" Background="{DynamicResource ThemeSubtle}" VerticalAlignment="Center" Margin="0,0,14,0"><TextBlock FontFamily="Segoe MDL2 Assets" FontSize="15" Foreground="{DynamicResource ThemeSecondary}" Text="&#xE8A7;" HorizontalAlignment="Center" VerticalAlignment="Center"/></Border><StackPanel Grid.Column="1" VerticalAlignment="Center" Margin="0,0,12,0"><TextBlock Text="显示模式" FontWeight="Medium"/></StackPanel><Grid Grid.Column="2" VerticalAlignment="Center"><ComboBox x:Name="DisplayMode"/></Grid></Grid></Border><Border Style="{StaticResource SettingRow}"><Grid MinHeight="49"><Grid.ColumnDefinitions><ColumnDefinition Width="48"/><ColumnDefinition Width="4*"/><ColumnDefinition Width="1*"/></Grid.ColumnDefinitions><Border Grid.Column="0" Width="32" Height="32" CornerRadius="9" Background="{DynamicResource ThemeSubtle}" VerticalAlignment="Center" Margin="0,0,14,0"><TextBlock FontFamily="Segoe MDL2 Assets" FontSize="15" Foreground="{DynamicResource ThemeSecondary}" Text="&#xE8E1;" HorizontalAlignment="Center" VerticalAlignment="Center"/></Border><StackPanel Grid.Column="1" VerticalAlignment="Center" Margin="0,0,12,0"><TextBlock Text="分辨率" FontWeight="Medium"/></StackPanel><Grid Grid.Column="2" VerticalAlignment="Center"><ComboBox x:Name="Resolution"/></Grid></Grid></Border><Border Style="{StaticResource SettingRow}"><Grid MinHeight="49"><Grid.ColumnDefinitions><ColumnDefinition Width="48"/><ColumnDefinition Width="4*"/><ColumnDefinition Width="1*"/></Grid.ColumnDefinitions><Border Grid.Column="0" Width="32" Height="32" CornerRadius="9" Background="{DynamicResource ThemeSubtle}" VerticalAlignment="Center" Margin="0,0,14,0"><TextBlock FontFamily="Segoe MDL2 Assets" FontSize="15" Foreground="{DynamicResource ThemeSecondary}" Text="&#xE8B7;" HorizontalAlignment="Center" VerticalAlignment="Center"/></Border><StackPanel Grid.Column="1" VerticalAlignment="Center" Margin="0,0,12,0"><TextBlock Text="自定义宽度" FontWeight="Medium"/></StackPanel><Grid Grid.Column="2" VerticalAlignment="Center"><TextBox x:Name="CustomWidth" Text="2560"/></Grid></Grid></Border><Border Style="{StaticResource SettingRow}"><Grid MinHeight="49"><Grid.ColumnDefinitions><ColumnDefinition Width="48"/><ColumnDefinition Width="4*"/><ColumnDefinition Width="1*"/></Grid.ColumnDefinitions><Border Grid.Column="0" Width="32" Height="32" CornerRadius="9" Background="{DynamicResource ThemeSubtle}" VerticalAlignment="Center" Margin="0,0,14,0"><TextBlock FontFamily="Segoe MDL2 Assets" FontSize="15" Foreground="{DynamicResource ThemeSecondary}" Text="&#xE8B7;" HorizontalAlignment="Center" VerticalAlignment="Center"/></Border><StackPanel Grid.Column="1" VerticalAlignment="Center" Margin="0,0,12,0"><TextBlock Text="自定义高度" FontWeight="Medium"/></StackPanel><Grid Grid.Column="2" VerticalAlignment="Center"><TextBox x:Name="CustomHeight" Text="1440"/></Grid></Grid></Border><Border Style="{StaticResource SettingRow}"><Grid MinHeight="49"><Grid.ColumnDefinitions><ColumnDefinition Width="48"/><ColumnDefinition Width="4*"/><ColumnDefinition Width="1*"/></Grid.ColumnDefinitions><Border Grid.Column="0" Width="32" Height="32" CornerRadius="9" Background="{DynamicResource ThemeSubtle}" VerticalAlignment="Center" Margin="0,0,14,0"><TextBlock FontFamily="Segoe MDL2 Assets" FontSize="15" Foreground="{DynamicResource ThemeSecondary}" Text="&#xE91B;" HorizontalAlignment="Center" VerticalAlignment="Center"/></Border><StackPanel Grid.Column="1" VerticalAlignment="Center" Margin="0,0,12,0"><TextBlock Text="颜色深度" FontWeight="Medium"/></StackPanel><Grid Grid.Column="2" VerticalAlignment="Center"><ComboBox x:Name="ColorDepth"/></Grid></Grid></Border><Border Style="{StaticResource SettingRow}"><Grid MinHeight="49"><Grid.ColumnDefinitions><ColumnDefinition Width="48"/><ColumnDefinition Width="4*"/><ColumnDefinition Width="1*"/></Grid.ColumnDefinitions><Border Grid.Column="0" Width="32" Height="32" CornerRadius="9" Background="{DynamicResource ThemeSubtle}" VerticalAlignment="Center" Margin="0,0,14,0"><TextBlock FontFamily="Segoe MDL2 Assets" FontSize="15" Foreground="{DynamicResource ThemeSecondary}" Text="&#xE8A5;" HorizontalAlignment="Center" VerticalAlignment="Center"/></Border><StackPanel Grid.Column="1" VerticalAlignment="Center" Margin="0,0,12,0"><TextBlock Text="缩放方式" FontWeight="Medium"/></StackPanel><Grid Grid.Column="2" VerticalAlignment="Center"><ComboBox x:Name="ScaleMode"/></Grid></Grid></Border><Border Style="{StaticResource SettingRow}"><Grid MinHeight="49"><Grid.ColumnDefinitions><ColumnDefinition Width="48"/><ColumnDefinition Width="4*"/><ColumnDefinition Width="1*"/></Grid.ColumnDefinitions><Border Grid.Column="0" Width="32" Height="32" CornerRadius="9" Background="{DynamicResource ThemeSubtle}" VerticalAlignment="Center" Margin="0,0,14,0"><TextBlock FontFamily="Segoe MDL2 Assets" FontSize="15" Foreground="{DynamicResource ThemeSecondary}" Text="&#xE8A7;" HorizontalAlignment="Center" VerticalAlignment="Center"/></Border><StackPanel Grid.Column="1" VerticalAlignment="Center" Margin="0,0,12,0"><TextBlock Text="启用多显示器模式" FontWeight="Medium"/></StackPanel><Grid Grid.Column="2" VerticalAlignment="Center"><CheckBox x:Name="MultiMonitor" Style="{StaticResource SettingToggle}" IsChecked="False" HorizontalAlignment="Right" VerticalAlignment="Center"/></Grid></Grid></Border><Border x:Name="DisplayPicker" Style="{StaticResource SettingRow}" Visibility="Collapsed">
<StackPanel Margin="0,6">
<DockPanel><Button x:Name="RefreshDisplays" DockPanel.Dock="Right" Content="刷新显示器"/><Button x:Name="CheckDisplayIds" DockPanel.Dock="Right" Content="核对 ID" ToolTip="打开 mstsc /l 查看远程桌面显示器编号"/><CheckBox x:Name="AllDisplays" Content="全部显示器" VerticalAlignment="Center"/></DockPanel>
<Viewbox Height="108" Stretch="Uniform" Margin="0,8"><Canvas x:Name="DisplayMap"/></Viewbox>
<WrapPanel x:Name="DisplayChoices"/>
<TextBlock x:Name="DisplayNotice" Style="{StaticResource Hint}" TextWrapping="Wrap"/>
<TextBox x:Name="SelectedMonitors" Visibility="Collapsed" Text=""/>
</StackPanel></Border><Border Style="{StaticResource SettingRow}"><Grid MinHeight="47"><Grid.ColumnDefinitions><ColumnDefinition Width="48"/><ColumnDefinition Width="4*"/><ColumnDefinition Width="1*"/></Grid.ColumnDefinitions><Border Grid.Column="0" Width="32" Height="32" CornerRadius="9" Background="{DynamicResource ThemeSubtle}" VerticalAlignment="Center" Margin="0,0,14,0"><TextBlock FontFamily="Segoe MDL2 Assets" FontSize="15" Foreground="{DynamicResource ThemeSecondary}" Text="&#xE9D9;" HorizontalAlignment="Center" VerticalAlignment="Center"/></Border><StackPanel Grid.Column="1" VerticalAlignment="Center" Margin="0,4,12,4"><TextBlock Text="DPI 缩放" FontWeight="Medium"/><TextBlock Style="{StaticResource Hint}" TextWrapping="Wrap" Text="兼容选项，部分客户端可能忽略"/></StackPanel><Grid Grid.Column="2" VerticalAlignment="Center"><ComboBox x:Name="DpiScale"/></Grid></Grid></Border><Border Style="{StaticResource SettingRow}"><Grid MinHeight="47"><Grid.ColumnDefinitions><ColumnDefinition Width="48"/><ColumnDefinition Width="4*"/><ColumnDefinition Width="1*"/></Grid.ColumnDefinitions><Border Grid.Column="0" Width="32" Height="32" CornerRadius="9" Background="{DynamicResource ThemeSubtle}" VerticalAlignment="Center" Margin="0,0,14,0"><TextBlock FontFamily="Segoe MDL2 Assets" FontSize="15" Foreground="{DynamicResource ThemeSecondary}" Text="&#xE8A1;" HorizontalAlignment="Center" VerticalAlignment="Center"/></Border><StackPanel Grid.Column="1" VerticalAlignment="Center" Margin="0,4,12,4"><TextBlock Text="全屏连接栏" FontWeight="Medium"/><TextBlock Style="{StaticResource Hint}" TextWrapping="Wrap" Text="仅对本配置生效。设置中的全屏沉浸模式优先。"/></StackPanel><Grid Grid.Column="2" VerticalAlignment="Center"><CheckBox x:Name="ConnectionBar" Style="{StaticResource SettingToggle}" IsChecked="True" HorizontalAlignment="Right" VerticalAlignment="Center"/></Grid></Grid></Border><WrapPanel HorizontalAlignment="Right" Margin="0,10,0,0"><Button x:Name="ListMonitors" Content="查看显示器 ID"/></WrapPanel></StackPanel></Border></StackPanel><StackPanel x:Name="ClientSectionPerformance" Visibility="Collapsed"><Border Style="{StaticResource SettingGroup}"><StackPanel><DockPanel Margin="0,0,0,10"><Border CornerRadius="8" Width="28" Height="28" Background="{DynamicResource ThemeSelection}" Margin="0,0,9,0"><TextBlock FontFamily="Segoe MDL2 Assets" Text="&#xE774;" FontSize="15" Foreground="{DynamicResource ThemeAccent}" HorizontalAlignment="Center" VerticalAlignment="Center"/></Border><TextBlock Style="{StaticResource Heading}" Text="网络与视觉效果" VerticalAlignment="Center" Margin="0"/></DockPanel><Border Style="{StaticResource SettingRow}"><Grid MinHeight="49"><Grid.ColumnDefinitions><ColumnDefinition Width="48"/><ColumnDefinition Width="4*"/><ColumnDefinition Width="1*"/></Grid.ColumnDefinitions><Border Grid.Column="0" Width="32" Height="32" CornerRadius="9" Background="{DynamicResource ThemeSubtle}" VerticalAlignment="Center" Margin="0,0,14,0"><TextBlock FontFamily="Segoe MDL2 Assets" FontSize="15" Foreground="{DynamicResource ThemeSecondary}" Text="&#xE945;" HorizontalAlignment="Center" VerticalAlignment="Center"/></Border><StackPanel Grid.Column="1" VerticalAlignment="Center" Margin="0,0,12,0"><TextBlock Text="连接类型 / 预估带宽" FontWeight="Medium"/><TextBlock Style="{StaticResource Hint}" TextWrapping="Wrap" Text="手动选择连接质量，非硬性限速"/></StackPanel><ComboBox Grid.Column="2" x:Name="NetworkType" VerticalAlignment="Center"/></Grid></Border><Border Style="{StaticResource SettingRow}"><Grid MinHeight="49"><Grid.ColumnDefinitions><ColumnDefinition Width="48"/><ColumnDefinition Width="4*"/><ColumnDefinition Width="1*"/></Grid.ColumnDefinitions><Border Grid.Column="0" Width="32" Height="32" CornerRadius="9" Background="{DynamicResource ThemeSubtle}" VerticalAlignment="Center" Margin="0,0,14,0"><TextBlock FontFamily="Segoe MDL2 Assets" FontSize="15" Foreground="{DynamicResource ThemeSecondary}" Text="&#xE968;" HorizontalAlignment="Center" VerticalAlignment="Center"/></Border><StackPanel Grid.Column="1" VerticalAlignment="Center" Margin="0,0,12,0"><TextBlock Text="带宽检测" FontWeight="Medium"/><TextBlock Style="{StaticResource Hint}" TextWrapping="Wrap" Text="可独立启用或关闭自动测量"/></StackPanel><ComboBox Grid.Column="2" x:Name="BandwidthMode" VerticalAlignment="Center"/></Grid></Border><Border Style="{StaticResource SettingRow}"><Grid MinHeight="49"><Grid.ColumnDefinitions><ColumnDefinition Width="48"/><ColumnDefinition Width="4*"/><ColumnDefinition Width="1*"/></Grid.ColumnDefinitions><Border Grid.Column="0" Width="32" Height="32" CornerRadius="9" Background="{DynamicResource ThemeSubtle}" VerticalAlignment="Center" Margin="0,0,14,0"><TextBlock FontFamily="Segoe MDL2 Assets" FontSize="15" Foreground="{DynamicResource ThemeSecondary}" Text="&#xE8D8;" HorizontalAlignment="Center" VerticalAlignment="Center"/></Border><StackPanel Grid.Column="1" VerticalAlignment="Center" Margin="0,0,12,0"><TextBlock Text="持久位图缓存" FontWeight="Medium"/></StackPanel><Grid Grid.Column="2" VerticalAlignment="Center"><CheckBox x:Name="BitmapCache" Style="{StaticResource SettingToggle}" IsChecked="True" HorizontalAlignment="Right" VerticalAlignment="Center"/></Grid></Grid></Border><Border Style="{StaticResource SettingRow}"><Grid MinHeight="49"><Grid.ColumnDefinitions><ColumnDefinition Width="48"/><ColumnDefinition Width="4*"/><ColumnDefinition Width="1*"/></Grid.ColumnDefinitions><Border Grid.Column="0" Width="32" Height="32" CornerRadius="9" Background="{DynamicResource ThemeSubtle}" VerticalAlignment="Center" Margin="0,0,14,0"><TextBlock FontFamily="Segoe MDL2 Assets" FontSize="15" Foreground="{DynamicResource ThemeSecondary}" Text="&#xE8A7;" HorizontalAlignment="Center" VerticalAlignment="Center"/></Border><StackPanel Grid.Column="1" VerticalAlignment="Center" Margin="0,0,12,0"><TextBlock Text="桌面背景" FontWeight="Medium"/></StackPanel><Grid Grid.Column="2" VerticalAlignment="Center"><CheckBox x:Name="Wallpaper" Style="{StaticResource SettingToggle}" IsChecked="True" HorizontalAlignment="Right" VerticalAlignment="Center"/></Grid></Grid></Border><Border Style="{StaticResource SettingRow}"><Grid MinHeight="49"><Grid.ColumnDefinitions><ColumnDefinition Width="48"/><ColumnDefinition Width="4*"/><ColumnDefinition Width="1*"/></Grid.ColumnDefinitions><Border Grid.Column="0" Width="32" Height="32" CornerRadius="9" Background="{DynamicResource ThemeSubtle}" VerticalAlignment="Center" Margin="0,0,14,0"><TextBlock FontFamily="Segoe MDL2 Assets" FontSize="15" Foreground="{DynamicResource ThemeSecondary}" Text="&#xE8D1;" HorizontalAlignment="Center" VerticalAlignment="Center"/></Border><StackPanel Grid.Column="1" VerticalAlignment="Center" Margin="0,0,12,0"><TextBlock Text="字体平滑" FontWeight="Medium"/></StackPanel><Grid Grid.Column="2" VerticalAlignment="Center"><CheckBox x:Name="FontSmooth" Style="{StaticResource SettingToggle}" IsChecked="True" HorizontalAlignment="Right" VerticalAlignment="Center"/></Grid></Grid></Border><Border Style="{StaticResource SettingRow}"><Grid MinHeight="49"><Grid.ColumnDefinitions><ColumnDefinition Width="48"/><ColumnDefinition Width="4*"/><ColumnDefinition Width="1*"/></Grid.ColumnDefinitions><Border Grid.Column="0" Width="32" Height="32" CornerRadius="9" Background="{DynamicResource ThemeSubtle}" VerticalAlignment="Center" Margin="0,0,14,0"><TextBlock FontFamily="Segoe MDL2 Assets" FontSize="15" Foreground="{DynamicResource ThemeSecondary}" Text="&#xE7F8;" HorizontalAlignment="Center" VerticalAlignment="Center"/></Border><StackPanel Grid.Column="1" VerticalAlignment="Center" Margin="0,0,12,0"><TextBlock Text="菜单动画" FontWeight="Medium"/></StackPanel><Grid Grid.Column="2" VerticalAlignment="Center"><CheckBox x:Name="MenuAnim" Style="{StaticResource SettingToggle}" IsChecked="False" HorizontalAlignment="Right" VerticalAlignment="Center"/></Grid></Grid></Border><Border Style="{StaticResource SettingRow}"><Grid MinHeight="47"><Grid.ColumnDefinitions><ColumnDefinition Width="48"/><ColumnDefinition Width="4*"/><ColumnDefinition Width="1*"/></Grid.ColumnDefinitions><Border Grid.Column="0" Width="32" Height="32" CornerRadius="9" Background="{DynamicResource ThemeSubtle}" VerticalAlignment="Center" Margin="0,0,14,0"><TextBlock FontFamily="Segoe MDL2 Assets" FontSize="15" Foreground="{DynamicResource ThemeSecondary}" Text="&#xE8EC;" HorizontalAlignment="Center" VerticalAlignment="Center"/></Border><StackPanel Grid.Column="1" VerticalAlignment="Center" Margin="0,4,12,4"><TextBlock Text="自动重连" FontWeight="Medium"/></StackPanel><Grid Grid.Column="2" VerticalAlignment="Center"><CheckBox x:Name="ProfileReconnect" Style="{StaticResource SettingToggle}" IsChecked="True" HorizontalAlignment="Right" VerticalAlignment="Center"/></Grid></Grid></Border><Border Style="{StaticResource SettingRow}"><Grid MinHeight="47"><Grid.ColumnDefinitions><ColumnDefinition Width="48"/><ColumnDefinition Width="4*"/><ColumnDefinition Width="1*"/></Grid.ColumnDefinitions><Border Grid.Column="0" Width="32" Height="32" CornerRadius="9" Background="{DynamicResource ThemeSubtle}" VerticalAlignment="Center" Margin="0,0,14,0"><TextBlock FontFamily="Segoe MDL2 Assets" FontSize="15" Foreground="{DynamicResource ThemeSecondary}" Text="&#xE8A7;" HorizontalAlignment="Center" VerticalAlignment="Center"/></Border><StackPanel Grid.Column="1" VerticalAlignment="Center" Margin="0,4,12,4"><TextBlock Text="桌面合成" FontWeight="Medium"/></StackPanel><Grid Grid.Column="2" VerticalAlignment="Center"><CheckBox x:Name="DesktopComposition" Style="{StaticResource SettingToggle}" IsChecked="True" HorizontalAlignment="Right" VerticalAlignment="Center"/></Grid></Grid></Border><Border Style="{StaticResource SettingRow}"><Grid MinHeight="47"><Grid.ColumnDefinitions><ColumnDefinition Width="48"/><ColumnDefinition Width="4*"/><ColumnDefinition Width="1*"/></Grid.ColumnDefinitions><Border Grid.Column="0" Width="32" Height="32" CornerRadius="9" Background="{DynamicResource ThemeSubtle}" VerticalAlignment="Center" Margin="0,0,14,0"><TextBlock FontFamily="Segoe MDL2 Assets" FontSize="15" Foreground="{DynamicResource ThemeSecondary}" Text="&#xE790;" HorizontalAlignment="Center" VerticalAlignment="Center"/></Border><StackPanel Grid.Column="1" VerticalAlignment="Center" Margin="0,4,12,4"><TextBlock Text="主题" FontWeight="Medium"/></StackPanel><Grid Grid.Column="2" VerticalAlignment="Center"><CheckBox x:Name="VisualThemes" Style="{StaticResource SettingToggle}" IsChecked="True" HorizontalAlignment="Right" VerticalAlignment="Center"/></Grid></Grid></Border><Border Style="{StaticResource SettingRow}"><Grid MinHeight="47"><Grid.ColumnDefinitions><ColumnDefinition Width="48"/><ColumnDefinition Width="4*"/><ColumnDefinition Width="1*"/></Grid.ColumnDefinitions><Border Grid.Column="0" Width="32" Height="32" CornerRadius="9" Background="{DynamicResource ThemeSubtle}" VerticalAlignment="Center" Margin="0,0,14,0"><TextBlock FontFamily="Segoe MDL2 Assets" FontSize="15" Foreground="{DynamicResource ThemeSecondary}" Text="&#xE8A7;" HorizontalAlignment="Center" VerticalAlignment="Center"/></Border><StackPanel Grid.Column="1" VerticalAlignment="Center" Margin="0,4,12,4"><TextBlock Text="拖动时显示窗口内容" FontWeight="Medium"/></StackPanel><Grid Grid.Column="2" VerticalAlignment="Center"><CheckBox x:Name="FullWindowDrag" Style="{StaticResource SettingToggle}" IsChecked="True" HorizontalAlignment="Right" VerticalAlignment="Center"/></Grid></Grid></Border><WrapPanel HorizontalAlignment="Right" Margin="0,10,0,0"><Button x:Name="ClearBitmapCache" Content="清理本机位图缓存"/></WrapPanel></StackPanel></Border></StackPanel><StackPanel x:Name="ClientSectionResources" Visibility="Collapsed"><Border Style="{StaticResource SettingGroup}"><StackPanel><DockPanel Margin="0,0,0,10"><Border CornerRadius="8" Width="28" Height="28" Background="{DynamicResource ThemeSelection}" Margin="0,0,9,0"><TextBlock FontFamily="Segoe MDL2 Assets" Text="&#xE772;" FontSize="15" Foreground="{DynamicResource ThemeAccent}" HorizontalAlignment="Center" VerticalAlignment="Center"/></Border><TextBlock Style="{StaticResource Heading}" Text="设备与资源" VerticalAlignment="Center" Margin="0"/></DockPanel><Border Style="{StaticResource SettingRow}"><Grid MinHeight="47"><Grid.ColumnDefinitions><ColumnDefinition Width="48"/><ColumnDefinition Width="4*"/><ColumnDefinition Width="1*"/></Grid.ColumnDefinitions><Border Grid.Column="0" Width="32" Height="32" CornerRadius="9" Background="{DynamicResource ThemeSubtle}" VerticalAlignment="Center" Margin="0,0,14,0"><TextBlock FontFamily="Segoe MDL2 Assets" FontSize="15" Foreground="{DynamicResource ThemeSecondary}" Text="&#xE720;" HorizontalAlignment="Center" VerticalAlignment="Center"/></Border><StackPanel Grid.Column="1" VerticalAlignment="Center" Margin="0,4,12,4"><TextBlock Text="音频播放" FontWeight="Medium"/></StackPanel><Grid Grid.Column="2" VerticalAlignment="Center"><ComboBox x:Name="AudioMode"/></Grid></Grid></Border><Border Style="{StaticResource SettingRow}"><Grid MinHeight="47"><Grid.ColumnDefinitions><ColumnDefinition Width="48"/><ColumnDefinition Width="4*"/><ColumnDefinition Width="1*"/></Grid.ColumnDefinitions><Border Grid.Column="0" Width="32" Height="32" CornerRadius="9" Background="{DynamicResource ThemeSubtle}" VerticalAlignment="Center" Margin="0,0,14,0"><TextBlock FontFamily="Segoe MDL2 Assets" FontSize="15" Foreground="{DynamicResource ThemeSecondary}" Text="&#xE8D7;" HorizontalAlignment="Center" VerticalAlignment="Center"/></Border><StackPanel Grid.Column="1" VerticalAlignment="Center" Margin="0,4,12,4"><TextBlock Text="剪贴板" FontWeight="Medium"/></StackPanel><Grid Grid.Column="2" VerticalAlignment="Center"><CheckBox x:Name="RedirectClipboard" Style="{StaticResource SettingToggle}" IsChecked="True" HorizontalAlignment="Right" VerticalAlignment="Center"/></Grid></Grid></Border><Border Style="{StaticResource SettingRow}"><Grid MinHeight="47"><Grid.ColumnDefinitions><ColumnDefinition Width="48"/><ColumnDefinition Width="4*"/><ColumnDefinition Width="1*"/></Grid.ColumnDefinitions><Border Grid.Column="0" Width="32" Height="32" CornerRadius="9" Background="{DynamicResource ThemeSubtle}" VerticalAlignment="Center" Margin="0,0,14,0"><TextBlock FontFamily="Segoe MDL2 Assets" FontSize="15" Foreground="{DynamicResource ThemeSecondary}" Text="&#xE8E3;" HorizontalAlignment="Center" VerticalAlignment="Center"/></Border><StackPanel Grid.Column="1" VerticalAlignment="Center" Margin="0,4,12,4"><TextBlock Text="全部磁盘" FontWeight="Medium"/></StackPanel><Grid Grid.Column="2" VerticalAlignment="Center"><CheckBox x:Name="RedirectDrive" Style="{StaticResource SettingToggle}" IsChecked="False" HorizontalAlignment="Right" VerticalAlignment="Center"/></Grid></Grid></Border><Border Style="{StaticResource SettingRow}"><Grid MinHeight="47"><Grid.ColumnDefinitions><ColumnDefinition Width="48"/><ColumnDefinition Width="4*"/><ColumnDefinition Width="1*"/></Grid.ColumnDefinitions><Border Grid.Column="0" Width="32" Height="32" CornerRadius="9" Background="{DynamicResource ThemeSubtle}" VerticalAlignment="Center" Margin="0,0,14,0"><TextBlock FontFamily="Segoe MDL2 Assets" FontSize="15" Foreground="{DynamicResource ThemeSecondary}" Text="&#xE8C8;" HorizontalAlignment="Center" VerticalAlignment="Center"/></Border><StackPanel Grid.Column="1" VerticalAlignment="Center" Margin="0,4,12,4"><TextBlock Text="打印机" FontWeight="Medium"/></StackPanel><Grid Grid.Column="2" VerticalAlignment="Center"><CheckBox x:Name="RedirectPrinter" Style="{StaticResource SettingToggle}" IsChecked="False" HorizontalAlignment="Right" VerticalAlignment="Center"/></Grid></Grid></Border><Border Style="{StaticResource SettingRow}"><Grid MinHeight="47"><Grid.ColumnDefinitions><ColumnDefinition Width="48"/><ColumnDefinition Width="4*"/><ColumnDefinition Width="1*"/></Grid.ColumnDefinitions><Border Grid.Column="0" Width="32" Height="32" CornerRadius="9" Background="{DynamicResource ThemeSubtle}" VerticalAlignment="Center" Margin="0,0,14,0"><TextBlock FontFamily="Segoe MDL2 Assets" FontSize="15" Foreground="{DynamicResource ThemeSecondary}" Text="&#xE767;" HorizontalAlignment="Center" VerticalAlignment="Center"/></Border><StackPanel Grid.Column="1" VerticalAlignment="Center" Margin="0,4,12,4"><TextBlock Text="麦克风" FontWeight="Medium"/></StackPanel><Grid Grid.Column="2" VerticalAlignment="Center"><CheckBox x:Name="RedirectMic" Style="{StaticResource SettingToggle}" IsChecked="False" HorizontalAlignment="Right" VerticalAlignment="Center"/></Grid></Grid></Border><Border Style="{StaticResource SettingRow}"><Grid MinHeight="47"><Grid.ColumnDefinitions><ColumnDefinition Width="48"/><ColumnDefinition Width="4*"/><ColumnDefinition Width="1*"/></Grid.ColumnDefinitions><Border Grid.Column="0" Width="32" Height="32" CornerRadius="9" Background="{DynamicResource ThemeSubtle}" VerticalAlignment="Center" Margin="0,0,14,0"><TextBlock FontFamily="Segoe MDL2 Assets" FontSize="15" Foreground="{DynamicResource ThemeSecondary}" Text="&#xE8B9;" HorizontalAlignment="Center" VerticalAlignment="Center"/></Border><StackPanel Grid.Column="1" VerticalAlignment="Center" Margin="0,4,12,4"><TextBlock Text="摄像头" FontWeight="Medium"/></StackPanel><Grid Grid.Column="2" VerticalAlignment="Center"><CheckBox x:Name="RedirectCamera" Style="{StaticResource SettingToggle}" IsChecked="False" HorizontalAlignment="Right" VerticalAlignment="Center"/></Grid></Grid></Border><Border Style="{StaticResource SettingRow}"><Grid MinHeight="47"><Grid.ColumnDefinitions><ColumnDefinition Width="48"/><ColumnDefinition Width="4*"/><ColumnDefinition Width="1*"/></Grid.ColumnDefinitions><Border Grid.Column="0" Width="32" Height="32" CornerRadius="9" Background="{DynamicResource ThemeSubtle}" VerticalAlignment="Center" Margin="0,0,14,0"><TextBlock FontFamily="Segoe MDL2 Assets" FontSize="15" Foreground="{DynamicResource ThemeSecondary}" Text="&#xE8A9;" HorizontalAlignment="Center" VerticalAlignment="Center"/></Border><StackPanel Grid.Column="1" VerticalAlignment="Center" Margin="0,4,12,4"><TextBlock Text="智能卡" FontWeight="Medium"/></StackPanel><Grid Grid.Column="2" VerticalAlignment="Center"><CheckBox x:Name="RedirectSmart" Style="{StaticResource SettingToggle}" IsChecked="False" HorizontalAlignment="Right" VerticalAlignment="Center"/></Grid></Grid></Border><Border Style="{StaticResource SettingRow}"><Grid MinHeight="47"><Grid.ColumnDefinitions><ColumnDefinition Width="48"/><ColumnDefinition Width="4*"/><ColumnDefinition Width="1*"/></Grid.ColumnDefinitions><Border Grid.Column="0" Width="32" Height="32" CornerRadius="9" Background="{DynamicResource ThemeSubtle}" VerticalAlignment="Center" Margin="0,0,14,0"><TextBlock FontFamily="Segoe MDL2 Assets" FontSize="15" Foreground="{DynamicResource ThemeSecondary}" Text="&#xE839;" HorizontalAlignment="Center" VerticalAlignment="Center"/></Border><StackPanel Grid.Column="1" VerticalAlignment="Center" Margin="0,4,12,4"><TextBlock Text="COM 端口" FontWeight="Medium"/></StackPanel><Grid Grid.Column="2" VerticalAlignment="Center"><CheckBox x:Name="RedirectCom" Style="{StaticResource SettingToggle}" IsChecked="False" HorizontalAlignment="Right" VerticalAlignment="Center"/></Grid></Grid></Border><Border Style="{StaticResource SettingRow}"><Grid MinHeight="47"><Grid.ColumnDefinitions><ColumnDefinition Width="48"/><ColumnDefinition Width="4*"/><ColumnDefinition Width="1*"/></Grid.ColumnDefinitions><Border Grid.Column="0" Width="32" Height="32" CornerRadius="9" Background="{DynamicResource ThemeSubtle}" VerticalAlignment="Center" Margin="0,0,14,0"><TextBlock FontFamily="Segoe MDL2 Assets" FontSize="15" Foreground="{DynamicResource ThemeSecondary}" Text="&#xE7F8;" HorizontalAlignment="Center" VerticalAlignment="Center"/></Border><StackPanel Grid.Column="1" VerticalAlignment="Center" Margin="0,4,12,4"><TextBlock Text="支持的 PnP 设备" FontWeight="Medium"/></StackPanel><Grid Grid.Column="2" VerticalAlignment="Center"><CheckBox x:Name="RedirectDevices" Style="{StaticResource SettingToggle}" IsChecked="False" HorizontalAlignment="Right" VerticalAlignment="Center"/></Grid></Grid></Border><TextBlock Style="{StaticResource Hint}" TextWrapping="Wrap" Text="磁盘、摄像头等共享仅在客户端和被控端策略均允许时生效。默认不共享磁盘或摄像头。"/></StackPanel></Border></StackPanel><StackPanel x:Name="ClientSectionSecurity" Visibility="Collapsed"><Border Style="{StaticResource SettingGroup}"><StackPanel><DockPanel Margin="0,0,0,10"><Border CornerRadius="8" Width="28" Height="28" Background="{DynamicResource ThemeSelection}" Margin="0,0,9,0"><TextBlock FontFamily="Segoe MDL2 Assets" Text="&#xE72E;" FontSize="15" Foreground="{DynamicResource ThemeAccent}" HorizontalAlignment="Center" VerticalAlignment="Center"/></Border><TextBlock Style="{StaticResource Heading}" Text="操作与安全" VerticalAlignment="Center" Margin="0"/></DockPanel><Border Style="{StaticResource SettingRow}"><Grid MinHeight="47"><Grid.ColumnDefinitions><ColumnDefinition Width="48"/><ColumnDefinition Width="4*"/><ColumnDefinition Width="1*"/></Grid.ColumnDefinitions><Border Grid.Column="0" Width="32" Height="32" CornerRadius="9" Background="{DynamicResource ThemeSubtle}" VerticalAlignment="Center" Margin="0,0,14,0"><TextBlock FontFamily="Segoe MDL2 Assets" FontSize="15" Foreground="{DynamicResource ThemeSecondary}" Text="&#xE72E;" HorizontalAlignment="Center" VerticalAlignment="Center"/></Border><StackPanel Grid.Column="1" VerticalAlignment="Center" Margin="0,4,12,4"><TextBlock Text="Windows 快捷键" FontWeight="Medium"/></StackPanel><Grid Grid.Column="2" VerticalAlignment="Center"><ComboBox x:Name="KeyboardMode"/></Grid></Grid></Border><Border Style="{StaticResource SettingRow}"><Grid MinHeight="47"><Grid.ColumnDefinitions><ColumnDefinition Width="48"/><ColumnDefinition Width="4*"/><ColumnDefinition Width="1*"/></Grid.ColumnDefinitions><Border Grid.Column="0" Width="32" Height="32" CornerRadius="9" Background="{DynamicResource ThemeSubtle}" VerticalAlignment="Center" Margin="0,0,14,0"><TextBlock FontFamily="Segoe MDL2 Assets" FontSize="15" Foreground="{DynamicResource ThemeSecondary}" Text="&#xE8A9;" HorizontalAlignment="Center" VerticalAlignment="Center"/></Border><StackPanel Grid.Column="1" VerticalAlignment="Center" Margin="0,4,12,4"><TextBlock Text="服务器身份验证" FontWeight="Medium"/></StackPanel><Grid Grid.Column="2" VerticalAlignment="Center"><ComboBox x:Name="ServerAuth"/></Grid></Grid></Border><Border Style="{StaticResource SettingRow}"><Grid MinHeight="47"><Grid.ColumnDefinitions><ColumnDefinition Width="48"/><ColumnDefinition Width="4*"/><ColumnDefinition Width="1*"/></Grid.ColumnDefinitions><Border Grid.Column="0" Width="32" Height="32" CornerRadius="9" Background="{DynamicResource ThemeSubtle}" VerticalAlignment="Center" Margin="0,0,14,0"><TextBlock FontFamily="Segoe MDL2 Assets" FontSize="15" Foreground="{DynamicResource ThemeSecondary}" Text="&#xE8C0;" HorizontalAlignment="Center" VerticalAlignment="Center"/></Border><StackPanel Grid.Column="1" VerticalAlignment="Center" Margin="0,4,12,4"><TextBlock Text="连接时要求输入凭据" FontWeight="Medium"/></StackPanel><Grid Grid.Column="2" VerticalAlignment="Center"><CheckBox x:Name="PromptCredentials" Style="{StaticResource SettingToggle}" IsChecked="False" HorizontalAlignment="Right" VerticalAlignment="Center"/></Grid></Grid></Border><Border Style="{StaticResource SettingRow}"><Grid MinHeight="47"><Grid.ColumnDefinitions><ColumnDefinition Width="48"/><ColumnDefinition Width="4*"/><ColumnDefinition Width="1*"/></Grid.ColumnDefinitions><Border Grid.Column="0" Width="32" Height="32" CornerRadius="9" Background="{DynamicResource ThemeSubtle}" VerticalAlignment="Center" Margin="0,0,14,0"><TextBlock FontFamily="Segoe MDL2 Assets" FontSize="15" Foreground="{DynamicResource ThemeSecondary}" Text="&#xE8AE;" HorizontalAlignment="Center" VerticalAlignment="Center"/></Border><StackPanel Grid.Column="1" VerticalAlignment="Center" Margin="0,4,12,4"><TextBlock Text="允许保存密码策略" FontWeight="Medium"/><TextBlock Style="{StaticResource Hint}" TextWrapping="Wrap" Text="Windows 本机策略；不读取密码"/></StackPanel><Grid Grid.Column="2" VerticalAlignment="Center"><ComboBox x:Name="SaveCredentialPolicy"/></Grid></Grid></Border><WrapPanel HorizontalAlignment="Right" Margin="0,10,0,0"><Button x:Name="ApplyCredentialPolicy" Content="应用保存凭据策略"/></WrapPanel></StackPanel></Border></StackPanel></StackPanel></ScrollViewer></DockPanel></TabItem><TabItem><TabItem.Header><StackPanel Orientation="Horizontal" VerticalAlignment="Center"><Border Width="28" Height="28" CornerRadius="7" Background="{DynamicResource ThemeSelection}" Margin="0,0,11,0"><TextBlock FontFamily="Segoe MDL2 Assets" FontSize="16" Foreground="{DynamicResource ThemeAccent}" Text="&#xE968;" HorizontalAlignment="Center" VerticalAlignment="Center"/></Border><TextBlock Text="网络诊断" VerticalAlignment="Center" FontSize="13"/></StackPanel></TabItem.Header><ScrollViewer x:Name="NetworkScroll" VerticalScrollBarVisibility="Auto" HorizontalScrollBarVisibility="Disabled" Padding="0,0,14,0">
<Grid x:Name="NetworkLayout" Margin="16,12,16,12" MaxWidth="1280" HorizontalAlignment="Stretch">
<Grid.RowDefinitions><RowDefinition Height="Auto"/><RowDefinition Height="Auto"/><RowDefinition Height="Auto"/><RowDefinition Height="Auto"/></Grid.RowDefinitions>
<Border Grid.Row="0" Style="{StaticResource Card}" Padding="15,13" Margin="0,0,0,12">
<Grid><Grid.ColumnDefinitions><ColumnDefinition Width="2.2*"/><ColumnDefinition Width="0.85*"/><ColumnDefinition Width="Auto"/></Grid.ColumnDefinitions>
<StackPanel Grid.Column="0" Margin="0,0,12,0"><TextBlock Text="检测目标" FontSize="14" FontWeight="SemiBold"/><TextBlock Text="输入被控端局域网 IP、Tailscale IP 或主机名" Style="{StaticResource Hint}"/><TextBox x:Name="Target" MinWidth="150" Margin="0,7,0,0"/></StackPanel>
<StackPanel Grid.Column="1" Margin="0,0,12,0"><TextBlock Text="RDP 端口" FontWeight="SemiBold"/><TextBlock Text="默认 3389" Style="{StaticResource Hint}"/><TextBox x:Name="TargetPort" Text="3389" MinWidth="90" Margin="0,7,0,0"/></StackPanel>
<StackPanel Grid.Column="2" Orientation="Horizontal" VerticalAlignment="Bottom"><Button x:Name="TestTcp" Content="测试 TCP" Style="{StaticResource Primary}" MinWidth="82" Margin="0,0,8,0"/><Button x:Name="PingHost" Content="Ping 延迟" MinWidth="82" Margin="0"/></StackPanel>
</Grid></Border>
<Border x:Name="NetworkQualityPanel" Grid.Row="1" Style="{StaticResource Card}" Padding="15,13" Margin="0,0,0,12">
<StackPanel>
<Grid Margin="0,0,0,12"><Grid.ColumnDefinitions><ColumnDefinition Width="*"/><ColumnDefinition Width="Auto"/></Grid.ColumnDefinitions><TextBlock Text="链路质量" FontSize="16" FontWeight="SemiBold"/><TextBlock Grid.Column="1" Text="最近 60 次 Ping · ICMP 采样" Style="{StaticResource Hint}" VerticalAlignment="Center"/></Grid>
<UniformGrid Columns="6" Margin="0,0,0,12">
<Border Background="{DynamicResource ThemeSubtle}" CornerRadius="8" Padding="10,9" Margin="0,0,8,0"><StackPanel><TextBlock Text="平均延迟" Style="{StaticResource Hint}" Margin="0"/><TextBlock x:Name="NetAvg" Text="—" FontSize="19" FontWeight="SemiBold" Foreground="{DynamicResource ThemeAccent}" Margin="0,3,0,0"/></StackPanel></Border>
<Border Background="{DynamicResource ThemeSubtle}" CornerRadius="8" Padding="10,9" Margin="0,0,8,0"><StackPanel><TextBlock Text="平均抖动" Style="{StaticResource Hint}" Margin="0"/><TextBlock x:Name="NetJitter" Text="—" FontSize="19" FontWeight="SemiBold" Foreground="{DynamicResource ThemeAccent}" Margin="0,3,0,0"/></StackPanel></Border>
<Border Background="{DynamicResource ThemeSubtle}" CornerRadius="8" Padding="10,9" Margin="0,0,8,0"><StackPanel><TextBlock Text="ICMP 未响应" Style="{StaticResource Hint}" Margin="0"/><TextBlock x:Name="NetLoss" Text="—" FontSize="19" FontWeight="SemiBold" Foreground="{DynamicResource ThemeAccent}" Margin="0,3,0,0"/></StackPanel></Border>
<Border Background="{DynamicResource ThemeSubtle}" CornerRadius="8" Padding="10,9" Margin="0,0,8,0"><StackPanel><TextBlock Text="最低延迟" Style="{StaticResource Hint}" Margin="0"/><TextBlock x:Name="NetMin" Text="—" FontSize="19" FontWeight="SemiBold" Foreground="{DynamicResource ThemeAccent}" Margin="0,3,0,0"/></StackPanel></Border>
<Border Background="{DynamicResource ThemeSubtle}" CornerRadius="8" Padding="10,9" Margin="0,0,8,0"><StackPanel><TextBlock Text="最高延迟" Style="{StaticResource Hint}" Margin="0"/><TextBlock x:Name="NetMax" Text="—" FontSize="19" FontWeight="SemiBold" Foreground="{DynamicResource ThemeAccent}" Margin="0,3,0,0"/></StackPanel></Border>
<Border Background="{DynamicResource ThemeSubtle}" CornerRadius="8" Padding="10,9" Margin="0"><StackPanel><TextBlock Text="样本数" Style="{StaticResource Hint}" Margin="0"/><TextBlock x:Name="NetCount" Text="—" FontSize="19" FontWeight="SemiBold" Foreground="{DynamicResource ThemeAccent}" Margin="0,3,0,0"/></StackPanel></Border>
</UniformGrid>
<Grid><Grid.ColumnDefinitions><ColumnDefinition Width="1.6*"/><ColumnDefinition Width="12"/><ColumnDefinition Width="1*"/></Grid.ColumnDefinitions>
<Border Grid.Column="0" BorderBrush="{DynamicResource ThemeLine}" BorderThickness="1" Background="{DynamicResource ThemeSubtle}" CornerRadius="9" Padding="11"><StackPanel><Grid Margin="0,0,0,7"><Grid.ColumnDefinitions><ColumnDefinition Width="*"/><ColumnDefinition Width="Auto"/></Grid.ColumnDefinitions><TextBlock Text="延迟趋势" FontWeight="SemiBold"/><TextBlock Grid.Column="1" Text="毫秒（ms）" Style="{StaticResource Hint}" Margin="0"/></Grid><Canvas x:Name="NetPlot" Height="166" ClipToBounds="True"/></StackPanel></Border>
<Border Grid.Column="2" Background="{DynamicResource ThemeSelection}" CornerRadius="9" Padding="14"><StackPanel><TextBlock Text="检测结论" FontSize="13" FontWeight="SemiBold" Foreground="{DynamicResource ThemeSelectionText}"/><TextBlock x:Name="NetSummary" Text="尚未开始检测" FontWeight="SemiBold" TextWrapping="Wrap" Margin="0,10,0,0"/><TextBlock x:Name="NetAdvice" Text="ICMP 结果不等同于 RDP 会话 RTT 或 UDP 丢包。" Foreground="{DynamicResource ThemeSecondary}" FontSize="12" TextWrapping="Wrap" Margin="0,7,0,0"/><StackPanel Orientation="Horizontal" HorizontalAlignment="Right" Margin="0,14,0,0"><Button x:Name="NetStart" Content="开始连续检测" Style="{StaticResource Primary}" Margin="0,0,8,0"/><Button x:Name="NetStop" Content="停止检测" Margin="0"/></StackPanel></StackPanel></Border>
</Grid></StackPanel></Border>
<Border x:Name="NetworkDiagnosticsModule" Grid.Row="2" Grid.RowSpan="2" Margin="0,0,0,12">
<Grid>
<Grid.ColumnDefinitions><ColumnDefinition Width="0.95*"/><ColumnDefinition Width="1.05*"/></Grid.ColumnDefinitions>
<Grid.RowDefinitions><RowDefinition Height="Auto"/><RowDefinition Height="Auto"/></Grid.RowDefinitions>
<StackPanel Margin="0,0,6,0">
<Border x:Name="NetworkToolsPanel" Style="{StaticResource Card}" Padding="16,14" Margin="0,0,0,12">
<StackPanel>
<StackPanel Orientation="Horizontal"><Border Background="{DynamicResource ThemeSelection}" Width="28" Height="28" CornerRadius="8" Margin="0,0,9,0"><TextBlock Text="&#xE774;" FontFamily="Segoe MDL2 Assets" FontSize="15" Foreground="{DynamicResource ThemeAccent}" VerticalAlignment="Center" HorizontalAlignment="Center"/></Border><TextBlock Text="常用检测" FontSize="14" FontWeight="SemiBold" VerticalAlignment="Center"/></StackPanel>
<TextBlock Style="{StaticResource Hint}" Text="使用上方填写的目标地址" Margin="0,7,0,12" TextWrapping="Wrap"/>
<UniformGrid Columns="2" Margin="-4,0">
<Button x:Name="NetDns" AutomationProperties.Name="DNS 解析" HorizontalAlignment="Stretch" Padding="4,7" Margin="4,0" MinHeight="40"><DockPanel><TextBlock Text="&#xE721;" FontFamily="Segoe MDL2 Assets" FontSize="15" Foreground="{DynamicResource ThemeAccent}" VerticalAlignment="Center" HorizontalAlignment="Center"/><TextBlock Text="DNS 解析" Margin="7,0,0,0" TextWrapping="Wrap" TextAlignment="Center" VerticalAlignment="Center"/></DockPanel></Button><Button x:Name="NetTrace" AutomationProperties.Name="路由追踪" HorizontalAlignment="Stretch" Padding="4,7" Margin="4,0" MinHeight="40"><DockPanel><TextBlock Text="&#xE8AB;" FontFamily="Segoe MDL2 Assets" FontSize="15" Foreground="{DynamicResource ThemeAccent}" VerticalAlignment="Center" HorizontalAlignment="Center"/><TextBlock Text="路由追踪" Margin="7,0,0,0" TextWrapping="Wrap" TextAlignment="Center" VerticalAlignment="Center"/></DockPanel></Button>
</UniformGrid></StackPanel></Border>
<Border x:Name="NetworkTailscalePanel" Style="{StaticResource Card}" Padding="16,14" Margin="0">
<StackPanel>
<StackPanel Orientation="Horizontal"><Border Background="{DynamicResource ThemeSelection}" Width="28" Height="28" CornerRadius="8" Margin="0,0,9,0"><TextBlock Text="&#xE71B;" FontFamily="Segoe MDL2 Assets" FontSize="15" Foreground="{DynamicResource ThemeAccent}" VerticalAlignment="Center" HorizontalAlignment="Center"/></Border><TextBlock Text="Tailscale 链路" FontSize="14" FontWeight="SemiBold" VerticalAlignment="Center"/></StackPanel>
<TextBlock Text="对端地址" FontSize="12" FontWeight="Medium" Margin="0,12,0,5"/>
<TextBox x:Name="Peer" AutomationProperties.Name="对端 Tailscale 地址" Margin="0"/>
<TextBlock Style="{StaticResource Hint}" Text="请输入对端的 100.x 地址或 MagicDNS 名称，勿填局域网 IP。" TextWrapping="Wrap" Margin="0,6,0,12"/>
<UniformGrid Columns="2" Margin="-4,0">
<Button x:Name="TsPing" Content="检测直连 / 中继" Style="{StaticResource Primary}" MinHeight="40" Padding="5,7" HorizontalAlignment="Stretch" Margin="4,0"/>
<Button x:Name="TsNetcheck" AutomationProperties.Name="网络环境" HorizontalAlignment="Stretch" Padding="4,7" Margin="4,0" MinHeight="40"><DockPanel><TextBlock Text="&#xE701;" FontFamily="Segoe MDL2 Assets" FontSize="15" Foreground="{DynamicResource ThemeAccent}" VerticalAlignment="Center" HorizontalAlignment="Center"/><TextBlock Text="网络环境" Margin="7,0,0,0" TextWrapping="Wrap" TextAlignment="Center" VerticalAlignment="Center"/></DockPanel></Button>
</UniformGrid></StackPanel></Border>
</StackPanel>
<Border x:Name="NetworkReportPanel" Grid.Column="1" Grid.Row="0" Style="{StaticResource Card}" Padding="16,14" Margin="6,0,0,0">
<Grid><Grid.RowDefinitions><RowDefinition Height="Auto"/><RowDefinition Height="*"/></Grid.RowDefinitions>
<DockPanel Margin="0,0,0,12">
<Button x:Name="NetExport" Content="导出报告" DockPanel.Dock="Right" Margin="0" MinHeight="32" Padding="12,5"/>
<StackPanel Orientation="Horizontal"><Border Background="{DynamicResource ThemeSelection}" Width="28" Height="28" CornerRadius="8" Margin="0,0,9,0"><TextBlock Text="&#xE9D9;" FontFamily="Segoe MDL2 Assets" FontSize="15" Foreground="{DynamicResource ThemeAccent}" VerticalAlignment="Center" HorizontalAlignment="Center"/></Border><TextBlock Text="检测结果" FontSize="14" FontWeight="SemiBold" VerticalAlignment="Center"/></StackPanel>
</DockPanel>
<Border Grid.Row="1" x:Name="NetworkEmpty" Background="{DynamicResource ThemeSubtle}" CornerRadius="10" Padding="12">
<StackPanel VerticalAlignment="Center">
<Border Background="{DynamicResource ThemeSelection}" CornerRadius="27" Width="54" Height="54" HorizontalAlignment="Center">
<Path Stroke="{DynamicResource ThemeAccent}" StrokeThickness="2" StrokeLineJoin="Round" StrokeStartLineCap="Round" StrokeEndLineCap="Round" Data="M 1,15 L 8,15 12,5 18,25 22,15 29,15" HorizontalAlignment="Center" VerticalAlignment="Center"/>
</Border>
<TextBlock Text="等待检测" FontWeight="SemiBold" FontSize="15" TextAlignment="Center" Margin="0,12,0,3"/>
<TextBlock Text="选择左侧检测项目，在这里查看结果。" Style="{StaticResource Hint}" TextWrapping="Wrap" TextAlignment="Center"/>
</StackPanel></Border>
<StackPanel Grid.Row="1" x:Name="NetworkOutput" Visibility="Collapsed">
<Border Background="{DynamicResource ThemeSubtle}" CornerRadius="8" Padding="13,12">
<TextBlock x:Name="ClientReportSummary" FontSize="13" LineHeight="20" TextWrapping="Wrap"/>
</Border>
<Expander x:Name="ClientReportDetails" Header="详细输出" IsExpanded="False" Margin="0,12,0,0">
<TextBox x:Name="ClientReport" Style="{StaticResource Report}" Height="165" Margin="0,8,0,0"/>
</Expander></StackPanel></Grid></Border>
<Border Grid.ColumnSpan="2" Grid.Row="1" Style="{StaticResource Card}" Margin="0,12,0,0"/>
<Expander x:Name="NetworkAdvancedTools" Grid.Column="0" Grid.ColumnSpan="2" Grid.Row="1" Margin="16,24,16,12" Header="更多诊断工具" IsExpanded="False">
<UniformGrid Columns="5" Margin="-4,12,-4,0">
<Button x:Name="NetAdapters" AutomationProperties.Name="网卡速率" HorizontalAlignment="Stretch" Padding="4,7" Margin="4,0" MinHeight="40"><DockPanel><TextBlock Text="&#xE968;" FontFamily="Segoe MDL2 Assets" FontSize="15" Foreground="{DynamicResource ThemeAccent}" VerticalAlignment="Center" HorizontalAlignment="Center"/><TextBlock Text="网卡速率" Margin="7,0,0,0" TextWrapping="Wrap" TextAlignment="Center" VerticalAlignment="Center"/></DockPanel></Button>
<Button x:Name="NetMtu" AutomationProperties.Name="IPv4 MTU 探测" HorizontalAlignment="Stretch" Padding="4,7" Margin="4,0" MinHeight="40"><DockPanel><TextBlock Text="&#xE9D2;" FontFamily="Segoe MDL2 Assets" FontSize="15" Foreground="{DynamicResource ThemeAccent}" VerticalAlignment="Center" HorizontalAlignment="Center"/><TextBlock Text="IPv4 MTU 探测" Margin="7,0,0,0" TextWrapping="Wrap" TextAlignment="Center" VerticalAlignment="Center"/></DockPanel></Button>
<Button x:Name="TsStatus" AutomationProperties.Name="节点状态" HorizontalAlignment="Stretch" Padding="4,7" Margin="4,0" MinHeight="40"><DockPanel><TextBlock Text="&#xE8A9;" FontFamily="Segoe MDL2 Assets" FontSize="15" Foreground="{DynamicResource ThemeAccent}" VerticalAlignment="Center" HorizontalAlignment="Center"/><TextBlock Text="节点状态" Margin="7,0,0,0" TextWrapping="Wrap" TextAlignment="Center" VerticalAlignment="Center"/></DockPanel></Button>
<Button x:Name="ClientEvents" AutomationProperties.Name="RDP 客户端日志" HorizontalAlignment="Stretch" Padding="4,7" Margin="4,0" MinHeight="40"><DockPanel><TextBlock Text="&#xE8A5;" FontFamily="Segoe MDL2 Assets" FontSize="15" Foreground="{DynamicResource ThemeAccent}" VerticalAlignment="Center" HorizontalAlignment="Center"/><TextBlock Text="RDP 客户端日志" Margin="7,0,0,0" TextWrapping="Wrap" TextAlignment="Center" VerticalAlignment="Center"/></DockPanel></Button>
<Button x:Name="NetCsv" AutomationProperties.Name="导出 Ping CSV" HorizontalAlignment="Stretch" Padding="4,7" Margin="4,0" MinHeight="40"><DockPanel><TextBlock Text="&#xE896;" FontFamily="Segoe MDL2 Assets" FontSize="15" Foreground="{DynamicResource ThemeAccent}" VerticalAlignment="Center" HorizontalAlignment="Center"/><TextBlock Text="导出 Ping CSV" Margin="7,0,0,0" TextWrapping="Wrap" TextAlignment="Center" VerticalAlignment="Center"/></DockPanel></Button>
</UniformGrid></Expander></Grid></Border></Grid></ScrollViewer></TabItem><TabItem Visibility="Collapsed"><TabItem.Header><StackPanel Orientation="Horizontal"><TextBlock FontFamily="Segoe MDL2 Assets" FontSize="16" Text="&#xE9D9;" Width="28" VerticalAlignment="Center"/><TextBlock Text="会话诊断" VerticalAlignment="Center"/></StackPanel></TabItem.Header><ScrollViewer VerticalScrollBarVisibility="Auto" HorizontalScrollBarVisibility="Disabled"><Border x:Name="SessionDiagnosticsModule" Style="{StaticResource Card}" Padding="15,13" Margin="16,12,16,12" MaxWidth="1240" HorizontalAlignment="Center"><Grid Margin="0" MaxWidth="1240" HorizontalAlignment="Center"><Grid.ColumnDefinitions><ColumnDefinition Width="1.2*"/><ColumnDefinition Width="0.8*"/></Grid.ColumnDefinitions>
<Border Grid.Column="0" BorderBrush="{DynamicResource ThemeLine}" BorderThickness="0,0,1,0" Padding="0,0,16,0"><StackPanel><DockPanel Margin="0,0,0,10"><Border CornerRadius="8" Width="28" Height="28" Background="{DynamicResource ThemeSelection}" Margin="0,0,9,0"><TextBlock FontFamily="Segoe MDL2 Assets" Text="&#xE9D2;" FontSize="15" Foreground="{DynamicResource ThemeAccent}" HorizontalAlignment="Center" VerticalAlignment="Center"/></Border><TextBlock Style="{StaticResource Heading}" Text="实时会话性能" VerticalAlignment="Center" Margin="0"/></DockPanel><TextBlock x:Name="LiveIdentity" Text="在被控端 RDP 会话内运行可获取会话计数器" Style="{StaticResource Hint}" Margin="0,0,0,12"/><UniformGrid Columns="3">
<Border Background="{DynamicResource ThemeSubtle}" CornerRadius="8" Padding="12" Margin="0,0,7,7"><StackPanel><TextBlock Text="服务端输出 FPS" Style="{StaticResource Hint}"/><TextBlock x:Name="LiveFps" Text="—" FontSize="22" FontWeight="SemiBold" Foreground="{DynamicResource ThemeAccent}" Margin="0,4,0,0"/></StackPanel></Border>
<Border Background="{DynamicResource ThemeSubtle}" CornerRadius="8" Padding="12" Margin="0,0,7,7"><StackPanel><TextBlock Text="输入 FPS" Style="{StaticResource Hint}"/><TextBlock x:Name="LiveInput" Text="—" FontSize="22" FontWeight="SemiBold" Foreground="{DynamicResource ThemeAccent}" Margin="0,4,0,0"/></StackPanel></Border>
<Border Background="{DynamicResource ThemeSubtle}" CornerRadius="8" Padding="12" Margin="0,0,0,7"><StackPanel><TextBlock Text="会话 RTT" Style="{StaticResource Hint}"/><TextBlock x:Name="LiveRtt" Text="—" FontSize="22" FontWeight="SemiBold" Foreground="{DynamicResource ThemeAccent}" Margin="0,4,0,0"/></StackPanel></Border>
<Border Background="{DynamicResource ThemeSubtle}" CornerRadius="8" Padding="12" Margin="0,0,7,7"><StackPanel><TextBlock Text="GPU 引擎峰值" Style="{StaticResource Hint}"/><TextBlock x:Name="LiveGpu" Text="—" FontSize="22" FontWeight="SemiBold" Foreground="{DynamicResource ThemeAccent}" Margin="0,4,0,0"/></StackPanel></Border>
<Border Background="{DynamicResource ThemeSubtle}" CornerRadius="8" Padding="12" Margin="0,0,7,7"><StackPanel><TextBlock Text="NVIDIA 编码" Style="{StaticResource Hint}"/><TextBlock x:Name="LiveEncode" Text="—" FontSize="22" FontWeight="SemiBold" Foreground="{DynamicResource ThemeAccent}" Margin="0,4,0,0"/></StackPanel></Border>
<Border Background="{DynamicResource ThemeSubtle}" CornerRadius="8" Padding="12" Margin="0,0,0,7"><StackPanel><TextBlock Text="CPU（全机）" Style="{StaticResource Hint}"/><TextBlock x:Name="LiveCpu" Text="—" FontSize="22" FontWeight="SemiBold" Foreground="{DynamicResource ThemeAccent}" Margin="0,4,0,0"/></StackPanel></Border>
<Border Background="{DynamicResource ThemeSubtle}" CornerRadius="8" Padding="12" Margin="0,0,7,0"><StackPanel><TextBlock Text="内存（全机）" Style="{StaticResource Hint}"/><TextBlock x:Name="LiveMemory" Text="—" FontSize="22" FontWeight="SemiBold" Foreground="{DynamicResource ThemeAccent}" Margin="0,4,0,0"/></StackPanel></Border>
<Border Background="{DynamicResource ThemeSubtle}" CornerRadius="8" Padding="12" Margin="0,0,7,0"><StackPanel><TextBlock Text="输入延迟" Style="{StaticResource Hint}"/><TextBlock x:Name="LiveDelay" Text="—" FontSize="22" FontWeight="SemiBold" Foreground="{DynamicResource ThemeAccent}" Margin="0,4,0,0"/></StackPanel></Border>
<Border Background="{DynamicResource ThemeSubtle}" CornerRadius="8" Padding="12"><StackPanel><TextBlock Text="带宽估计 (kbps)" Style="{StaticResource Hint}"/><TextBlock x:Name="LiveBandwidth" Text="—" FontSize="22" FontWeight="SemiBold" Foreground="{DynamicResource ThemeAccent}" Margin="0,4,0,0"/></StackPanel></Border>
</UniformGrid><TextBlock Text="最近 60 次服务端输出帧率" FontWeight="SemiBold" Margin="0,12,0,7"/><Border BorderBrush="{DynamicResource ThemeLine}" BorderThickness="1" Background="{DynamicResource ThemeSubtle}" CornerRadius="9" Padding="8"><Canvas x:Name="LivePlot" Height="175" ClipToBounds="True"/></Border><TextBlock x:Name="LiveAverage" Style="{StaticResource Hint}" Text="平均 / 最低：不可用"/><TextBlock x:Name="LiveDrops" Text="丢帧：不可用" Margin="0,8,0,0" TextWrapping="Wrap"/><TextBlock x:Name="LiveAdvice" Style="{StaticResource Hint}" Text="尚未开始采样"/><TextBlock x:Name="LiveRaw" Visibility="Collapsed" TextWrapping="Wrap" FontFamily="Consolas, Microsoft YaHei UI" FontSize="11" Margin="0,10,0,0"/></StackPanel></Border>
<StackPanel x:Name="SessionToolsModule" Grid.Column="1" Margin="16,0,0,0">
<TextBlock Text="会话监控与诊断" FontSize="16" FontWeight="SemiBold" Margin="0,0,0,3"/><TextBlock Style="{StaticResource Hint}" TextWrapping="Wrap" Text="在此控制采样、检查会话并导出报告。"/>
<Border Style="{StaticResource SettingRow}"><StackPanel><DockPanel Margin="0,0,0,10"><Border CornerRadius="8" Width="28" Height="28" Background="{DynamicResource ThemeSelection}" Margin="0,0,9,0"><TextBlock FontFamily="Segoe MDL2 Assets" Text="&#xE768;" FontSize="15" Foreground="{DynamicResource ThemeAccent}" HorizontalAlignment="Center" VerticalAlignment="Center"/></Border><TextBlock Style="{StaticResource Heading}" Text="监控控制" VerticalAlignment="Center" Margin="0"/></DockPanel><TextBlock Text="采样间隔" FontWeight="Medium"/><ComboBox x:Name="LiveInterval" Margin="0,7,0,12"/><UniformGrid Columns="3" Margin="-4,0,-4,0">
<Button x:Name="LiveStart" Content="开始监控" Style="{StaticResource Primary}" Tag="&#xE768;" ContentTemplate="{StaticResource ToolLabel}" HorizontalAlignment="Stretch" Padding="5,7" Margin="4,4"/>
<Button x:Name="LiveStop" Content="停止" Tag="&#xE71A;" ContentTemplate="{StaticResource ToolLabel}" HorizontalAlignment="Stretch" Padding="5,7" Margin="4,4"/>
<Button x:Name="LiveOverlay" Content="悬浮监控" Tag="&#xE8A7;" ContentTemplate="{StaticResource ToolLabel}" HorizontalAlignment="Stretch" Padding="5,7" Margin="4,4"/></UniformGrid><TextBlock Style="{StaticResource Hint}" Text="双击悬浮窗切换精简与详细模式，拖动可移动，滚轮调节透明度。时间从本次 RDP 接入算起，分辨率取自悬浮窗所在屏幕。码率为实时发送速率，带宽为当前通道估计值。采集异常请点「查看原始样本」。按 Ctrl + Alt + F10 或使用设置开关关闭。" TextWrapping="Wrap" Margin="0,0,0,8"/>
<UniformGrid Columns="2" Margin="-4,0,-4,0">
<Button x:Name="LiveToggleRaw" Content="查看原始样本" Tag="&#xE8A5;" ContentTemplate="{StaticResource ToolLabel}" HorizontalAlignment="Stretch" Padding="5,7" Margin="4,4"/>
<Button x:Name="LiveCsv" Content="导出 CSV" Tag="&#xE896;" ContentTemplate="{StaticResource ToolLabel}" HorizontalAlignment="Stretch" Padding="5,7" Margin="4,4"/></UniformGrid></StackPanel></Border>
<Border Style="{StaticResource SettingRow}"><StackPanel><DockPanel Margin="0,0,0,10"><Border CornerRadius="8" Width="28" Height="28" Background="{DynamicResource ThemeSelection}" Margin="0,0,9,0"><TextBlock FontFamily="Segoe MDL2 Assets" Text="&#xE90F;" FontSize="15" Foreground="{DynamicResource ThemeAccent}" HorizontalAlignment="Center" VerticalAlignment="Center"/></Border><TextBlock Style="{StaticResource Heading}" Text="会话检测工具" VerticalAlignment="Center" Margin="0"/></DockPanel><UniformGrid Columns="2" Margin="-4,0,-4,0">
<Button x:Name="SessionEvents" Content="UDP / 编码事件" Style="{StaticResource Primary}" Tag="&#xE9D9;" ContentTemplate="{StaticResource ToolLabel}" HorizontalAlignment="Stretch" Padding="5,7" Margin="4,4"/>
<Button x:Name="Perf" Content="帧率采样" Tag="&#xE9D2;" ContentTemplate="{StaticResource ToolLabel}" HorizontalAlignment="Stretch" Padding="5,7" Margin="4,4"/>
<Button x:Name="Nvidia" Content="NVIDIA 状态" Tag="&#xE950;" ContentTemplate="{StaticResource ToolLabel}" HorizontalAlignment="Stretch" Padding="5,7" Margin="4,4"/>
<Button x:Name="Perfmon" Content="性能监视器" Tag="&#xE7F8;" ContentTemplate="{StaticResource ToolLabel}" HorizontalAlignment="Stretch" Padding="5,7" Margin="4,4"/></UniformGrid><TextBlock Style="{StaticResource Hint}" TextWrapping="Wrap" Text="历史日志并非当前会话；帧率取决于可用计数器。"/></StackPanel></Border>
<Border Style="{StaticResource SettingRow}"><StackPanel><DockPanel Margin="0,0,0,10"><Border CornerRadius="8" Width="28" Height="28" Background="{DynamicResource ThemeSelection}" Margin="0,0,9,0"><TextBlock FontFamily="Segoe MDL2 Assets" Text="&#xE8A5;" FontSize="15" Foreground="{DynamicResource ThemeAccent}" HorizontalAlignment="Center" VerticalAlignment="Center"/></Border><TextBlock Style="{StaticResource Heading}" Text="诊断结果" VerticalAlignment="Center" Margin="0"/></DockPanel><TextBox x:Name="SessionReport" Height="250"><TextBox.Style><Style TargetType="TextBox" BasedOn="{StaticResource Report}"><Style.Triggers><DataTrigger Binding="{Binding Text, ElementName=SessionReport}" Value="进入会话诊断后再启动采样。"><Setter Property="Visibility" Value="Collapsed"/></DataTrigger></Style.Triggers></Style></TextBox.Style></TextBox>
<Border Padding="14,26" CornerRadius="9" Background="{DynamicResource ThemeSubtle}" Margin="0,8,0,0">
<Border.Style><Style TargetType="Border"><Setter Property="Visibility" Value="Collapsed"/><Style.Triggers><DataTrigger Binding="{Binding Text, ElementName=SessionReport}" Value="进入会话诊断后再启动采样。"><Setter Property="Visibility" Value="Visible"/></DataTrigger></Style.Triggers></Style></Border.Style>
<StackPanel><TextBlock Text="&#xE9D9;" FontFamily="Segoe MDL2 Assets" Foreground="{DynamicResource ThemeAccent}" FontSize="25" HorizontalAlignment="Center"/>
<TextBlock Text="等待会话检测" FontWeight="SemiBold" TextAlignment="Center" Margin="0,9,0,0"/>
<TextBlock Text="选择上方检测工具，在这里查看输出。" TextAlignment="Center" TextWrapping="Wrap" Style="{StaticResource Hint}"/></StackPanel></Border>
<CheckBox x:Name="DiagRedact" Content="导出前脱敏" IsChecked="True" Margin="0,10,0,7"/><UniformGrid Columns="2" Margin="-4,0,-4,0">
<Button x:Name="SaveReport" Content="导出诊断报告" Tag="&#xE8A5;" ContentTemplate="{StaticResource ToolLabel}" HorizontalAlignment="Stretch" Padding="5,7" Margin="4,4"/>
<Button x:Name="SaveDiagBundle" Content="导出诊断包" Style="{StaticResource Primary}" Tag="&#xE896;" ContentTemplate="{StaticResource ToolLabel}" HorizontalAlignment="Stretch" Padding="5,7" Margin="4,4"/></UniformGrid></StackPanel></Border>
</StackPanel></Grid></Border></ScrollViewer></TabItem><TabItem Visibility="Collapsed"><TabItem.Header><StackPanel Orientation="Horizontal"><TextBlock FontFamily="Segoe MDL2 Assets" FontSize="16" Text="&#xE8B7;" Width="28" VerticalAlignment="Center"/><TextBlock Text="配置方案" VerticalAlignment="Center"/></StackPanel></TabItem.Header><ScrollViewer VerticalScrollBarVisibility="Auto" HorizontalScrollBarVisibility="Disabled"><Border x:Name="SchemeModule" Style="{StaticResource Card}" Padding="16" Margin="16,12,16,12" MaxWidth="1240" HorizontalAlignment="Center"><StackPanel><TextBlock Text="配置方案管理" FontSize="16" FontWeight="SemiBold" Foreground="{DynamicResource ThemeText}" Margin="0,0,0,12"/><Grid Margin="0" MaxWidth="1240" HorizontalAlignment="Center"><Grid.ColumnDefinitions><ColumnDefinition Width="1*"/><ColumnDefinition Width="1.08*"/></Grid.ColumnDefinitions>
<StackPanel Grid.Column="0" Margin="0,0,10,0"><Border Style="{StaticResource SettingRow}"><StackPanel><DockPanel Margin="0,0,0,10"><Border CornerRadius="8" Width="28" Height="28" Background="{DynamicResource ThemeSelection}" Margin="0,0,9,0"><TextBlock FontFamily="Segoe MDL2 Assets" Text="&#xE8F1;" FontSize="15" Foreground="{DynamicResource ThemeAccent}" HorizontalAlignment="Center" VerticalAlignment="Center"/></Border><TextBlock Style="{StaticResource Heading}" Text="内置优化方案" VerticalAlignment="Center" Margin="0"/></DockPanel><TextBlock Style="{StaticResource Hint}" TextWrapping="Wrap" Text="按使用环境选择预设，先预览再决定是否应用。"/><ListBox x:Name="SchemeBuiltins" Height="235" DisplayMemberPath="Label" Margin="0,12,0,0"/><Button x:Name="SchemePreview" Content="预览选中方案" Style="{StaticResource Primary}" HorizontalAlignment="Right" Margin="0,12,0,0"/></StackPanel></Border>
<Border Style="{StaticResource SettingRow}"><StackPanel><DockPanel Margin="0,0,0,10"><Border CornerRadius="8" Width="28" Height="28" Background="{DynamicResource ThemeSelection}" Margin="0,0,9,0"><TextBlock FontFamily="Segoe MDL2 Assets" Text="&#xE8B7;" FontSize="15" Foreground="{DynamicResource ThemeAccent}" HorizontalAlignment="Center" VerticalAlignment="Center"/></Border><TextBlock Style="{StaticResource Heading}" Text="我的方案" VerticalAlignment="Center" Margin="0"/></DockPanel><TextBlock Text="方案名称" FontWeight="Medium"/><TextBox x:Name="SchemeName" Margin="0,7,0,10"/><DataGrid x:Name="SchemeList" Height="205" AutoGenerateColumns="False" IsReadOnly="True" CanUserAddRows="False" CanUserDeleteRows="False" SelectionMode="Single" HeadersVisibility="Column" GridLinesVisibility="Horizontal" HorizontalGridLinesBrush="{DynamicResource ThemeLine}" BorderBrush="{DynamicResource ThemeLine}" Background="{DynamicResource ThemeSurface}" RowBackground="{DynamicResource ThemeSurface}" AlternatingRowBackground="{DynamicResource ThemeSubtle}" RowHeight="38" ColumnHeaderHeight="36" FontSize="12"><DataGrid.Columns><DataGridTextColumn Header="方案名称" Binding="{Binding Name}" Width="*"/><DataGridTextColumn Header="保存时间" Binding="{Binding Saved}" Width="*"/></DataGrid.Columns></DataGrid><UniformGrid Columns="3" Margin="-4,8,-4,0">
<Button x:Name="SchemeSave" Content="保存当前配置" Tag="&#xE74E;" ContentTemplate="{StaticResource ToolLabel}" HorizontalAlignment="Stretch" Padding="5,7" Margin="4,4"/>
<Button x:Name="SchemeLoad" Content="预览自定义" Tag="&#xE890;" ContentTemplate="{StaticResource ToolLabel}" HorizontalAlignment="Stretch" Padding="5,7" Margin="4,4"/>
<Button x:Name="SchemeCompare" Content="比较差异" Tag="&#xE8AB;" ContentTemplate="{StaticResource ToolLabel}" HorizontalAlignment="Stretch" Padding="5,7" Margin="4,4"/>
<Button x:Name="SchemeDelete" Content="删除" Tag="&#xE74D;" ContentTemplate="{StaticResource ToolLabel}" HorizontalAlignment="Stretch" Padding="5,7" Margin="4,4"/>
<Button x:Name="SchemeImport" Content="导入" Tag="&#xE8B5;" ContentTemplate="{StaticResource ToolLabel}" HorizontalAlignment="Stretch" Padding="5,7" Margin="4,4"/>
<Button x:Name="SchemeExport" Content="导出" Tag="&#xEDE1;" ContentTemplate="{StaticResource ToolLabel}" HorizontalAlignment="Stretch" Padding="5,7" Margin="4,4"/></UniformGrid></StackPanel></Border></StackPanel>
<StackPanel Grid.Column="1"><Border Style="{StaticResource SettingRow}"><StackPanel><DockPanel Margin="0,0,0,10"><Border CornerRadius="8" Width="28" Height="28" Background="{DynamicResource ThemeSelection}" Margin="0,0,9,0"><TextBlock FontFamily="Segoe MDL2 Assets" Text="&#xE890;" FontSize="15" Foreground="{DynamicResource ThemeAccent}" HorizontalAlignment="Center" VerticalAlignment="Center"/></Border><TextBlock Style="{StaticResource Heading}" Text="方案参数预览" VerticalAlignment="Center" Margin="0"/></DockPanel><TextBlock Style="{StaticResource Hint}" TextWrapping="Wrap" Text="查看将要变更的参数；载入后仍需在对应设置页确认应用。"/><TextBox x:Name="SchemeReport" Height="470" Margin="0,12,0,0"><TextBox.Style><Style TargetType="TextBox" BasedOn="{StaticResource Report}"><Style.Triggers><DataTrigger Binding="{Binding Text, ElementName=SchemeReport}" Value=""><Setter Property="Visibility" Value="Collapsed"/></DataTrigger></Style.Triggers></Style></TextBox.Style></TextBox>
<Border Padding="14,26" CornerRadius="9" Background="{DynamicResource ThemeSubtle}" Margin="0,8,0,0">
<Border.Style><Style TargetType="Border"><Setter Property="Visibility" Value="Collapsed"/><Style.Triggers><DataTrigger Binding="{Binding Text, ElementName=SchemeReport}" Value=""><Setter Property="Visibility" Value="Visible"/></DataTrigger></Style.Triggers></Style></Border.Style>
<StackPanel><TextBlock Text="&#xE890;" FontFamily="Segoe MDL2 Assets" Foreground="{DynamicResource ThemeAccent}" FontSize="25" HorizontalAlignment="Center"/>
<TextBlock Text="尚未预览方案" FontWeight="SemiBold" TextAlignment="Center" Margin="0,9,0,0"/>
<TextBlock Text="选择内置或已保存的方案，再点击预览。" TextAlignment="Center" TextWrapping="Wrap" Style="{StaticResource Hint}"/></StackPanel></Border>
<Button x:Name="SchemeStage" Content="载入方案到被控端" Style="{StaticResource Primary}" HorizontalAlignment="Right" Margin="0,12,0,0"/></StackPanel></Border>
<Border Style="{StaticResource SettingRow}"><StackPanel><DockPanel Margin="0,0,0,10"><Border CornerRadius="8" Width="28" Height="28" Background="{DynamicResource ThemeSelection}" Margin="0,0,9,0"><TextBlock FontFamily="Segoe MDL2 Assets" Text="&#xE73E;" FontSize="15" Foreground="{DynamicResource ThemeAccent}" HorizontalAlignment="Center" VerticalAlignment="Center"/></Border><TextBlock Style="{StaticResource Heading}" Text="应用方式" VerticalAlignment="Center" Margin="0"/></DockPanel><TextBlock Text="方案只会载入设置编辑器，不会自动修改系统。请在被控端页面检查参数，再由你确认应用。" TextWrapping="Wrap"/><TextBlock Style="{StaticResource Hint}" TextWrapping="Wrap" Text="建议在修改前记录当前状态；高帧率、图形策略等选项需结合实际会话验证。"/></StackPanel></Border></StackPanel></Grid></StackPanel></Border></ScrollViewer></TabItem><TabItem Visibility="Collapsed"><TabItem.Header><StackPanel Orientation="Horizontal"><TextBlock FontFamily="Segoe MDL2 Assets" FontSize="16" Text="&#xE895;" Width="28" VerticalAlignment="Center"/><TextBlock Text="软件设置" VerticalAlignment="Center"/></StackPanel></TabItem.Header>
<ScrollViewer VerticalScrollBarVisibility="Auto" HorizontalScrollBarVisibility="Disabled">
<StackPanel Margin="18,16,18,18" MaxWidth="1240" HorizontalAlignment="Center">
<Border x:Name="SettingsAppearanceModule" Background="{DynamicResource ThemeSurface}" BorderBrush="{DynamicResource ThemeLine}" BorderThickness="1" CornerRadius="12" Padding="18,16" Margin="0,0,0,12">
<StackPanel>
<Grid Margin="0,0,0,12"><Grid.ColumnDefinitions><ColumnDefinition Width="*"/><ColumnDefinition Width="Auto"/></Grid.ColumnDefinitions><StackPanel><TextBlock Text="外观与操作" FontSize="17" FontWeight="SemiBold" Foreground="{DynamicResource ThemeText}"/><TextBlock Style="{StaticResource Hint}" TextWrapping="Wrap" Text="调整界面显示和启动行为，修改后统一保存。"/></StackPanel><Button x:Name="SaveAppPrefs" Grid.Column="1" Content="保存设置" Style="{StaticResource Primary}" MinWidth="104" Margin="0" VerticalAlignment="Center"/></Grid>
<Grid><Grid.ColumnDefinitions><ColumnDefinition Width="*"/><ColumnDefinition Width="*"/></Grid.ColumnDefinitions><Grid.RowDefinitions><RowDefinition Height="Auto"/><RowDefinition Height="Auto"/><RowDefinition Height="Auto"/></Grid.RowDefinitions>
<Border Grid.Row="0" Grid.Column="0" Background="{DynamicResource ThemeSubtle}" BorderBrush="{DynamicResource ThemeLine}" BorderThickness="1" CornerRadius="9" Padding="11,8" Margin="0,0,8,8"><Grid MinHeight="44"><Grid.ColumnDefinitions><ColumnDefinition Width="34"/><ColumnDefinition Width="*"/><ColumnDefinition Width="180"/></Grid.ColumnDefinitions><Border Width="28" Height="28" CornerRadius="8" Background="{DynamicResource ThemeHover}" VerticalAlignment="Center"><TextBlock FontFamily="Segoe MDL2 Assets" Text="&#xE790;" FontSize="14" Foreground="{DynamicResource ThemeSecondary}" HorizontalAlignment="Center" VerticalAlignment="Center"/></Border><TextBlock Grid.Column="1" Text="界面主题" FontWeight="Medium" VerticalAlignment="Center"/><ComboBox x:Name="AppTheme" Grid.Column="2" MinWidth="140" Width="170" HorizontalAlignment="Right" VerticalAlignment="Center"/></Grid></Border>
<Border Grid.Row="0" Grid.Column="1" Background="{DynamicResource ThemeSubtle}" BorderBrush="{DynamicResource ThemeLine}" BorderThickness="1" CornerRadius="9" Padding="11,8" Margin="8,0,0,8"><Grid MinHeight="44"><Grid.ColumnDefinitions><ColumnDefinition Width="34"/><ColumnDefinition Width="*"/><ColumnDefinition Width="180"/></Grid.ColumnDefinitions><Border Width="28" Height="28" CornerRadius="8" Background="{DynamicResource ThemeHover}" VerticalAlignment="Center"><TextBlock FontFamily="Segoe MDL2 Assets" Text="&#xE8D2;" FontSize="14" Foreground="{DynamicResource ThemeSecondary}" HorizontalAlignment="Center" VerticalAlignment="Center"/></Border><TextBlock Grid.Column="1" Text="界面字号" FontWeight="Medium" VerticalAlignment="Center"/><ComboBox x:Name="AppZoom" Grid.Column="2" MinWidth="140" Width="170" HorizontalAlignment="Right" VerticalAlignment="Center"/></Grid></Border>
<Border Grid.Row="1" Grid.Column="0" Background="{DynamicResource ThemeSubtle}" BorderBrush="{DynamicResource ThemeLine}" BorderThickness="1" CornerRadius="9" Padding="11,8" Margin="0,0,8,8"><Grid MinHeight="44"><Grid.ColumnDefinitions><ColumnDefinition Width="34"/><ColumnDefinition Width="*"/><ColumnDefinition Width="90"/></Grid.ColumnDefinitions><Border Width="28" Height="28" CornerRadius="8" Background="{DynamicResource ThemeHover}" VerticalAlignment="Center"><TextBlock FontFamily="Segoe MDL2 Assets" Text="&#xE8A7;" FontSize="14" Foreground="{DynamicResource ThemeSecondary}" HorizontalAlignment="Center" VerticalAlignment="Center"/></Border><TextBlock Grid.Column="1" Text="记忆窗口大小与位置" FontWeight="Medium" VerticalAlignment="Center"/><CheckBox x:Name="RememberWindow" Style="{StaticResource SettingToggle}" Grid.Column="2" HorizontalAlignment="Right" VerticalAlignment="Center"/></Grid></Border>
<Border Grid.Row="1" Grid.Column="1" Background="{DynamicResource ThemeSubtle}" BorderBrush="{DynamicResource ThemeLine}" BorderThickness="1" CornerRadius="9" Padding="11,8" Margin="8,0,0,8"><Grid MinHeight="44"><Grid.ColumnDefinitions><ColumnDefinition Width="34"/><ColumnDefinition Width="*"/><ColumnDefinition Width="90"/></Grid.ColumnDefinitions><Border Width="28" Height="28" CornerRadius="8" Background="{DynamicResource ThemeHover}" VerticalAlignment="Center"><TextBlock FontFamily="Segoe MDL2 Assets" Text="&#xE72E;" FontSize="14" Foreground="{DynamicResource ThemeSecondary}" HorizontalAlignment="Center" VerticalAlignment="Center"/></Border><TextBlock Grid.Column="1" Text="启动后检查更新" FontWeight="Medium" VerticalAlignment="Center"/><CheckBox x:Name="AutoCheck" ToolTip="启动时仅检查版本，不会在后台自动安装。" Style="{StaticResource SettingToggle}" Grid.Column="2" HorizontalAlignment="Right" VerticalAlignment="Center"/></Grid></Border>
<Border Grid.Row="2" Grid.Column="0" Background="{DynamicResource ThemeSubtle}" BorderBrush="{DynamicResource ThemeLine}" BorderThickness="1" CornerRadius="9" Padding="11,8" Margin="0,0,8,0"><Grid MinHeight="44"><Grid.ColumnDefinitions><ColumnDefinition Width="34"/><ColumnDefinition Width="*"/><ColumnDefinition Width="90"/></Grid.ColumnDefinitions><Border Width="28" Height="28" CornerRadius="8" Background="{DynamicResource ThemeHover}" VerticalAlignment="Center"><TextBlock FontFamily="Segoe MDL2 Assets" Text="&#xE769;" FontSize="14" Foreground="{DynamicResource ThemeSecondary}" HorizontalAlignment="Center" VerticalAlignment="Center"/></Border><TextBlock Grid.Column="1" Text="暂停自动检查" FontWeight="Medium" VerticalAlignment="Center"/><CheckBox x:Name="PauseUpdate" Style="{StaticResource SettingToggle}" Grid.Column="2" HorizontalAlignment="Right" VerticalAlignment="Center"/></Grid></Border>
<Border Grid.Row="2" Grid.Column="1" Background="{DynamicResource ThemeSubtle}" BorderBrush="{DynamicResource ThemeLine}" BorderThickness="1" CornerRadius="9" Padding="11,8" Margin="8,0,0,0"><Grid MinHeight="44"><Grid.ColumnDefinitions><ColumnDefinition Width="34"/><ColumnDefinition Width="*"/><ColumnDefinition Width="90"/></Grid.ColumnDefinitions><Border Width="28" Height="28" CornerRadius="8" Background="{DynamicResource ThemeHover}" VerticalAlignment="Center"><TextBlock FontFamily="Segoe MDL2 Assets" Text="&#xE9D9;" FontSize="14" Foreground="{DynamicResource ThemeSecondary}" HorizontalAlignment="Center" VerticalAlignment="Center"/></Border><TextBlock Grid.Column="1" Text="OSD 悬浮监控" FontWeight="Medium" VerticalAlignment="Center"/><CheckBox x:Name="OsdToggle" AutomationProperties.Name="OSD 悬浮监控" ToolTip="控制当前 OSD 运行状态。独立模式下开关控制托盘监控，Ctrl + Alt + F10 可隐藏本次悬浮窗。" Style="{StaticResource SettingToggle}" Grid.Column="2" HorizontalAlignment="Right" VerticalAlignment="Center"/></Grid></Border>
</Grid></StackPanel></Border>

<Border Style="{StaticResource Card}" Padding="16,14" Margin="0,0,0,12">
<StackPanel>
<DockPanel>
<CheckBox x:Name="ImmersiveMode" DockPanel.Dock="Right" Style="{StaticResource SettingToggle}" AutomationProperties.Name="全屏沉浸模式" Margin="16,0,0,0" VerticalAlignment="Center"/>
<StackPanel><TextBlock Text="全屏沉浸模式" FontSize="16" FontWeight="SemiBold"/>
<TextBlock Style="{StaticResource Hint}" TextWrapping="Wrap" Text="开启后，MyRDP 快速连接以全屏启动，隐藏顶部连接栏。全屏配置和导出文件同样隐藏连接栏。"/></StackPanel>
</DockPanel>
<Border Margin="0,12,0,0" Padding="12,9" CornerRadius="8" Background="{DynamicResource ThemeSubtle}">
<StackPanel>
<TextBlock Text="顶部使用 Windows 原生连接栏。沉浸模式默认隐藏，托盘可单独显示或隐藏当前连接栏，不改变沉浸模式设置。" FontWeight="Medium" TextWrapping="Wrap"/>
<WrapPanel Margin="0,8,0,6"><TextBlock Text="退出全屏快捷键" VerticalAlignment="Center" Margin="0,0,12,0"/>
<ComboBox x:Name="ExitFullKey" Width="170" SelectedValuePath="Tag" AutomationProperties.Name="退出全屏快捷键">
<ComboBoxItem Tag="F6" Content="Ctrl + Alt + F6"/><ComboBoxItem Tag="F7" Content="Ctrl + Alt + F7"/><ComboBoxItem Tag="F8" Content="Ctrl + Alt + F8"/><ComboBoxItem Tag="F10" Content="Ctrl + Alt + F10"/><ComboBoxItem Tag="F11" Content="Ctrl + Alt + F11"/>
</ComboBox></WrapPanel>
<TextBlock Style="{StaticResource Hint}" TextWrapping="Wrap" Text="控制端运行 MyRDP 主程序或独立 OSD 时，Ctrl + Alt + F9 可切换已有的原生连接栏。Ctrl + Alt + Break 可切换全屏。"/>
<DockPanel Margin="0,10,0,4">
<CheckBox x:Name="TrayRequests" DockPanel.Dock="Right" Style="{StaticResource SettingToggle}" AutomationProperties.Name="接收托盘窗口操作" VerticalAlignment="Center" Margin="12,0,0,0"/>
<StackPanel><TextBlock Text="接收托盘窗口操作" FontWeight="SemiBold"/>
<TextBlock Style="{StaticResource Hint}" TextWrapping="Wrap" Text="仅在信任被控端时开启。允许前台全屏 mstsc 通过剪贴板重定向请求退出全屏、最小化、显示或隐藏原生连接栏。控制端只运行独立 OSD 即可，发送会替换两端剪贴板内容。"/></StackPanel>
</DockPanel>
<TextBlock x:Name="BarNotice" Foreground="{DynamicResource ThemeWarning}" TextWrapping="Wrap"/>
</StackPanel></Border>
</StackPanel></Border>
<Border x:Name="SettingsOsdModule" Style="{StaticResource Card}" Padding="16,14" Margin="0,0,0,12">
<StackPanel>
<DockPanel>
<Button x:Name="SaveOsdOptions" DockPanel.Dock="Right" Content="检查并保存" Margin="10,0,0,0" VerticalAlignment="Center"/>
<StackPanel><TextBlock Text="OSD 功能设置" FontSize="16" FontWeight="SemiBold"/>
<TextBlock Style="{StaticResource Hint}" TextWrapping="Wrap" Text="开关自动保存。开机自启在当前用户登录后生效。RDP 接入自动显示，断开自动隐藏。退出主程序后继续在托盘等待。右击悬浮窗可查看编码与色彩的初始协商依据。无发送时，协议最多保留 15 秒。"/></StackPanel>
</DockPanel>
<Grid Margin="0,12,0,0"><Grid.ColumnDefinitions><ColumnDefinition Width="*"/><ColumnDefinition Width="*"/></Grid.ColumnDefinitions>
<Border Grid.Column="0" Background="{DynamicResource ThemeSubtle}" BorderBrush="{DynamicResource ThemeLine}" BorderThickness="1" CornerRadius="9" Padding="11,8" Margin="0,0,8,0"><Grid MinHeight="44"><Grid.ColumnDefinitions><ColumnDefinition Width="34"/><ColumnDefinition Width="*"/><ColumnDefinition Width="90"/></Grid.ColumnDefinitions><Border Width="28" Height="28" CornerRadius="8" Background="{DynamicResource ThemeHover}" VerticalAlignment="Center"><TextBlock FontFamily="Segoe MDL2 Assets" Text="&#xE8A7;" FontSize="14" Foreground="{DynamicResource ThemeSecondary}" HorizontalAlignment="Center" VerticalAlignment="Center"/></Border><TextBlock Grid.Column="1" Text="独立运行" FontWeight="Medium" VerticalAlignment="Center"/><CheckBox x:Name="OsdSeparate" AutomationProperties.Name="独立运行" ToolTip="保存后立即运行，并在开始菜单添加 MyRDP OSD。" Style="{StaticResource SettingToggle}" Grid.Column="2" HorizontalAlignment="Right" VerticalAlignment="Center"/></Grid></Border>
<Border Grid.Column="1" Background="{DynamicResource ThemeSubtle}" BorderBrush="{DynamicResource ThemeLine}" BorderThickness="1" CornerRadius="9" Padding="11,8" Margin="8,0,0,0"><Grid MinHeight="44"><Grid.ColumnDefinitions><ColumnDefinition Width="34"/><ColumnDefinition Width="*"/><ColumnDefinition Width="90"/></Grid.ColumnDefinitions><Border Width="28" Height="28" CornerRadius="8" Background="{DynamicResource ThemeHover}" VerticalAlignment="Center"><TextBlock FontFamily="Segoe MDL2 Assets" Text="&#xE7E8;" FontSize="14" Foreground="{DynamicResource ThemeSecondary}" HorizontalAlignment="Center" VerticalAlignment="Center"/></Border><TextBlock Grid.Column="1" Text="开机自启" FontWeight="Medium" VerticalAlignment="Center"/><CheckBox x:Name="OsdLogin" AutomationProperties.Name="开机自启" ToolTip="当前用户登录 Windows 后只启动独立 OSD，不打开主面板。" Style="{StaticResource SettingToggle}" Grid.Column="2" HorizontalAlignment="Right" VerticalAlignment="Center"/></Grid></Border>
</Grid>
<DockPanel Margin="0,8,0,0"><Button x:Name="RepairOsdLogin" DockPanel.Dock="Right" Content="修复登录自启" Margin="10,0,0,0" VerticalAlignment="Center"/>
<TextBlock x:Name="OsdLoginState" TextWrapping="Wrap" Margin="0,9,0,0" Foreground="{DynamicResource ThemeSecondary}"/></DockPanel>
<TextBlock x:Name="OsdRunState" Style="{StaticResource Hint}" TextWrapping="Wrap" Margin="0,9,0,0"/>
</StackPanel></Border>

<Border x:Name="SettingsMaintenanceModule" Style="{StaticResource Card}" Padding="16,14" Margin="0,0,0,12"><StackPanel><TextBlock Text="软件管理" FontSize="16" FontWeight="SemiBold" Foreground="{DynamicResource ThemeText}"/><TextBlock Style="{StaticResource Hint}" TextWrapping="Wrap" Text="统一管理软件更新、本地数据目录与运行日志。"/>
<Grid Margin="0,12,0,0"><Grid.ColumnDefinitions><ColumnDefinition Width="*"/><ColumnDefinition Width="*"/></Grid.ColumnDefinitions>
<Border x:Name="SettingsUpdateModule" Grid.Column="0" Background="Transparent" BorderBrush="{DynamicResource ThemeLine}" BorderThickness="0,0,1,0" CornerRadius="0" Padding="0,0,16,0" Margin="0"><StackPanel><TextBlock Text="软件更新" FontSize="16" FontWeight="SemiBold" Foreground="{DynamicResource ThemeText}"/><TextBlock Style="{StaticResource Hint}" TextWrapping="Wrap" Text="检查并安装最新版本。" Margin="0,3,0,10"/><StackPanel Orientation="Horizontal" Margin="0,0,0,7"><Button x:Name="CheckUpdate" Content="检查更新" Style="{StaticResource Primary}" MinWidth="104" Margin="0,0,8,0"/><Button x:Name="InstallUpdate" Content="安装更新" MinWidth="104" IsEnabled="False" Margin="0"/></StackPanel><TextBlock Text="更新状态" FontSize="11.5" FontWeight="SemiBold" Foreground="{DynamicResource ThemeSecondary}" Margin="0,0,0,6"/><TextBox x:Name="UpdateReport" Style="{StaticResource Report}" Height="82" MinHeight="76" MaxHeight="90" Padding="10" FontSize="11.5"/></StackPanel></Border>
<Border x:Name="SettingsProgramModule" Grid.Column="1" Background="Transparent" BorderBrush="Transparent" BorderThickness="0" CornerRadius="0" Padding="16,0,0,0" Margin="0"><StackPanel><TextBlock Text="程序与日志" FontSize="16" FontWeight="SemiBold" Foreground="{DynamicResource ThemeText}"/><TextBlock Style="{StaticResource Hint}" TextWrapping="Wrap" Text="管理本地数据和运行记录。" Margin="0,3,0,10"/>
<Border Style="{StaticResource SettingRow}"><Grid MinHeight="46"><Grid.ColumnDefinitions><ColumnDefinition Width="34"/><ColumnDefinition Width="*"/><ColumnDefinition Width="Auto"/></Grid.ColumnDefinitions><Border Width="28" Height="28" CornerRadius="8" Background="{DynamicResource ThemeHover}" VerticalAlignment="Center"><TextBlock FontFamily="Segoe MDL2 Assets" Text="&#xE8E3;" FontSize="14" Foreground="{DynamicResource ThemeSecondary}" HorizontalAlignment="Center" VerticalAlignment="Center"/></Border><StackPanel Grid.Column="1" VerticalAlignment="Center" Margin="0,0,8,0"><TextBlock Text="本地数据目录" FontWeight="Medium"/><TextBlock Style="{StaticResource Hint}" TextWrapping="Wrap" Text="连接记录、方案和本地偏好设置"/></StackPanel><Button x:Name="OpenDataDir" Grid.Column="2" Content="打开目录" VerticalAlignment="Center" Margin="0"/></Grid></Border>
<Border Style="{StaticResource SettingRow}"><Grid MinHeight="46"><Grid.ColumnDefinitions><ColumnDefinition Width="34"/><ColumnDefinition Width="*"/><ColumnDefinition Width="Auto"/></Grid.ColumnDefinitions><Border Width="28" Height="28" CornerRadius="8" Background="{DynamicResource ThemeHover}" VerticalAlignment="Center"><TextBlock FontFamily="Segoe MDL2 Assets" Text="&#xE9D2;" FontSize="14" Foreground="{DynamicResource ThemeSecondary}" HorizontalAlignment="Center" VerticalAlignment="Center"/></Border><StackPanel Grid.Column="1" VerticalAlignment="Center" Margin="0,0,8,0"><TextBlock Text="运行日志" FontWeight="Medium"/><TextBlock Style="{StaticResource Hint}" TextWrapping="Wrap" Text="查看启动与运行过程中的记录"/></StackPanel><Button x:Name="OpenAppLog" Grid.Column="2" Content="查看日志" VerticalAlignment="Center" Margin="0"/></Grid></Border>
</StackPanel></Border>
</Grid></StackPanel></Border>

<Border x:Name="SettingsAboutModule" Background="{DynamicResource ThemeSubtle}" BorderBrush="{DynamicResource ThemeLine}" BorderThickness="1" CornerRadius="10" Padding="14,12"><Grid><Grid.ColumnDefinitions><ColumnDefinition Width="1.05*"/><ColumnDefinition Width="1.35*"/><ColumnDefinition Width="1.2*"/></Grid.ColumnDefinitions>
<StackPanel Grid.Column="0" Margin="0,0,14,0"><TextBlock Text="关于 MyRDP" FontSize="12.5" FontWeight="SemiBold" Foreground="{DynamicResource ThemeText}"/><TextBlock Style="{StaticResource Hint}" TextWrapping="Wrap" LineHeight="19" Text="Windows 原生 RDP 设置与诊断工具，不负责屏幕串流。"/></StackPanel>
<Border Grid.Column="1" BorderBrush="{DynamicResource ThemeLine}" BorderThickness="1,0,1,0" Padding="14,0"><StackPanel><TextBlock Text="诊断边界" FontSize="12.5" FontWeight="SemiBold" Foreground="{DynamicResource ThemeText}"/><TextBlock Style="{StaticResource Hint}" TextWrapping="Wrap" LineHeight="19" Text="TCP / Ping 只反映网络连通性，不代表 RDP 登录或 UDP 会话成功；性能数据取决于系统计数器。"/></StackPanel></Border>
<StackPanel Grid.Column="2" Margin="14,0,0,0"><TextBlock Text="权限提示" FontSize="12.5" FontWeight="SemiBold" Foreground="{DynamicResource ThemeText}"/><TextBlock Style="{StaticResource Hint}" TextWrapping="Wrap" LineHeight="19" Text="部分操作需要管理员权限；发布者签名与权限隔离仍在完善中。"/></StackPanel>
</Grid></Border>
</StackPanel></ScrollViewer></TabItem>
</TabControl><Border Grid.Row="2" Background="{DynamicResource ThemeBar}" BorderBrush="{DynamicResource ThemeBarEdge}" BorderThickness="1,1,1,1" Padding="26,0"><Grid VerticalAlignment="Center"><Grid.ColumnDefinitions><ColumnDefinition Width="Auto"/><ColumnDefinition Width="*"/><ColumnDefinition Width="Auto"/><ColumnDefinition Width="Auto"/></Grid.ColumnDefinitions><StackPanel Orientation="Horizontal" VerticalAlignment="Center"><Ellipse Width="6" Height="6" Fill="{DynamicResource ThemeAccent}" Margin="0,0,8,0"/><TextBlock x:Name="Status" Text="正在启动…" FontSize="11" Foreground="{DynamicResource ThemeText}" VerticalAlignment="Center"/></StackPanel><TextBlock x:Name="DirtyIndicator" Grid.Column="2" Text="正在准备" FontSize="11" Foreground="{DynamicResource ThemeText}" VerticalAlignment="Center" Margin="12,0,18,0"/><TextBlock x:Name="Machine" Grid.Column="3" FontSize="11" Foreground="{DynamicResource ThemeText}" VerticalAlignment="Center"/></Grid></Border></Grid></Window>
'@
$reader = New-Object System.Xml.XmlNodeReader($xaml)
$window = [Windows.Markup.XamlReader]::Load($reader)
$ui = @{}
foreach ($node in $xaml.SelectNodes('//*[@*[local-name()="Name"]]')) {
    $name = $node.GetAttribute('Name','http://schemas.microsoft.com/winfx/2006/xaml')
    if ($name) { $ui[$name] = $window.FindName($name) }
}
$ui.MainTabs.ApplyTemplate()
$script:SidebarSettingsButton=$ui.MainTabs.Template.FindName('SidebarSettingsButton',$ui.MainTabs)
$script:BrandIcon=$ui.WindowBrandIcon
function Set-AppIcon {
    try {
        $bytes=[Convert]::FromBase64String($script:AppIconPngBase64)
        $stream=[IO.MemoryStream]::new($bytes)
        try {
            $decoder=[Windows.Media.Imaging.BitmapDecoder]::Create($stream,[Windows.Media.Imaging.BitmapCreateOptions]::PreservePixelFormat,[Windows.Media.Imaging.BitmapCacheOption]::OnLoad)
            $frame=$decoder.Frames[0];$frame.Freeze()
            $window.Icon=$frame
            if($script:BrandIcon){$script:BrandIcon.Source=$frame}
        } finally {$stream.Dispose()}
    } catch {}
}
Set-AppIcon
if($script:SidebarSettingsButton){$script:SidebarSettingsButton.Add_Click({$ui.MainTabs.SelectedIndex=6})}
function Get-SystemCacheKey($path,$name) { ([string]$path).TrimEnd('\').ToLowerInvariant()+'|'+([string]$name).ToLowerInvariant() }
function Get-RegValue($path,$name) {
    $key=Get-SystemCacheKey $path $name
    if ($script:SystemCacheReady -and -not $script:SystemCacheBypass -and $script:SystemCache.ContainsKey($key)) {
        $entry=$script:SystemCache[$key]
        if ($entry.Exists) { return $entry.Value }
        return $null
    }
    try {
        $value=(Get-ItemProperty -LiteralPath $path -Name $name -ErrorAction Stop).$name
        Set-SystemCacheValue $path $name $value $true
        return $value
    } catch {
        Set-SystemCacheValue $path $name $null $false
        return $null
    }
}
function Set-RegValue($path,$name,$value) {
    if ($null -eq $value) {
        $exists=$false
        try { $null=Get-ItemProperty -LiteralPath $path -Name $name -ErrorAction Stop; $exists=$true } catch {}
        if ($exists) { Remove-ItemProperty -LiteralPath $path -Name $name -ErrorAction Stop }
        Set-SystemCacheValue $path $name $null $false
    } else {
        if (-not (Test-Path -LiteralPath $path)) { New-Item -Path $path -Force | Out-Null }
        New-ItemProperty -LiteralPath $path -Name $name -PropertyType DWord -Value ([int]$value) -Force | Out-Null
        Set-SystemCacheValue $path $name $value $true
    }
    Save-SystemCache
}
function Get-RdpPort {
    $p = Get-RegValue "$stations\RDP-Tcp" 'PortNumber'
    if ($null -eq $p) { 3389 } else { [int]$p }
}
function Add-Options($control,$choices) {
    $control.Items.Clear()
    foreach ($choice in $choices) {
        $item = New-Object Windows.Controls.ComboBoxItem
        $item.Content = $choice[0]; $item.Tag = $choice[1]
        [void]$control.Items.Add($item)
    }
    $control.SelectedIndex = 0
}
function Select-Value($control,$value) {
    foreach ($item in $control.Items) {
        if (($null -eq $value -and $null -eq $item.Tag) -or ($null -ne $value -and $null -ne $item.Tag -and [string]$value -eq [string]$item.Tag)) { $control.SelectedItem = $item; return }
    }
    $item = New-Object Windows.Controls.ComboBoxItem
    $item.Content = "当前自定义值：$value"; $item.Tag = $value
    [void]$control.Items.Add($item); $control.SelectedItem = $item
}
$boolChoices = @(, @('系统默认',$null); , @('启用',1); , @('禁用',0))
$transportChoices = @(, @('系统默认 / 自动',$null); , @('允许 TCP + UDP',2); , @('仅 TCP',1))
$frameChoices = @(, @('系统默认',$null); , @('30 FPS',33); , @('60 FPS',15); , @('90 FPS（实验）',11); , @('120 FPS（实验）',8); , @('144 FPS（实验）',7); , @('240 FPS（实验）',4))
$clientChoices = @(, @('系统默认 / 自动',$null); , @('允许 UDP',0); , @('禁用 UDP / 仅 TCP',1))
$hostFields = [ordered]@{ Transport='SelectTransport'; Gpu='bEnumerateHWBeforeSW'; Encode='AVCHardwareEncodePreferred'; Chroma='AVC444ModePreferred'; Wddm='fEnableWddmDriver'; Frame='DWMFRAMEINTERVAL' }
function Read-HostSettings {
    foreach ($key in $hostFields.Keys) {
        $choices = $boolChoices
        if ($key -eq 'Transport') { $choices = $transportChoices }
        if ($key -eq 'Frame') { $choices = $frameChoices }
        Add-Options $ui[$key] $choices
        $path = if ($key -eq 'Frame') { $stations } else { $policy }
        Select-Value $ui[$key] (Get-RegValue $path $hostFields[$key])
    }
    if (Get-Command Capture-PolicyBaseline -ErrorAction SilentlyContinue) { Capture-PolicyBaseline $hostFields.Keys }
}
function Read-ClientSettings { Add-Options $ui.ClientUdp $clientChoices; Select-Value $ui.ClientUdp (Get-RegValue $client 'fClientDisableUDP'); if (Get-Command Capture-PolicyBaseline -ErrorAction SilentlyContinue) { Capture-PolicyBaseline @('ClientUdp') } }
function Set-Preset($value) {
    Select-Value $ui.Transport 2
    foreach ($key in @('Gpu','Encode','Chroma','Wddm')) { Select-Value $ui[$key] 1 }
    Select-Value $ui.Frame $value
    $ui.Status.Text = '预设已选中，尚未写入注册表。点击应用生效。'
}
function Confirm-Action($msg) { ([Windows.MessageBox]::Show($window,$msg,'MyRDP',[Windows.MessageBoxButton]::YesNo,[Windows.MessageBoxImage]::Warning) -eq [Windows.MessageBoxResult]::Yes) }
function Invoke-Ui($label,[scriptblock]$work) {
    $ui.Status.Text = "$label …"; $window.Cursor = [Windows.Input.Cursors]::Wait
    try { & $work; $ui.Status.Text = "$label 完成 | $(Get-Date -Format 'HH:mm:ss')"; if(Get-Command Write-AppLog -ErrorAction SilentlyContinue){Write-AppLog '操作' ($label+' 完成')} }
    catch { $ui.Status.Text = "$label 失败"; if(Get-Command Write-AppLog -ErrorAction SilentlyContinue){Write-AppLog '错误' ($label+'：'+$_.Exception.Message)}; [void][Windows.MessageBox]::Show($window,$_.Exception.Message,'操作失败') }
    finally { $window.Cursor = [Windows.Input.Cursors]::Arrow }
}
function To-Report($value) { ($value | Out-String -Width 125).Trim() }
function Get-ServiceLabel($svc) {
    if (-not $svc) { return '未找到 / 无法读取' }
    switch ([string]$svc.Status) { 'Running' { '运行中' }; 'Stopped' { '已停止' }; 'Paused' { '已暂停' }; 'StartPending' { '启动中' }; 'StopPending' { '停止中' }; default { '状态：' + $svc.Status } }
}
function Get-PolicyLabel($key,$value) {
    if ($null -eq $value) { return '系统默认' }
    $choices = $boolChoices
    if ($key -eq 'Transport') { $choices = $transportChoices }
    if ($key -eq 'Frame') { $choices = $frameChoices }
    if ($key -eq 'Client') { $choices = $clientChoices }
    foreach ($choice in $choices) { if ($null -ne $choice[1] -and [string]$choice[1] -eq [string]$value) { return [string]$choice[0] } }
    return "自定义值：$value"
}
function Get-RuleLabel($rules,$name) {
    $matches = @($rules | Where-Object { $_.Name -eq $name })
    if (-not $matches.Count) { return '未找到' }
    $allowed = @($matches | Where-Object { [string]$_.Enabled -eq 'True' -and [string]$_.Action -eq 'Allow' -and [string]$_.Direction -eq 'Inbound' })
    if ($allowed.Count) { return '已启用允许规则' }
    return '未启用允许规则'
}
function Switch-Report($details,$raw,$button) {
    if ($raw.Visibility -eq [Windows.Visibility]::Visible) { $raw.Visibility = 'Collapsed'; $details.Visibility = 'Visible'; $button.Content = '查看原始报告' }
    else { $raw.Visibility = 'Visible'; $details.Visibility = 'Collapsed'; $button.Content = '返回简明结果' }
}
function Export-TextReport($raw,$prefix) {
    if ([string]::IsNullOrWhiteSpace($raw.Text)) { throw '请先执行检查。' }
    $dlg = New-Object Microsoft.Win32.SaveFileDialog
    $dlg.Filter = '文本文件 (*.txt)|*.txt'; $dlg.FileName = $prefix + '-' + (Get-Date -Format 'yyyyMMdd-HHmmss') + '.txt'
    if ($dlg.ShowDialog($window)) { [IO.File]::WriteAllText($dlg.FileName,$raw.Text,[Text.Encoding]::UTF8) }
}
function Check-Host {
    $port = Get-RdpPort
    $deny = Get-RegValue $ts 'fDenyTSConnections'
    $svc = Get-Service TermService -ErrorAction SilentlyContinue
    $tcp = @(Get-NetTCPConnection -LocalPort $port -State Listen -ErrorAction SilentlyContinue)
    $udp = @(Get-NetUDPEndpoint -LocalPort $port -ErrorAction SilentlyContinue)
    $est = @(Get-NetTCPConnection -LocalPort $port -State Established -ErrorAction SilentlyContinue)
    $fw = @(Get-NetFirewallRule -PolicyStore ActiveStore -Name 'RemoteDesktop-UserMode-In-*' -ErrorAction SilentlyContinue)
    $rows = @("时间：$(Get-Date)","RDP 端口：$port","远程桌面开关：$(if ($deny -eq 0) {'开启'} elseif ($deny -eq 1) {'关闭'} else {'未知'})","TermService：$($svc.Status)","TCP 监听：$($tcp.Count) 个","UDP 绑定：$($udp.Count) 个","TCP 已建立连接：$($est.Count) 个",'=== TCP / UDP 监听 ===')
    $rows += To-Report ($tcp | Select-Object LocalAddress,LocalPort,OwningProcess | Format-Table -AutoSize)
    $rows += To-Report ($udp | Select-Object LocalAddress,LocalPort,OwningProcess | Format-Table -AutoSize)
    $rows += '=== TCP 对端（可能为子网路由 SNAT 地址） ==='
    $rows += To-Report ($est | Select-Object RemoteAddress,RemotePort,State | Format-Table -AutoSize)
    $rows += '=== 内置防火墙规则（有效策略） ==='
    foreach ($r in $fw) {
        $pf = Get-NetFirewallPortFilter -AssociatedNetFirewallRule $r
        $af = Get-NetFirewallAddressFilter -AssociatedNetFirewallRule $r
        $rows += "$($r.Name) | $($r.Enabled) | $($r.Direction) | $($r.Action) | $($r.Profile) | $($pf.Protocol) $($pf.LocalPort) | 对端：$($af.RemoteAddress -join ',')"
    }
    if (-not $fw.Count) { $rows += '未找到内置规则；检查自定义规则或域策略。' }
    $rows += To-Report (Get-NetConnectionProfile -ErrorAction SilentlyContinue | Select-Object InterfaceAlias,NetworkCategory | Format-Table -AutoSize)
    $rows += To-Report (Get-NetFirewallProfile -PolicyStore ActiveStore -ErrorAction SilentlyContinue | Select-Object Name,Enabled,DefaultInboundAction,DefaultOutboundAction | Format-Table -AutoSize)
    $rows += '=== 显卡 ==='
    $gpus = @(Get-CimInstance Win32_VideoController -ErrorAction SilentlyContinue)
    $rows += To-Report ($gpus | Select-Object Name,DriverVersion | Format-Table -AutoSize)
    $rows += '监听和 Allow 规则不等于端到端可达。'
    $ui.TcpMetric.Text = [string]$tcp.Count
    $ui.UdpMetric.Text = [string]$udp.Count
    $ui.ConnMetric.Text = [string]$est.Count
    $ui.HostRdp.Text = if ($deny -eq 0) { '已开启' } elseif ($deny -eq 1) { '已关闭' } else { '未确认' }
    $ui.HostService.Text = Get-ServiceLabel $svc
    $ui.HostPort.Text = [string]$port
    $ui.HostTcpRule.Text = Get-RuleLabel $fw 'RemoteDesktop-UserMode-In-TCP'
    $ui.HostUdpRule.Text = Get-RuleLabel $fw 'RemoteDesktop-UserMode-In-UDP'
    $ui.HostGpu.Text = if ($gpus.Count) { ($gpus | Select-Object -ExpandProperty Name) -join ' / ' } else { '未读取到显卡信息' }
    $ui.HostChecked.Text = Get-Date -Format 'yyyy-MM-dd HH:mm:ss'
    $ui.HostNotice.Text = '监听和防火墙规则不等于端到端可达。'
    $ui.HostReport.Text = $rows -join $nl
}
function Add-OverviewConfigRow($panel,[string]$label,[string]$value) {
    if ($panel.Children.Count -gt 0) {
        $separator = New-Object Windows.Controls.Border
        $separator.Height = 1
        $separator.Background = $window.FindResource('ThemeLine')
        [void]$panel.Children.Add($separator)
    }
    $row = New-Object Windows.Controls.Grid
    $row.MinHeight = 31
    $row.Margin = '0,1'
    $labelColumn = New-Object Windows.Controls.ColumnDefinition
    $labelColumn.Width = New-Object Windows.GridLength(1.15,[Windows.GridUnitType]::Star)
    $valueColumn = New-Object Windows.Controls.ColumnDefinition
    $valueColumn.Width = New-Object Windows.GridLength(1,[Windows.GridUnitType]::Star)
    [void]$row.ColumnDefinitions.Add($labelColumn)
    [void]$row.ColumnDefinitions.Add($valueColumn)
    $labelText = New-Object Windows.Controls.TextBlock
    $labelText.Text = $label
    $labelText.FontSize = 12
    $labelText.Foreground = $window.FindResource('ThemeSecondary')
    $labelText.VerticalAlignment = [Windows.VerticalAlignment]::Center
    $labelText.TextWrapping = [Windows.TextWrapping]::Wrap
    $labelText.Margin = '0,4,10,4'
    [Windows.Controls.Grid]::SetColumn($labelText,0)
    [void]$row.Children.Add($labelText)
    $valueText = New-Object Windows.Controls.TextBlock
    $valueText.Text = if ([string]::IsNullOrWhiteSpace($value)) { '未确认' } else { $value }
    $valueText.FontSize = 12
    $valueText.FontWeight = [Windows.FontWeights]::Medium
    $valueText.Foreground = $window.FindResource('ThemeText')
    $valueText.TextAlignment = [Windows.TextAlignment]::Right
    $valueText.VerticalAlignment = [Windows.VerticalAlignment]::Center
    $valueText.TextWrapping = [Windows.TextWrapping]::Wrap
    $valueText.Margin = '0,4,0,4'
    [Windows.Controls.Grid]::SetColumn($valueText,1)
    [void]$row.Children.Add($valueText)
    [void]$panel.Children.Add($row)
}
function Get-OverviewAdvancedLabel([string]$id) {
    if (-not $script:Advanced.Contains($id)) { return '未读取' }
    $definition = $script:Advanced[$id]
    $value = Get-RegValue $policy $definition.Name
    if ($null -eq $value) { return '系统默认' }
    foreach ($choice in $definition.Choices) {
        if ($null -ne $choice[1] -and [string]$choice[1] -eq [string]$value) { return [string]$choice[0] }
    }
    return "自定义值：$value"
}
function Get-OverviewResolutionLabel {
    $width = Get-RegValue $policy 'MaxXResolution'
    $height = Get-RegValue $policy 'MaxYResolution'
    if ($null -eq $width -and $null -eq $height) { return '系统默认' }
    if ($null -ne $width -and $null -ne $height) { return "$width × $height" }
    return "部分配置：$width × $height"
}
function Get-OverviewKeepAliveLabel {
    $enabled = Get-RegValue $policy 'KeepAliveEnable'
    $interval = Get-RegValue $policy 'KeepAliveInterval'
    if ($null -eq $enabled) { return '系统默认' }
    if ([int]$enabled -eq 0) { return '禁用' }
    if ($null -eq $interval) { return '已启用 / 默认间隔' }
    return "$interval 分钟"
}
function Update-Overview {
    $port = Get-RdpPort
    $deny = Get-RegValue $ts 'fDenyTSConnections'
    $svc = Get-Service TermService -ErrorAction SilentlyContinue
    $tcp = @(Get-NetTCPConnection -LocalPort $port -State Listen -ErrorAction SilentlyContinue)
    $udp = @(Get-NetUDPEndpoint -LocalPort $port -ErrorAction SilentlyContinue)
    $est = @(Get-NetTCPConnection -LocalPort $port -State Established -ErrorAction SilentlyContinue)
    $clientValue = Get-RegValue $client 'fClientDisableUDP'
    $rdpText = if ($deny -eq 0) { '已启用' } elseif ($deny -eq 1) { '已禁用' } else { '未确认' }
    $serviceText = Get-ServiceLabel $svc
    $clientText = Get-PolicyLabel 'Client' $clientValue
    $transportValue = Get-RegValue $policy $hostFields.Transport
    $transportText = Get-PolicyLabel 'Transport' $transportValue
    $ui.OverviewRdpMetric.Text = if ($deny -eq 0 -and $svc -and $svc.Status -eq 'Running') { '运行中' } elseif ($deny -eq 0) { '服务未运行' } else { $rdpText }
    $ui.OverviewTcpMetric.Text = [string]$tcp.Count
    $ui.OverviewUdpMetric.Text = [string]$udp.Count
    $ui.OverviewChecked.Text = '更新时间：' + (Get-Date -Format 'yyyy-MM-dd HH:mm:ss')

    foreach ($panelName in @('OverviewConnectionRows','OverviewGraphicsRows','OverviewSecurityRows','OverviewResourcesRows')) {
        $ui[$panelName].Children.Clear()
    }

    $fwTcp = @(Get-NetFirewallRule -PolicyStore ActiveStore -Name 'RemoteDesktop-UserMode-In-TCP' -ErrorAction SilentlyContinue)
    $fwUdp = @(Get-NetFirewallRule -PolicyStore ActiveStore -Name 'RemoteDesktop-UserMode-In-UDP' -ErrorAction SilentlyContinue)
    Add-OverviewConfigRow $ui.OverviewConnectionRows '设备名称' $env:COMPUTERNAME
    Add-OverviewConfigRow $ui.OverviewConnectionRows '远程桌面开关' $rdpText
    Add-OverviewConfigRow $ui.OverviewConnectionRows '远程桌面服务' $serviceText
    Add-OverviewConfigRow $ui.OverviewConnectionRows 'RDP 监听端口' ([string]$port)
    Add-OverviewConfigRow $ui.OverviewConnectionRows 'TCP 监听端点' ([string]$tcp.Count)
    Add-OverviewConfigRow $ui.OverviewConnectionRows 'UDP 绑定端点' ([string]$udp.Count)
    Add-OverviewConfigRow $ui.OverviewConnectionRows '当前 TCP 会话' ([string]$est.Count)
    Add-OverviewConfigRow $ui.OverviewConnectionRows 'RDP 传输策略' $transportText
    Add-OverviewConfigRow $ui.OverviewConnectionRows '自动重连' (Get-OverviewAdvancedLabel 'AutoReconnect')
    Add-OverviewConfigRow $ui.OverviewConnectionRows '连接保活' (Get-OverviewKeepAliveLabel)
    Add-OverviewConfigRow $ui.OverviewConnectionRows 'TCP 防火墙入站' (Get-RuleLabel $fwTcp 'RemoteDesktop-UserMode-In-TCP')
    Add-OverviewConfigRow $ui.OverviewConnectionRows 'UDP 防火墙入站' (Get-RuleLabel $fwUdp 'RemoteDesktop-UserMode-In-UDP')

    $hostLabels = [ordered]@{
        Gpu='GPU 硬件渲染'
        Encode='H.264 硬件编码'
        Chroma='AVC444 优先'
        Wddm='WDDM 图形驱动'
        Frame='帧率参数'
    }
    foreach ($key in $hostLabels.Keys) {
        $path = if ($key -eq 'Frame') { $stations } else { $policy }
        $value = Get-RegValue $path $hostFields[$key]
        Add-OverviewConfigRow $ui.OverviewGraphicsRows $hostLabels[$key] (Get-PolicyLabel $key $value)
    }
    foreach ($item in @(
        @('Compression','数据压缩策略'),
        @('ImageQuality','自适应图形质量'),
        @('VisualExperience','图形体验'),
        @('ColorLimit','最大色深'),
        @('MonitorLimit','最大显示器数量')
    )) {
        Add-OverviewConfigRow $ui.OverviewGraphicsRows $item[1] (Get-OverviewAdvancedLabel $item[0])
    }
    Add-OverviewConfigRow $ui.OverviewGraphicsRows '分辨率上限' (Get-OverviewResolutionLabel)

    foreach ($item in @(
        @('Nla','网络级别身份验证（NLA）'),
        @('SecurityLayer','安全层'),
        @('Encryption','连接加密级别'),
        @('PromptPassword','始终要求密码'),
        @('IdleLimit','空闲会话时限'),
        @('ActiveLimit','活动会话时限'),
        @('DisconnectedLimit','断开会话保留时间'),
        @('EndOnLimit','会话超时处理')
    )) {
        Add-OverviewConfigRow $ui.OverviewSecurityRows $item[1] (Get-OverviewAdvancedLabel $item[0])
    }

    Add-OverviewConfigRow $ui.OverviewResourcesRows '本机 RDP 客户端 UDP' $clientText
    foreach ($item in @(
        @('Clipboard','剪贴板'),
        @('Drive','磁盘映射'),
        @('Printer','打印机'),
        @('Audio','音频播放'),
        @('Mic','麦克风'),
        @('Camera','摄像头'),
        @('Com','COM 端口'),
        @('SmartCard','智能卡'),
        @('Pnp','即插即用设备')
    )) {
        Add-OverviewConfigRow $ui.OverviewResourcesRows $item[1] (Get-OverviewAdvancedLabel $item[0])
    }

    $rows = @(
        "检查时间：$(Get-Date -Format 'yyyy-MM-dd HH:mm:ss')",
        "设备：$env:COMPUTERNAME",
        "远程桌面开关：$rdpText",
        "TermService：$serviceText",
        "监听端口：$port",
        "TCP 监听端点：$($tcp.Count)",
        "UDP 绑定端点：$($udp.Count)",
        "当前 TCP 会话：$($est.Count)",
        "RDP 传输策略：$transportText",
        "客户端 UDP 策略：$clientText",
        "TCP 防火墙入站：$(Get-RuleLabel $fwTcp 'RemoteDesktop-UserMode-In-TCP')",
        "UDP 防火墙入站：$(Get-RuleLabel $fwUdp 'RemoteDesktop-UserMode-In-UDP')",
        '',
        '=== 图形与显示 ==='
    )
    foreach ($key in $hostLabels.Keys) {
        $path = if ($key -eq 'Frame') { $stations } else { $policy }
        $value = Get-RegValue $path $hostFields[$key]
        $rows += "$($hostLabels[$key]) [$($hostFields[$key])]：$(Get-PolicyLabel $key $value)"
    }
    foreach ($item in @(@('Compression','数据压缩策略'),@('ImageQuality','自适应图形质量'),@('VisualExperience','图形体验'),@('ColorLimit','最大色深'),@('MonitorLimit','最大显示器数量'))) {
        $definition = $script:Advanced[$item[0]]
        $rows += "$($item[1]) [$($definition.Name)]：$(Get-OverviewAdvancedLabel $item[0])"
    }
    $rows += "分辨率上限：$(Get-OverviewResolutionLabel)"
    $rows += ''
    $rows += '=== 安全与会话 ==='
    foreach ($item in @(@('Nla','网络级别身份验证（NLA）'),@('SecurityLayer','安全层'),@('Encryption','连接加密级别'),@('PromptPassword','始终要求密码'),@('IdleLimit','空闲会话时限'),@('ActiveLimit','活动会话时限'),@('DisconnectedLimit','断开会话保留时间'),@('EndOnLimit','会话超时处理'))) {
        $definition = $script:Advanced[$item[0]]
        $rows += "$($item[1]) [$($definition.Name)]：$(Get-OverviewAdvancedLabel $item[0])"
    }
    $rows += ''
    $rows += '=== 设备与资源重定向 ==='
    $rows += "本机 RDP 客户端 UDP：$clientText"
    foreach ($item in @(@('Clipboard','剪贴板'),@('Drive','磁盘映射'),@('Printer','打印机'),@('Audio','音频播放'),@('Mic','麦克风'),@('Camera','摄像头'),@('Com','COM 端口'),@('SmartCard','智能卡'),@('Pnp','即插即用设备'))) {
        $definition = $script:Advanced[$item[0]]
        $rows += "$($item[1]) [$($definition.Name)]：$(Get-OverviewAdvancedLabel $item[0])"
    }
    $rows += ''
    $rows += '=== 连接策略补充 ==='
    $rows += "自动重连：$(Get-OverviewAdvancedLabel 'AutoReconnect')"
    $rows += "连接保活：$(Get-OverviewKeepAliveLabel)"
    $rows += '提示：监听端点数量不代表公网/局域网端到端可达；UDP 绑定也不代表当前 RDP 会话正在使用 UDP。'
    $ui.OverviewSummary.Text = $rows -join $nl
}

function Read-Events($log,$ids) {
    try { @(Get-WinEvent -FilterHashtable @{LogName=$log; Id=$ids; StartTime=(Get-Date).AddHours(-24)} -MaxEvents 80) }
    catch { if ($_.FullyQualifiedErrorId -like 'NoMatchingEventsFound*') { @() } else { throw } }
}
function Event-Text($evt) { if ($null -eq $evt) { return '无匹配事件' }; "[$($evt.TimeCreated)] ID $($evt.Id)" + $nl + $evt.Message }
function Check-Session {
    $events = @(Read-Events 'Microsoft-Windows-RemoteDesktopServices-RdpCoreTS/Operational' @(131,132,162,170))
    $udpLast = $events | Where-Object { $_.Id -eq 131 -and ($_.ToXml() -match '(?i)>UDP<' -or $_.Message -match '(?i)\bUDP\b') } | Select-Object -First 1
    $avc = $events | Where-Object Id -eq 162 | Select-Object -First 1
    $enc = $events | Where-Object Id -eq 170 | Select-Object -First 1
    try { $sessionInfo = Get-LocalSessionReport } catch { $sessionInfo = $_.Exception.Message }
    $r = @('当前进程会话 ID：'+[Diagnostics.Process]::GetCurrentProcess().SessionId,'当前会话名：'+$env:SESSIONNAME,'=== Windows 会话列表 ===',($sessionInfo -join $nl),'最近 24 小时：历史事件，不代表当前会话。', ('UDP：' + $(if ($udpLast) {'发现 UDP 接入证据'} else {'未找到证据（不等于不通）'})), (Event-Text $udpLast), ('AVC444：' + $(if ($avc -and $avc.Message -match '(?i)AVC\s+Available\s*:\s*1' -and $avc.Message -match '(?i)Initial\s+Profile\s*:\s*2048') {'最近事件符合 AVC444 特征'} else {'未自动确认'})), (Event-Text $avc), ('硬件编码：' + $(if ($enc -and $enc.Message -match '(?i)AVC\s+hardware\s+encoder\s+enabled\s*:\s*1') {'最近事件报告启用'} else {'未自动确认'})), (Event-Text $enc),'=== 原始事件 ===')
    foreach ($e in ($events | Select-Object -First 30)) { $r += Event-Text $e; $r += '' }
    $ui.SessionReport.Text = $r -join $nl
}
function Check-Perf {
    $r = @('=== 实际帧率：连续 3 次采样 ===','RemoteFX Graphics 格式化计数器（若存在），各实例分别显示。')
    $classes = @(Get-CimClass -ClassName 'Win32_PerfFormattedData_*RemoteFX*' -ErrorAction SilentlyContinue | Where-Object { $_.CimClassName -match 'Graphics' })
    if (-not $classes.Count) { $ui.SessionReport.Text = ($r + '未找到对应计数器；请打开 perfmon 查找 RemoteFX Graphics，此处不能报告实际 FPS。') -join $nl; return }
    for ($i=1; $i -le 3; $i++) {
        $r += "--- 样本 $i / $(Get-Date -Format 'HH:mm:ss') ---"
        foreach ($cl in $classes) {
            $instances = @(Get-CimInstance -ClassName $cl.CimClassName -ErrorAction SilentlyContinue)
            $names = @($cl.CimClassProperties | Where-Object Name -match '^(Name|InputFrames|OutputFrames|AverageEncoding|FramesSkipped|FrameQuality)' | Select-Object -ExpandProperty Name)
            if (-not $instances.Count -or -not $names.Count) { $r += '无有效样本'; continue }
            foreach ($inst in $instances) { $r += To-Report ($inst | Select-Object -Property $names | Format-List) }
        }
        if ($i -lt 3) { Start-Sleep -Seconds 1 }
    }
    $ui.SessionReport.Text = $r -join $nl
}
function Run-Tailscale([string[]]$arguments) {
    $cmd = Get-Command tailscale.exe -ErrorAction SilentlyContinue
    $exe = if ($cmd) { $cmd.Source } else { Join-Path $env:ProgramFiles 'Tailscale\tailscale.exe' }
    if (-not (Test-Path -LiteralPath $exe)) { throw '本机未找到 Tailscale CLI。' }
    $old = $ErrorActionPreference; $ErrorActionPreference = 'Continue'
    try { $result = & $exe @arguments 2>&1; $code = $LASTEXITCODE } finally { $ErrorActionPreference = $old }
    $raw=($result|Out-String -Width 150).Trim()
    $route=if($raw -match '(?im)via DERP\(([^)]+)\)'){'检测到 DERP 中继：'+$Matches[1]}elseif($raw -match '(?im)via ([0-9.]+):[0-9]+'){'检测到对等直连路径：'+$Matches[1]}elseif($raw -match '(?im)direct'){'结果包含 Direct 直连证据'}elseif($arguments[0] -eq 'ping'){'未能从输出确定直连或中继'}else{'状态信息如下'}
    $ui.ClientReport.Text = @("tailscale $($arguments -join ' ')","退出码：$code",$route,$raw,'说明：Tailscale 路径不等同于 RDP UDP 会话状态。') -join $nl
}
function Update-ClientReportSummary {
    $raw=[string]$ui.ClientReport.Text
    if ([string]::IsNullOrWhiteSpace($raw) -or $raw -match '^(暂无检测结果|连接记录正在准备)') {
        $summary='暂无检测结果。请先选择一项网络检测。'
    } elseif ($raw -match '^(正在检测|正在测试)') {
        $summary=$raw.Trim()
    } elseif ($raw -match '(?im)via DERP\(([^)]+)\)') {
        $summary='当前通过 Tailscale DERP 中继连接，节点：'+$Matches[1]+'。'
    } elseif ($raw -match '(?im)via ([0-9.]+):([0-9]+)') {
        $summary='已检测到 Tailscale 点对点直连路径：'+$Matches[1]+'。'
    } elseif ($raw -match '(?im)\bUDP:\s*true') {
        $nearest=if($raw -match '(?im)Nearest DERP:\s*([^\r\n]+)'){$Matches[1].Trim()}else{''}
        $summary=if($nearest){'UDP 网络能力可用；最近 DERP 节点：'+$nearest+'。注意：UDP 可用不等于当前连接已建立点对点直连。'}else{'UDP 网络能力可用；这不代表当前连接已经建立点对点直连。'}
    } elseif ($raw -match '(?im)\bUDP:\s*false') {
        $summary='当前网络的 UDP 探测未通过，Tailscale 可能需要使用 DERP 中继。'
    } elseif ($raw -match '(?im)TCP 握手：成功') {
        $summary='目标 TCP 端口可以连接；这不代表 RDP 身份验证或 UDP 会话已经成功。'
    } elseif ($raw -match '(?im)TCP 握手：失败|检测失败|连接超时') {
        $summary='检测未通过或发生超时，请展开详细输出查看原因。'
    } elseif ($raw -match '(?im)往返延迟：([0-9]+)\s*ms') {
        $summary='目标 ICMP 往返延迟：'+$Matches[1]+' ms。ICMP 结果不等同于 RDP UDP 延迟。'
    } elseif ($raw -match '(?im)解析目标：') {
        $summary='DNS 解析已完成，解析地址请展开详细输出查看。'
    } elseif ($raw -match '(?im)IPv4 总长度') {
        $summary='IPv4 MTU 探测已完成；ICMP 超时不一定代表 MTU 异常。'
    } elseif ($raw -match '(?im)LinkSpeed|InterfaceDescription') {
        $summary='已读取本机网卡状态和链路速率。'
    } elseif ($raw -match '(?im)客户端多传输日志|无匹配日志') {
        $summary='已读取 RDP 客户端连接事件；事件记录不一定代表当前会话的 UDP 状态。'
    } elseif ($raw -match '(?im)Trace complete|跟踪完成|over a maximum of') {
        $summary='路由追踪已完成，跳数与各节点延迟请展开详细输出查看。'
    } else {
        $summary='检测已完成。展开详细输出可查看完整结果。'
    }
    $empty=[string]::IsNullOrWhiteSpace($raw) -or $raw -match '^(暂无检测结果|连接记录正在准备)'
    $ui.NetworkEmpty.Visibility=if ($empty) {'Visible'} else {'Collapsed'}
    $ui.NetworkOutput.Visibility=if ($empty) {'Collapsed'} else {'Visible'}
    $ui.ClientReportSummary.Text=$summary
}
function Get-Target {
    $address = $ui.Target.Text.Trim(); $port = 0
    if ($address -notmatch '^[a-zA-Z0-9_.:\-]+$' -or $address.StartsWith('-')) { throw '请输入有效 IP 或主机名。IPv6 不带方括号。' }
    if (-not [int]::TryParse($ui.TargetPort.Text.Trim(),[ref]$port) -or $port -lt 1 -or $port -gt 65535) { throw '端口必须为 1–65535。' }
    @{ Address=$address; Port=$port }
}
function Get-PanelVersion($path) {
    $content = [IO.File]::ReadAllText($path)
    $m = [regex]::Match($content,'(?m)^\$script:AppVersion\s*=\s*''(\d+\.\d+\.\d+)''\s*$')
    if (-not $m.Success) { throw '无法确认程序版本号。' }
    $tokens = $null; $errors = $null
    [void][Management.Automation.Language.Parser]::ParseFile($path,[ref]$tokens,[ref]$errors)
    if ($errors.Count -gt 0) { throw "脚本语法校验失败：$($errors[0].Message)" }
    return [version]$m.Groups[1].Value
}
function Get-GitBlobSha([byte[]]$bytes) {
    [byte[]]$objectBytes = [Text.Encoding]::ASCII.GetBytes("blob $($bytes.Length)" + [char]0) + $bytes
    $hasher = [Security.Cryptography.SHA1]::Create()
    try { [BitConverter]::ToString($hasher.ComputeHash($objectBytes)).Replace('-','').ToLowerInvariant() }
    finally { $hasher.Dispose() }
}
function Find-Update {
    $script:Release = $null; $ui.InstallUpdate.IsEnabled = $false
    [Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
    $snapshot = Invoke-RestMethod -Uri "https://api.github.com/repos/$repo/contents/RDP-Panel.ps1?ref=main" -Headers @{'User-Agent'='MyRDP';Accept='application/vnd.github+json';'Cache-Control'='no-cache'} -TimeoutSec 25
    if ($snapshot.type -ne 'file' -or $snapshot.path -cne 'RDP-Panel.ps1' -or $snapshot.encoding -ne 'base64' -or $snapshot.sha -notmatch '^[0-9a-fA-F]{40}$' -or $snapshot.size -lt 3 -or $snapshot.size -gt 900000) { throw '更新文件信息异常，已取消安装。' }
    [byte[]]$bytes = [Convert]::FromBase64String($snapshot.content)
    if ($bytes.Length -ne $snapshot.size -or (Get-GitBlobSha $bytes) -ine $snapshot.sha) { throw '更新文件完整性校验失败。' }
    if ($bytes[0] -ne 239 -or $bytes[1] -ne 187 -or $bytes[2] -ne 191) { throw '缺少 UTF-8 BOM。' }
    $source = [Text.Encoding]::UTF8.GetString($bytes,3,$bytes.Length-3)
    $match = [regex]::Match($source,'(?m)^\$script:AppVersion\s*=\s*''(\d+\.\d+\.\d+)''\s*$')
    if (-not $match.Success) { throw '无法识别仓库版本号。' }
    $remote = [version]$match.Groups[1].Value
    $ui.UpdateReport.Text = @("当前版本：$script:AppVersion","最新版本：$remote","更新文件完整性与脚本语法校验通过（未验证发布者签名）。") -join $nl
    if ($remote -le [version]$script:AppVersion) { $ui.UpdateReport.AppendText($nl+'未发现更高版本。'); return }
    $tokens = $null; $errors = $null
    [void][Management.Automation.Language.Parser]::ParseInput($source,[ref]$tokens,[ref]$errors)
    if ($errors.Count -gt 0) { throw "更新脚本语法校验失败：$($errors[0].Message)" }
    $script:Release = @{Version=$remote; Bytes=$bytes; BlobSha=$snapshot.sha; Size=$bytes.Length}
    $ui.InstallUpdate.IsEnabled = $true
    $ui.UpdateReport.AppendText($nl+'发现新版本，点击“安装更新”后才会替换本地程序。')
}
function Replace-LocalFile($source,$destination,$backup=$null) {
    if ([string]::IsNullOrWhiteSpace([string]$source) -or [string]::IsNullOrWhiteSpace([string]$destination)) { throw '文件替换路径不能为空。' }
    $sourcePath=[IO.Path]::GetFullPath([string]$source)
    $destinationPath=[IO.Path]::GetFullPath([string]$destination)
    if ([string]::Equals($sourcePath,$destinationPath,[StringComparison]::OrdinalIgnoreCase)) { throw '源文件与目标文件不能相同。' }
    if (-not [IO.File]::Exists($sourcePath)) { throw '待替换的临时文件不存在。' }
    $directory=[IO.Path]::GetDirectoryName($destinationPath)
    $sourceDirectory=[IO.Path]::GetDirectoryName($sourcePath)
    if (-not [string]::Equals($sourceDirectory,$directory,[StringComparison]::OrdinalIgnoreCase)) { throw '临时文件与目标文件必须位于同一目录。' }
    if (-not [IO.Directory]::Exists($directory)) { throw '目标文件目录不存在。' }
    if (-not [IO.File]::Exists($destinationPath)) { [IO.File]::Move($sourcePath,$destinationPath); return }
    $keepBackup=-not [string]::IsNullOrWhiteSpace([string]$backup)
    if ($keepBackup) {
        $backupPath=[IO.Path]::GetFullPath([string]$backup)
        if (-not [string]::Equals([IO.Path]::GetDirectoryName($backupPath),$directory,[StringComparison]::OrdinalIgnoreCase)) { throw '备份文件必须与目标文件位于同一目录。' }
        if ([string]::Equals($backupPath,$sourcePath,[StringComparison]::OrdinalIgnoreCase) -or [string]::Equals($backupPath,$destinationPath,[StringComparison]::OrdinalIgnoreCase)) { throw '备份路径不能与源文件或目标文件相同。' }
        if ([IO.Directory]::Exists($backupPath)) { throw '备份路径指向一个目录。' }
    } else {
        $backupPath=Join-Path $directory ('.myrdp-rollback-'+[guid]::NewGuid().ToString('N')+'.tmp')
    }
    $priorBackup=$null
    if ([IO.File]::Exists($backupPath)) {
        $priorBackup=Join-Path $directory ('.myrdp-prior-'+[guid]::NewGuid().ToString('N')+'.tmp')
        [IO.File]::Move($backupPath,$priorBackup)
    }
    try {
        [IO.File]::Move($destinationPath,$backupPath)
    } catch {
        if ($priorBackup -and [IO.File]::Exists($priorBackup) -and -not [IO.File]::Exists($backupPath)) { [IO.File]::Move($priorBackup,$backupPath) }
        throw
    }
    try {
        [IO.File]::Move($sourcePath,$destinationPath)
    } catch {
        $installError=$_.Exception.Message
        try {
            if (-not [IO.File]::Exists($destinationPath) -and [IO.File]::Exists($backupPath)) { [IO.File]::Move($backupPath,$destinationPath) }
        } catch {
            throw "替换文件失败，恢复原文件也失败。旧文件保留在：$backupPath。替换错误：$installError；恢复错误：$($_.Exception.Message)"
        }
        if ($priorBackup -and [IO.File]::Exists($priorBackup) -and -not [IO.File]::Exists($backupPath)) {
            try { [IO.File]::Move($priorBackup,$backupPath) } catch { throw "原文件已恢复，但旧备份未能还原，备份暂存位置：$priorBackup。原因：$($_.Exception.Message)" }
        }
        throw
    }
    if ($keepBackup) {
        if ($priorBackup -and [IO.File]::Exists($priorBackup)) { try { [IO.File]::Delete($priorBackup) } catch {} }
    } else {
        try { [IO.File]::Delete($backupPath) } catch {}
    }
}
# Only replace independent, parameterless functions. Any other text change
# (including event subscriptions, XAML and compiled types) needs a fresh host.
function Get-PanelPatch($source) {
    $tokens=$null; $errors=$null
    $ast=[Management.Automation.Language.Parser]::ParseInput($source,[ref]$tokens,[ref]$errors)
    if ($errors.Count) { throw $errors[0].Message }
    $allowed=@('Get-RdpPort','Get-OverviewResolutionLabel','Get-OverviewKeepAliveLabel',
        'Get-Target','Get-DefaultRdpMetadata','Get-RdpRecordSnapshot','Get-AccessScope',
        'Get-ConnectionProfileLines','Get-DiagnosticReportText','Get-HealthRows',
        'Read-HostSessions','Check-Session','Update-ClientReportSummary')
    $shape=$source; $bodies=@{}
    foreach ($node in ($ast.EndBlock.Statements | Sort-Object { $_.Extent.StartOffset } -Descending)) {
        if ($node -isnot [Management.Automation.Language.FunctionDefinitionAst] -or
            $node.Name -notin $allowed -or $node.Parameters.Count -or $node.IsFilter) { continue }
        $span=$node.Body.Extent
        $bodies[$node.Name]=$span.Text.Substring(1,$span.Text.Length-2)
        $shape=$shape.Remove($span.StartOffset,$span.EndOffset-$span.StartOffset).Insert($span.StartOffset,'{}')
    }
    $shape=$shape -creplace '\A# MyRDP\r?\n\$script:AppVersion = ''\d+\.\d+\.\d+''(?=\r?\n)','VERSION'
    return @{Shape=$shape; Bodies=$bodies}
}
function Set-PanelPatch($before,$after) {
    $saved=@{}
    try {
        foreach ($name in $after.Bodies.Keys) {
            if ([string]::Equals($before.Bodies[$name],$after.Bodies[$name],[StringComparison]::Ordinal)) { continue }
            $saved[$name]=(Get-Item -LiteralPath "Function:\$name").ScriptBlock
            Set-Item -LiteralPath "Function:script:$name" -Value ([scriptblock]::Create($after.Bodies[$name])) -ErrorAction Stop
        }
    } catch {
        foreach ($name in $saved.Keys) { Set-Item -LiteralPath "Function:script:$name" -Value $saved[$name] }
        throw
    }
}
function Restore-PanelFile($expected) {
    if ((Get-GitBlobSha ([IO.File]::ReadAllBytes($script:AppPath))) -ine $expected) {
        throw '文件在升级期间已变化，停止回滚。上一版保留在 .previous 文件中。'
    }
    Replace-LocalFile "$script:AppPath.previous" $script:AppPath
}
function Clear-PanelTransfer {
    if ($script:Transfer.Timer) { $script:Transfer.Timer.Stop() }
    if ($script:Transfer.Process) { $script:Transfer.Process.Dispose() }
    $script:Transfer.Signal.Dispose()
    $script:Transfer=$null
    $window.IsEnabled=$true
}
function Start-PanelTransfer($pending) {
    $key='Local\MyRDP-'+[guid]::NewGuid().ToString('N')
    $state=@{Key=$key; Version=[string]$pending.Version; Tab=$ui.MainTabs.SelectedIndex
        HostPage=$script:ActiveHostPage; ClientPage=$script:ActiveClientPage
        Tray=(-not $window.IsVisible); Overlay=($null -ne $script:Overlay)
        Monitor=($script:LiveRunning -and -not $script:OsdStartedMonitor)}
    $info=[Diagnostics.ProcessStartInfo]::new()
    $info.FileName=Join-Path $PSHOME 'powershell.exe'
    $info.Arguments='-NoProfile -STA -WindowStyle Hidden -ExecutionPolicy Bypass -File "'+$script:AppPath+'"'
    $info.UseShellExecute=$false
    $info.CreateNoWindow=$true
    $info.EnvironmentVariables['MYRDP_TRANSFER']=ConvertTo-Json $state -Compress
    $script:Transfer=@{Signal=[Threading.EventWaitHandle]::new($false,[Threading.EventResetMode]::ManualReset,$key)
        Blob=$pending.BlobSha; Clock=[Diagnostics.Stopwatch]::StartNew()}
    try {
        $window.IsEnabled=$false
        $ui.UpdateReport.Text='正在启动新版，初始化成功后自动切换…'
        $script:Transfer.Timer=[Windows.Threading.DispatcherTimer]::new()
        $script:Transfer.Timer.Interval=[timespan]::FromMilliseconds(150)
        $script:Transfer.Timer.Add_Tick({
            $job=$script:Transfer
            if (-not $job) { return }
            if (-not $job.Process.HasExited -and $job.Signal.WaitOne(0)) {
                $script:TransferComplete=$true
                Clear-PanelTransfer
                Close-Panel
                return
            }
            if (-not $job.Process.HasExited -and $job.Clock.Elapsed.TotalSeconds -lt 60) { return }
            $job.Timer.Stop()
            try {
                if (-not $job.Process.HasExited) { $job.Process.Kill(); [void]$job.Process.WaitForExit(2000) }
                Restore-PanelFile $job.Blob
                $ui.UpdateReport.Text='新版启动失败或超时，已恢复上一版。'
            } catch { $ui.UpdateReport.Text='自动回滚失败：'+$_.Exception.Message }
            finally { Clear-PanelTransfer }
            $ui.Status.Text=$ui.UpdateReport.Text
        })
        $script:Transfer.Process=[Diagnostics.Process]::Start($info)
        $script:Transfer.Timer.Start()
    } catch { Clear-PanelTransfer; throw }
}
function Complete-PanelTransfer {
    $state=$script:ResumePanel
    if (-not $state) { return }
    if ($state.Tab -ge 0 -and $state.Tab -lt $ui.MainTabs.Items.Count) { $ui.MainTabs.SelectedIndex=$state.Tab }
    if ($state.HostPage -in $script:HostGroups) { Show-HostSection $state.HostPage }
    if ($state.ClientPage -in $script:ClientSections) { Show-ClientSection $state.ClientPage }
    if ($state.Tray) { Initialize-PanelTray }
    if ($state.Monitor -or $state.Overlay) { Initialize-SessionOsd }
    [void]$script:ReadySignal.Set()
    $script:ReadySignal.Dispose()
    try { $owned=$script:PanelMutex.WaitOne(60000) } catch [Threading.AbandonedMutexException] { $owned=$true }
    if (-not $owned) { exit 1 }
    $script:ResumePanel=$null
    $window.Opacity=1
    $window.ShowActivated=$true
    if ($state.Tray) { $script:TrayIcon.Visible=$true; $window.Hide() }
    else { $window.ShowInTaskbar=$true; [void]$window.Activate() }
    $ui.Status.Text="已更新至 v$script:AppVersion"
    $ui.UpdateReport.Text=$ui.Status.Text
    try {
        if ($state.Monitor) { Start-LiveMonitor }
        if ($state.Overlay) { Open-LiveOverlay }
    } catch { $ui.Status.Text+='，监控恢复失败：'+$_.Exception.Message }
}
function Install-Update {
    if ($script:Transfer -or -not $script:StartupReady) { throw '请等待初始化或升级完成。' }
    if (-not $script:Release) { throw '请先检查更新。' }
    $pending = $script:Release
    if (-not (Confirm-Action "安装新版 v$($pending.Version)？程序以管理员权限运行，请确认更新来源可信。不会修改注册表配置。")) { return }
    if ((Get-Item -LiteralPath $script:AppPath).Attributes -band [IO.FileAttributes]::ReparsePoint) { throw '不支持链接文件；请解压到本地独立目录。' }
    if ((Get-PanelVersion $script:AppPath) -ne [version]$script:AppVersion) { throw '磁盘版本已变化，请重新打开面板。' }
    $temp = Join-Path (Split-Path -Parent $script:AppPath) ('.myrdp-' + [guid]::NewGuid().ToString('N') + '.tmp')
    $previous = "$script:AppPath.previous"
    try {
        [IO.File]::WriteAllBytes($temp,[byte[]]$pending.Bytes)
        if ((Get-Item -LiteralPath $temp).Length -ne $pending.Size) { throw '文件长度不匹配。' }
        if ((Get-GitBlobSha ([IO.File]::ReadAllBytes($temp))) -ine $pending.BlobSha) { throw 'Git 文件完整性校验失败，未安装。' }
        if ((Get-PanelVersion $temp) -ne $pending.Version) { throw '版本校验失败，未安装。' }
        $bytes = [IO.File]::ReadAllBytes($temp)
        if ($bytes.Length -lt 3 -or $bytes[0] -ne 239 -or $bytes[1] -ne 187 -or $bytes[2] -ne 191) { throw '缺少 UTF-8 BOM，拒绝安装。' }
        $source=[IO.File]::ReadAllText($temp)
        if (-not [string]::Equals([IO.File]::ReadAllText($script:AppPath),$script:RunningSource,[StringComparison]::Ordinal)) {
            throw '本地源码在运行期间已修改，已停止升级以保留文件。'
        }
        $before=Get-PanelPatch $script:RunningSource
        $after=Get-PanelPatch $source
        $hot=[string]::Equals($before.Shape,$after.Shape,[StringComparison]::Ordinal)
        if (-not $hot) {
            if (Test-PanelDirty) { throw '请先应用或保存当前修改，再升级。' }
            Save-Preferences
            Save-SystemCache
        }
        Replace-LocalFile $temp $script:AppPath $previous
        try {
            if ($hot) { Set-PanelPatch $before $after }
            else { Start-PanelTransfer $pending; return }
        } catch {
            Restore-PanelFile $pending.BlobSha
            throw
        }
        $script:RunningSource=$source
        $script:AppVersion=[string]$pending.Version
        $script:Release=$null
        $ui.InstallUpdate.IsEnabled=$false
        $ui.UpdateReport.Text="已热更新至 v$script:AppVersion，当前窗口和监控保持运行。"
    } finally { if (Test-Path -LiteralPath $temp) { Remove-Item -LiteralPath $temp -Force -ErrorAction SilentlyContinue } }
}
# RDP client records. Read current user only; never read credential secrets.
$script:RdpHistoryRoot = 'HKCU:\Software\Microsoft\Terminal Server Client'
$script:RdpRecords = @()
$script:RdpRecordsReady = $false
$script:RdpDefaultFile = Join-Path ([Environment]::GetFolderPath([Environment+SpecialFolder]::MyDocuments)) 'Default.rdp'
function Assert-RdpUserContext {
    $sid = [System.Security.Principal.WindowsIdentity]::GetCurrent().User.Value
    $session = [Diagnostics.Process]::GetCurrentProcess().SessionId
    $shells = @(Get-CimInstance Win32_Process -Filter ("Name='explorer.exe' AND SessionId=" + $session) -ErrorAction Stop)
    $owners = @($shells | ForEach-Object { $owner = Invoke-CimMethod -InputObject $_ -MethodName GetOwnerSid -ErrorAction Stop; if ($owner.ReturnValue -eq 0) { $owner.Sid } })
    if ($owners -notcontains $sid -or @($owners | Where-Object { $_ -ne $sid }).Count) { throw '无法确认当前进程与桌面用户一致。请使用保存凭据的 Windows 账号运行 MyRDP，不要使用其他管理员账号提权。' }
}
function Initialize-RdpMetadata {
    if (-not ('MyRdpCredentialMetadata' -as [type])) {
        Add-Type -TypeDefinition @'
using System;
using System.Collections.Generic;
using System.ComponentModel;
using System.Runtime.InteropServices;

public static class MyRdpCredentialMetadata {
    [StructLayout(LayoutKind.Sequential, CharSet=CharSet.Unicode)]
    private struct NativeCredential {
        public UInt32 Flags, Type;
        public IntPtr TargetName, Comment;
        public System.Runtime.InteropServices.ComTypes.FILETIME LastWritten;
        public UInt32 CredentialBlobSize;
        public IntPtr CredentialBlob;
        public UInt32 Persist, AttributeCount;
        public IntPtr Attributes, TargetAlias, UserName;
    }
    public sealed class Entry {
        public string Target { get; set; }
        public string UserName { get; set; }
        public UInt32 Type { get; set; }
    }
    [DllImport("advapi32.dll", EntryPoint="CredEnumerateW", CharSet=CharSet.Unicode, SetLastError=true)]
    private static extern bool CredEnumerate(string filter, UInt32 flags, out UInt32 count, out IntPtr credentials);
    [DllImport("advapi32.dll", EntryPoint="CredDeleteW", CharSet=CharSet.Unicode, SetLastError=true)]
    private static extern bool CredDelete(string target, UInt32 type, UInt32 flags);
    [DllImport("advapi32.dll")]
    private static extern void CredFree(IntPtr buffer);
    public static Entry[] List() {
        UInt32 count; IntPtr buffer;
        if (!CredEnumerate("TERMSRV/*", 0, out count, out buffer)) {
            int error=Marshal.GetLastWin32Error();
            if (error==1168) return new Entry[0];
            throw new Win32Exception(error);
        }
        try {
            var result=new List<Entry>();
            for (int i=0; i<count; i++) {
                IntPtr p=Marshal.ReadIntPtr(buffer,i*IntPtr.Size);
                var c=(NativeCredential)Marshal.PtrToStructure(p,typeof(NativeCredential));
                string target=Marshal.PtrToStringUni(c.TargetName);
                if (String.IsNullOrEmpty(target) || !target.StartsWith("TERMSRV/",StringComparison.OrdinalIgnoreCase) || target.Length<=8) continue;
                // Metadata only. Never dereference, copy, display or persist CredentialBlob.
                result.Add(new Entry { Target=target, Type=c.Type, UserName=Marshal.PtrToStringUni(c.UserName) });
            }
            return result.ToArray();
        } finally { CredFree(buffer); }
    }
    public static void Delete(string target, UInt32 type) {
        if (String.IsNullOrEmpty(target) || !target.StartsWith("TERMSRV/",StringComparison.OrdinalIgnoreCase) || target.Length<=8)
            throw new ArgumentException("Only TERMSRV credentials may be deleted.");
        if (!CredDelete(target,type,0)) {
            int error=Marshal.GetLastWin32Error();
            if (error!=1168) throw new Win32Exception(error);
        }
    }
}
'@ -Language CSharp
    }
}
function Test-RdpAddress([string]$address) {
    if ([string]::IsNullOrWhiteSpace($address) -or $address.Length -gt 255) { return $false }
    if ($address -match '^\[([0-9A-Fa-f:.%a-zA-Z_\-]+)\](?::([0-9]{1,5}))?$') {
        $ip = $null
        if (-not [Net.IPAddress]::TryParse($Matches[1],[ref]$ip) -or $ip.AddressFamily -ne [Net.Sockets.AddressFamily]::InterNetworkV6) { return $false }
        if ($Matches[2] -and ([int]$Matches[2] -lt 1 -or [int]$Matches[2] -gt 65535)) { return $false }
        return $true
    }
    $ip = $null
    if ([Net.IPAddress]::TryParse($address,[ref]$ip) -and $ip.AddressFamily -eq [Net.Sockets.AddressFamily]::InterNetworkV6) { return $true }
    if ($address -notmatch '^[a-zA-Z0-9][a-zA-Z0-9_.\-]*(?::([0-9]{1,5}))?$') { return $false }
    return (-not $Matches[1] -or ([int]$Matches[1] -ge 1 -and [int]$Matches[1] -le 65535))
}
function Get-DefaultRdpMetadata {
    if (-not (Test-Path -LiteralPath $script:RdpDefaultFile -PathType Leaf)) { return $null }
    $item = Get-Item -LiteralPath $script:RdpDefaultFile -Force
    if ($item.Attributes -band [IO.FileAttributes]::ReparsePoint) { return $null }
    if ($item.Length -gt 1048576) { return $null }
    $address = ''; $user = ''
    $reader = New-Object IO.StreamReader($script:RdpDefaultFile,$true)
    try {
        while (-not $reader.EndOfStream) {
            $line = $reader.ReadLine()
            if ($line -match '^full address:s:(.*)$') { $address = $Matches[1].Trim() }
            elseif ($line -match '^username:s:(.*)$') { $user = $Matches[1] }
        }
    } finally { $reader.Dispose() }
    if ($address) { [pscustomobject]@{Address=$address;UserName=$user} }
}
function New-RdpRecord($address) {
    [pscustomobject]@{Address=$address; UserName=''; CredentialState='未保存'; HistoryState='无'; Credentials=@(); MruNames=@(); ServerNames=@(); HasDefault=$false; Hint=''; CanConnect=(Test-RdpAddress $address)}
}
function Get-RdpRecordSnapshot {
    Assert-RdpUserContext
    Initialize-RdpMetadata
    $map = @{}
    foreach ($credential in [MyRdpCredentialMetadata]::List()) {
        $address = $credential.Target.Substring(8)
        if (-not $map.ContainsKey($address)) { $map[$address] = New-RdpRecord $address }
        $map[$address].Credentials += $credential
    }
    $mru = Join-Path $script:RdpHistoryRoot 'Default'
    if (Test-Path -LiteralPath $mru) {
        $key = Get-Item -LiteralPath $mru
        foreach ($name in $key.GetValueNames()) {
            if ($name -notmatch '^MRU[0-9]+$') { continue }
            $address = [string]$key.GetValue($name)
            if (-not $address) { continue }
            if (-not $map.ContainsKey($address)) { $map[$address] = New-RdpRecord $address }
            $map[$address].MruNames += $name
        }
    }
    $servers = Join-Path $script:RdpHistoryRoot 'Servers'
    if (Test-Path -LiteralPath $servers) {
        foreach ($key in Get-ChildItem -LiteralPath $servers) {
            $address = [string]$key.PSChildName
            if (-not $address) { continue }
            if (-not $map.ContainsKey($address)) { $map[$address] = New-RdpRecord $address }
            $map[$address].ServerNames += $address
            $map[$address].Hint = [string]$key.GetValue('UsernameHint','')
        }
    }
    $default = Get-DefaultRdpMetadata
    if ($default -and $default.Address) {
        if (-not $map.ContainsKey($default.Address)) { $map[$default.Address] = New-RdpRecord $default.Address }
        $map[$default.Address].HasDefault = $true
        if (-not $map[$default.Address].Hint) { $map[$default.Address].Hint = $default.UserName }
    }
    Read-Profiles
    foreach ($p in $script:Profiles) {
        if (-not $map.ContainsKey($p.ProfileAddress)) { $map[$p.ProfileAddress]=New-RdpRecord $p.ProfileAddress }
    }
    foreach ($row in $map.Values) {
        $p=Get-SavedProfile $row.Address
        $row | Add-Member NoteProperty Alias $(if ($p) { [string]$p.ProfileAlias } else { '' })
        $row | Add-Member NoteProperty Favorite ([bool]($p -and $p.ProfileFavorite))
        $row | Add-Member NoteProperty ProfileState $(if ($p) {'已保存'} else {'系统默认'})
        $names = @($row.Credentials | ForEach-Object { $_.UserName } | Where-Object { $_ } | Select-Object -Unique)
        $row.UserName = if ($names.Count) { $names -join ' / ' } elseif ($row.Hint) { $row.Hint } elseif ($p -and $p.ProfileUserName) { [string]$p.ProfileUserName } else { '未记录' }
        $row.CredentialState = if ($row.Credentials.Count) { '已保存' } else { '未保存' }
        $row.HistoryState = if ($row.MruNames.Count -or $row.ServerNames.Count -or $row.HasDefault) { '有记录' } else { '无' }
    }
    @($map.Values | Sort-Object @{Expression={if ($_.Credentials.Count) {0} else {1}}},Address)
}
function Update-RdpRecordButtons {
    $rows = @($ui.RdpGrid.SelectedItems)
    $hasSingle = $rows.Count -eq 1
    $one = $script:RdpRecordsReady -and $hasSingle -and $rows[0].CanConnect
    $ui.RdpConnectSelected.IsEnabled = $one
    $ui.RdpUseAddress.IsEnabled = $one
    $ui.RdpDeleteSelected.IsEnabled = $script:RdpRecordsReady -and $rows.Count -gt 0
    $ui.RdpDeleteAll.IsEnabled = $script:RdpRecordsReady -and $script:RdpRecords.Count -gt 0

    if ($hasSingle) {
        $selected = $rows[0]
        $displayName = if (-not [string]::IsNullOrWhiteSpace([string]$selected.Alias)) { [string]$selected.Alias } else { [string]$selected.Address }
        $ui.RdpSelection.Text = $displayName
        $ui.RdpCredentialHint.Text = [string]$selected.Address
        $ui.RdpDetailAddress.Text = [string]$selected.Address
        $ui.RdpDetailUserName.Text = [string]$selected.UserName
        $ui.RdpDetailCredential.Text = [string]$selected.CredentialState
        $ui.RdpDetailProfile.Text = [string]$selected.ProfileState
        $ui.RdpDetailHistory.Text = [string]$selected.HistoryState
        $ui.RdpDetailConnectHint.Text = if (-not $selected.CanConnect) {
            '地址格式异常，请先编辑配置。'
        } elseif ($selected.Credentials.Count) {
            '凭据已保存；免密取决于 Windows 凭据策略。'
        } else {
            '未保存凭据，连接时需输入账号和密码。'
        }
    } else {
        $ui.RdpSelection.Text = if ($rows.Count -gt 1) { "已选 $($rows.Count) 条记录" } else { '尚未选择设备' }
        $ui.RdpCredentialHint.Text = '选择设备查看连接信息。'
        $ui.RdpDetailAddress.Text = '—'
        $ui.RdpDetailUserName.Text = '—'
        $ui.RdpDetailCredential.Text = '—'
        $ui.RdpDetailProfile.Text = '—'
        $ui.RdpDetailHistory.Text = '—'
        $ui.RdpDetailConnectHint.Text = '选择设备后可查看详情并连接。'
    }

    $visibleCount = $ui.RdpGrid.Items.Count
    $ui.RdpEmptyState.Visibility = if ($script:RdpRecordsReady -and $visibleCount -eq 0) { [Windows.Visibility]::Visible } else { [Windows.Visibility]::Collapsed }
    $ui.RdpEmptyStateTitle.Text = if ($script:RdpRecords.Count -gt 0) { '没有找到匹配的连接' } else { '暂无连接记录' }
    $ui.RdpEmptyStateHint.Text = if ($script:RdpRecords.Count -gt 0) { '试试其他电脑名称、地址或账号关键词。' } else { '点击“新建连接”添加第一台远程设备。' }
}
function Refresh-RdpRecords {
    $script:RdpRecordsReady = $false
    try {
        $script:RdpRecords = @(Get-RdpRecordSnapshot)
        $script:RdpRecordsReady = $true
        Filter-RdpRecords
        $ui.RdpRecordsStatus.Text = "共 $($script:RdpRecords.Count) 条记录 · $(@($script:RdpRecords | Where-Object { $_.Credentials.Count }).Count) 条已保存凭据"
    } catch {
        $script:RdpRecords = @(); $ui.RdpGrid.ItemsSource = @()
        $ui.RdpRecordsStatus.Text = '读取失败：' + $_.Exception.Message
        throw
    } finally { Update-RdpRecordButtons }
}
$script:BarControl=$null
function Initialize-BarControl {
    if ($script:BarControl) { return }
    Initialize-SessionOsd
    $script:BarControl=[MyRDP.ConnectionBarControl]::new([bool]$ui.ImmersiveMode.IsChecked)
    $script:BarControl.SetExitKey($script:Preferences.ExitKey)
    $script:BarControl.ReceiveRequests([bool]$ui.TrayRequests.IsChecked)
}
$ui.TrayRequests.Add_Click({
    $script:Preferences.TrayRequests=[bool]$ui.TrayRequests.IsChecked
    if ($script:BarControl) {$script:BarControl.ReceiveRequests($script:Preferences.TrayRequests)}
    Invoke-Ui '保存托盘窗口操作设置' { Write-LocalJson $script:PrefsPath $script:Preferences }
})
$ui.ExitFullKey.Add_SelectionChanged({
    $key=[string]$ui.ExitFullKey.SelectedValue
    if (!$key -or $key -eq $script:Preferences.ExitKey) {return}
    $script:Preferences.ExitKey=$key
    if ($script:BarControl) {$script:BarControl.SetExitKey($key)}
    Invoke-Ui '保存退出全屏快捷键' { Write-LocalJson $script:PrefsPath $script:Preferences }
})
$ui.ImmersiveMode.Add_Click({
    if ($script:BarControl) { $script:BarControl.SetDefault([bool]$ui.ImmersiveMode.IsChecked) }
    Invoke-Ui '保存沉浸模式' {
        $script:Preferences.Immersive=[bool]$ui.ImmersiveMode.IsChecked
        Write-LocalJson $script:PrefsPath $script:Preferences
    }
})
$window.Add_Closed({ if ($script:BarControl) { $script:BarControl.Dispose(); $script:BarControl=$null } })
function Connect-RdpAddress([string]$address) {
    Assert-RdpUserContext
    $address = $address.Trim()
    if (-not (Test-RdpAddress $address)) { throw '请输入有效的主机名、IP 或地址:端口。IPv6 带端口时需使用方括号。' }
    $ip = $null
    if ([Net.IPAddress]::TryParse($address,[ref]$ip) -and $ip.AddressFamily -eq [Net.Sockets.AddressFamily]::InterNetworkV6) { $address = '[' + $address + ']' }
    if ($ui.ImmersiveMode.IsChecked) {
        Start-ConfiguredRdp @("full address:s:$address","screen mode id:i:2","displayconnectionbar:i:0")
        return
    }
    # Use Windows' credential handling and existing default connection preferences.
    Start-Process -FilePath (Join-Path ([Environment]::SystemDirectory) 'mstsc.exe') -ArgumentList ('/v:' + $address)
}
function Remove-RdpRecords([bool]$all) {
    Assert-RdpUserContext
    if (-not $script:RdpRecordsReady) { throw '请先成功读取连接记录。' }
    $selected = if ($all) { @($script:RdpRecords) } else { @($ui.RdpGrid.SelectedItems) }
    $addresses = @($selected | ForEach-Object { $_.Address })
    if (-not $addresses.Count) { throw '请选择记录。' }
    $cred = [bool]$ui.RdpCleanCred.IsChecked; $history = [bool]$ui.RdpCleanHistory.IsChecked; $default = [bool]$ui.RdpCleanDefault.IsChecked
    if (-not ($cred -or $history -or $default)) { throw '请至少选择一种清理内容。' }
    $options = @()
    if ($cred) { $options += '已保存的 RDP 登录凭据（下次可能需重新登录）' }
    if ($history) { $options += '历史地址和用户名' }
    if ($default) { $options += '匹配的 Default.rdp 文件（将重置默认连接设置）' }
    $preview = ($addresses | Select-Object -First 10) -join $nl
    if ($addresses.Count -gt 10) { $preview += $nl + '…' }
    if (-not (Confirm-Action ("清理 $($addresses.Count) 个远程地址的以下记录？"+$nl+$preview+$nl+$nl+($options -join $nl)+$nl+$nl+'不会删除远程电脑的 Windows 账号或审计日志。'))) { return }
    $fresh = @(Get-RdpRecordSnapshot | Where-Object { $addresses -contains $_.Address })
    $failures = New-Object 'System.Collections.Generic.List[string]'
    $mru = Join-Path $script:RdpHistoryRoot 'Default'
    $servers = Join-Path $script:RdpHistoryRoot 'Servers'
    foreach ($row in $fresh) {
        if ($cred) {
            foreach ($entry in $row.Credentials) {
                try { [MyRdpCredentialMetadata]::Delete($entry.Target,[uint32]$entry.Type) }
                catch { $failures.Add($row.Address + '：凭据清理失败：' + $_.Exception.Message) }
            }
        }
        if ($history) {
            foreach ($name in $row.MruNames) {
                try {
                    $key = Get-Item -LiteralPath $mru -ErrorAction Stop
                    if ([string]$key.GetValue($name) -eq $row.Address) { Remove-ItemProperty -LiteralPath $mru -Name $name -ErrorAction Stop }
                } catch { $failures.Add($row.Address + '：历史地址清理失败：' + $_.Exception.Message) }
            }
            foreach ($name in $row.ServerNames) {
                try {
                    # Exact child key, not wildcard; never remove unrelated registry trees.
                    if ($name -match '[\\/]') { throw '异常的历史键名。' }
                    $path = Join-Path $servers $name
                    if (Test-Path -LiteralPath $path) { Remove-Item -LiteralPath $path -Recurse -Force -ErrorAction Stop }
                } catch { $failures.Add($row.Address + '：历史用户名清理失败：' + $_.Exception.Message) }
            }
        }
        if ($default -and $row.HasDefault) {
            try {
                $meta = Get-DefaultRdpMetadata
                if ($meta -and $meta.Address -eq $row.Address) { Remove-Item -LiteralPath $script:RdpDefaultFile -Force -ErrorAction Stop }
            } catch { $failures.Add($row.Address + '：默认连接文件清理失败：' + $_.Exception.Message) }
        }
    }
    Refresh-RdpRecords
    if ($failures.Count) { throw ("部分清理失败："+$nl+($failures -join $nl)) }
}
$ui.RdpRefresh.Add_Click({ Invoke-Ui '刷新连接记录' { Refresh-RdpRecords } })
$ui.RdpGrid.Add_SelectionChanged({ Update-RdpRecordButtons })
$ui.RdpConnectSelected.Add_Click({ Invoke-Ui '启动远程桌面' { $row = $ui.RdpGrid.SelectedItem; if (-not $row) { throw '请选择连接。' }; Connect-SavedProfile $row.Address } })
$ui.RdpGrid.Add_MouseDoubleClick({ if ($ui.RdpConnectSelected.IsEnabled -and $_.OriginalSource -is [Windows.DependencyObject]) { $node = $_.OriginalSource; while ($node -and $node -isnot [Windows.Controls.DataGridRow]) { $node = [Windows.Media.VisualTreeHelper]::GetParent($node) }; if ($node -and $node.Item -eq $ui.RdpGrid.SelectedItem) { Invoke-Ui '启动远程桌面' { Connect-SavedProfile $node.Item.Address } } } })
$ui.RdpUseAddress.Add_Click({ if ($ui.RdpGrid.SelectedItem) { Open-ProfileEditor $ui.RdpGrid.SelectedItem.Address } })
$ui.RdpConnectAddress.Add_Click({ Invoke-Ui '启动远程桌面' { Start-ConfiguredRdp @(Get-ConnectionProfileLines) } })
$ui.RdpDeleteSelected.Add_Click({ Invoke-Ui '清理选中记录' { Remove-RdpRecords $false } })
$ui.RdpDeleteAll.Add_Click({ Invoke-Ui '清理全部记录' { Remove-RdpRecords $true } })

# Advanced host policies: only expose values present in the installed machine ADMX.
$script:Advanced = [ordered]@{
    Compression = @{ Group='Graphics'; Name='MaxCompressionLevel'; Label='数据压缩策略'; Choices=@(, @('系统默认',$null); , @('低内存',1); , @('平衡',2); , @('低带宽',3); , @('不使用 RDP 压缩算法',0)) }
    ImageQuality = @{ Group='Graphics'; Name='ImageQuality'; Label='自适应图形质量'; Choices=@(, @('系统默认',$null); , @('低',1); , @('中',2); , @('高',3); , @('无损（高带宽）',4)) }
    VisualExperience = @{ Group='Graphics'; Name='VisualExperiencePolicy'; Label='图形体验'; Choices=@(, @('系统默认',$null); , @('丰富多媒体',1); , @('文本',2)) }
    ColorLimit = @{ Group='Graphics'; Name='ColorDepth'; Label='最大色深'; Choices=@(, @('系统默认',$null); , @('客户端兼容',999); , @('8 位',2); , @('16 位',3); , @('24 位',4); , @('32 位',5)) }
    MonitorLimit = @{ Group='Graphics'; Name='MaxMonitors'; Label='最大显示器数量'; Choices=@(, @('系统默认',$null); , @('1',1); , @('2',2); , @('3',3); , @('4',4); , @('6',6); , @('8',8); , @('12',12); , @('16',16)) }
    AutoReconnect = @{ Group='Connection'; Name='fDisableAutoReconnect'; Label='自动重连'; Choices=@(, @('系统默认',$null); , @('允许',0); , @('禁止',1)) }
    IdleLimit = @{ Group='Session'; Name='MaxIdleTime'; Label='空闲会话时限'; Choices=@(, @('系统默认',$null); , @('从不',0); , @('5 分钟',300000); , @('15 分钟',900000); , @('30 分钟',1800000); , @('1 小时',3600000); , @('2 小时',7200000); , @('8 小时',28800000); , @('24 小时',86400000)) }
    ActiveLimit = @{ Group='Session'; Name='MaxConnectionTime'; Label='活动会话时限'; Choices=@(, @('系统默认',$null); , @('从不',0); , @('30 分钟',1800000); , @('1 小时',3600000); , @('2 小时',7200000); , @('8 小时',28800000); , @('24 小时',86400000)) }
    DisconnectedLimit = @{ Group='Session'; Name='MaxDisconnectionTime'; Label='断开会话保留时间'; Choices=@(, @('系统默认',$null); , @('从不',0); , @('5 分钟',300000); , @('30 分钟',1800000); , @('1 小时',3600000); , @('8 小时',28800000); , @('24 小时',86400000)) }
    EndOnLimit = @{ Group='Session'; Name='fResetBroken'; Label='活动或空闲超时处理'; Choices=@(, @('系统默认',$null); , @('断开连接',0); , @('结束会话',1)) }
    Clipboard = @{ Group='Resources'; Name='fDisableClip'; Label='剪贴板'; Choices=@(, @('系统默认',$null); , @('允许',0); , @('禁止',1)) }
    Drive = @{ Group='Resources'; Name='fDisableCdm'; Label='磁盘映射'; Choices=@(, @('系统默认',$null); , @('允许',0); , @('禁止',1)) }
    Printer = @{ Group='Resources'; Name='fDisableCpm'; Label='打印机'; Choices=@(, @('系统默认',$null); , @('允许',0); , @('禁止',1)) }
    Audio = @{ Group='Resources'; Name='fDisableCam'; Label='音频播放'; Choices=@(, @('系统默认',$null); , @('允许',0); , @('禁止',1)) }
    Mic = @{ Group='Resources'; Name='fDisableAudioCapture'; Label='麦克风'; Choices=@(, @('系统默认',$null); , @('允许',0); , @('禁止',1)) }
    Camera = @{ Group='Resources'; Name='fDisableCameraRedir'; Label='摄像头'; Choices=@(, @('系统默认',$null); , @('允许',0); , @('禁止',1)) }
    Com = @{ Group='Resources'; Name='fDisableCcm'; Label='COM 端口'; Choices=@(, @('系统默认',$null); , @('允许',0); , @('禁止',1)) }
    SmartCard = @{ Group='Resources'; Name='fEnableSmartCard'; Label='智能卡'; Choices=@(, @('系统默认',$null); , @('允许',1); , @('禁止',0)) }
    Pnp = @{ Group='Resources'; Name='fDisablePNPRedir'; Label='即插即用设备'; Choices=@(, @('系统默认',$null); , @('允许',0); , @('禁止',1)) }
    Nla = @{ Group='Security'; Name='UserAuthentication'; Label='网络级别身份验证（NLA）'; Choices=@(, @('系统默认',$null); , @('要求 NLA',1); , @('不要求 NLA',0)) }
    SecurityLayer = @{ Group='Security'; Name='SecurityLayer'; Label='安全层'; Choices=@(, @('系统默认',$null); , @('协商',1); , @('TLS',2); , @('RDP 安全层（不推荐）',0)) }
    Encryption = @{ Group='Security'; Name='MinEncryptionLevel'; Label='连接加密级别'; Choices=@(, @('系统默认',$null); , @('客户端兼容',2); , @('高',3)) }
    PromptPassword = @{ Group='Security'; Name='fPromptForPassword'; Label='始终要求密码'; Choices=@(, @('系统默认',$null); , @('要求',1); , @('不强制',0)) }
}
$script:AdmxValues = @{}
$script:HostGroups = @('Graphics','Connection','Session','Resources','Security','Power','Check')
function Initialize-Advanced {
    $script:AdmxValues=@{}
    if (-not $script:SystemCacheBypass -and $null -ne $script:CachedAdmxValues) {
        foreach ($key in $script:CachedAdmxValues.Keys) { $script:AdmxValues[$key]=$true }
    } else {
        try {
            [xml]$admx = Get-Content -LiteralPath (Join-Path $env:windir 'PolicyDefinitions\TerminalServer.admx') -Raw
            foreach ($node in $admx.SelectNodes("//*[local-name()='policy' and (@class='Machine' or @class='Both')]")) {
                if ($node.GetAttribute('key') -ne 'SOFTWARE\Policies\Microsoft\Windows NT\Terminal Services') { continue }
                if ($node.HasAttribute('valueName')) { $script:AdmxValues[$node.GetAttribute('valueName')] = $true }
                foreach ($child in $node.SelectNodes(".//*[@valueName]")) { $script:AdmxValues[$child.GetAttribute('valueName')] = $true }
            }
        } catch { $ui.Status.Text = '无法读取系统 ADMX，新增策略将禁用。' }
        $script:SystemCacheDirty=$true
    }
    foreach ($id in $script:Advanced.Keys) {
        $def = $script:Advanced[$id]; $ui[$id].IsEnabled = $script:AdmxValues.ContainsKey($def.Name)
    }
    $ui.ResolutionLimit.IsEnabled = $script:AdmxValues.ContainsKey('MaxXResolution') -and $script:AdmxValues.ContainsKey('MaxYResolution')
    $ui.KeepAlive.IsEnabled = $script:AdmxValues.ContainsKey('KeepAliveEnable') -and $script:AdmxValues.ContainsKey('KeepAliveInterval')
    foreach ($group in @('Graphics','Connection','Session','Resources','Security')) { Read-Advanced $group }
    Add-Options $ui.RemoteAccess @(, @('开启',0); , @('关闭',1))
    Read-AccessSettings
}
function Read-Advanced($group) {
    foreach ($id in $script:Advanced.Keys) {
        $d = $script:Advanced[$id]; if ($d.Group -ne $group) { continue }
        Add-Options $ui[$id] $d.Choices
        Select-Value $ui[$id] (Get-RegValue $policy $d.Name)
        if (-not $ui[$id].IsEnabled) { $ui[$id].ToolTip = '当前系统策略模板未发现该设置，不写入。' }
    }
    if ($group -eq 'Graphics') {
        Add-Options $ui.ResolutionLimit @(, @('系统默认',$null); , @('1920 × 1080','1920x1080'); , @('2560 × 1440','2560x1440'); , @('3840 × 2160','3840x2160'); , @('7680 × 4320','7680x4320'))
        $w = Get-RegValue $policy 'MaxXResolution'; $h = Get-RegValue $policy 'MaxYResolution'
        $v = if ($null -eq $w -and $null -eq $h) { $null } else { "$($w)x$($h)" }
        Select-Value $ui.ResolutionLimit $v
    }
    if ($group -eq 'Connection') {
        Add-Options $ui.KeepAlive @(, @('系统默认',$null); , @('禁用',0); , @('1 分钟',1); , @('5 分钟',5); , @('10 分钟',10); , @('15 分钟',15); , @('30 分钟',30); , @('60 分钟',60))
        $enabled = Get-RegValue $policy 'KeepAliveEnable'; $interval = Get-RegValue $policy 'KeepAliveInterval'
        $v = if ($null -eq $enabled) { $null } elseif ($enabled -eq 0) { 0 } elseif ($null -ne $interval) { $interval } else { 'enabled-default' }
        Select-Value $ui.KeepAlive $v
    }
    if (Get-Command Capture-PolicyBaseline -ErrorAction SilentlyContinue) {
        $keys=@($script:Advanced.Keys | Where-Object {$script:Advanced[$_].Group -eq $group})
        if($group -eq 'Graphics'){$keys+=@('ResolutionLimit')};if($group -eq 'Connection'){$keys+=@('KeepAlive')}
        Capture-PolicyBaseline $keys
    }
}
function Reset-Advanced($group) {
    foreach ($id in $script:Advanced.Keys) { if ($script:Advanced[$id].Group -eq $group -and $ui[$id].IsEnabled) { Select-Value $ui[$id] $null } }
    if ($group -eq 'Graphics' -and $ui.ResolutionLimit.IsEnabled) { Select-Value $ui.ResolutionLimit $null }
    if ($group -eq 'Connection' -and $ui.KeepAlive.IsEnabled) { Select-Value $ui.KeepAlive $null }
    $ui.Status.Text = '已选择系统默认，尚未写入。'
}
function Apply-Advanced($group) {
    $changes = [ordered]@{}
    foreach ($id in $script:Advanced.Keys) {
        $d=$script:Advanced[$id]; if ($d.Group -ne $group -or -not $ui[$id].IsEnabled) { continue }
        $v=$ui[$id].SelectedItem.Tag
        if ((Get-RegValue $policy $d.Name) -ne $v) { $changes[$d.Name]=$v }
    }
    if ($group -eq 'Graphics' -and $ui.ResolutionLimit.IsEnabled) {
        $v=$ui.ResolutionLimit.SelectedItem.Tag
        if ($null -eq $v) { if ($null -ne (Get-RegValue $policy 'MaxXResolution') -or $null -ne (Get-RegValue $policy 'MaxYResolution')) { $changes.MaxXResolution=$null; $changes.MaxYResolution=$null } }
        elseif ($v -match '^([0-9]+)x([0-9]+)$') { $w=[int]$Matches[1]; $h=[int]$Matches[2]; if ($w -lt 640 -or $w -gt 8192 -or $h -lt 480 -or $h -gt 8192) { throw '分辨率限制超出系统范围。' }; if ((Get-RegValue $policy 'MaxXResolution') -ne $w -or (Get-RegValue $policy 'MaxYResolution') -ne $h) { $changes.MaxXResolution=$w; $changes.MaxYResolution=$h } }
    }
    if ($group -eq 'Connection' -and $ui.KeepAlive.IsEnabled) {
        $v=$ui.KeepAlive.SelectedItem.Tag
        if ($null -eq $v) { if ($null -ne (Get-RegValue $policy 'KeepAliveEnable') -or $null -ne (Get-RegValue $policy 'KeepAliveInterval')) { $changes.KeepAliveEnable=$null; $changes.KeepAliveInterval=$null } }
        elseif ($v -is [int] -or $v -is [long]) { $e=[int]($v -gt 0); if ((Get-RegValue $policy 'KeepAliveEnable') -ne $e) { $changes.KeepAliveEnable=$e }; if ($v -gt 0 -and (Get-RegValue $policy 'KeepAliveInterval') -ne $v) { $changes.KeepAliveInterval=$v }; if ($v -eq 0 -and $null -ne (Get-RegValue $policy 'KeepAliveInterval')) { $changes.KeepAliveInterval=$null } }
    }
    if (-not $changes.Count) { [void][Windows.MessageBox]::Show($window,'没有需要应用的修改。','MyRDP'); return }
    $lines=@($changes.Keys | ForEach-Object { "$_ = $(if ($null -eq $changes[$_]) {'系统默认'} else {$changes[$_]})" })
    $warn = '可能需要重新连接或重启；域策略可能覆盖。'
    if ($group -eq 'Security') { $warn += ' 安全策略修改可能影响登录；请确保有本地控制台访问。'; Assert-Console }
    if ($group -eq 'Session') { $warn += ' 超时可能导致会话注销及未保存工作丢失。' }
    if (-not (Confirm-Action ("应用以下本机策略？"+$nl+($lines -join $nl)+$nl+$warn))) { return }
    foreach ($key in $changes.Keys) { Set-RegValue $policy $key $changes[$key] }
    Read-Advanced $group
}
function Update-FirewallEditor {
    $ui.FirewallWarning.Visibility=if ($ui.FirewallScopeMode.SelectedIndex -eq 1) {'Visible'} else {'Collapsed'}
    $ui.FirewallCustom.Visibility=if ($ui.FirewallScopeMode.SelectedIndex -eq 2) {'Visible'} else {'Collapsed'}
}
$ui.FirewallScopeMode.Add_SelectionChanged({ Update-FirewallEditor })
function Read-AccessSettings {
    Select-Value $ui.RemoteAccess (Get-RegValue $ts 'fDenyTSConnections')
    $port=Get-RdpPort
    $ui.ListenPort.Text=[string]$port
    if (-not $script:SystemCacheBypass -and $script:HasCachedFirewallScope) {
        $scopeText=$script:CachedFirewallScope
    } else {
        try {
            $rule=Get-NetFirewallRule -Name "MyRDP-In-$port-TCP" -ErrorAction SilentlyContinue
            if ($rule) { $filter=Get-NetFirewallAddressFilter -AssociatedNetFirewallRule $rule -ErrorAction Stop; $scopeText=($filter.RemoteAddress -join ",") }
            else { $scopeText="LocalSubnet" }
        } catch { $scopeText="LocalSubnet" }
        $script:CachedFirewallScope=[string]$scopeText
        $script:HasCachedFirewallScope=$true
        $script:SystemCacheDirty=$true
    }
    $scopeText=([string]$scopeText).Trim()
    if (!$scopeText -or $scopeText -eq 'LocalSubnet') { $ui.FirewallScopeMode.SelectedIndex=0 }
    elseif ($scopeText -in @('Any','*')) { $ui.FirewallScopeMode.SelectedIndex=1 }
    else { $ui.FirewallScope.Text=$scopeText; $ui.FirewallScopeMode.SelectedIndex=2 }
    Update-FirewallEditor
}
function Assert-Console {
    if ([Windows.SystemParameters]::IsRemoteSession -or $env:SESSIONNAME -like 'RDP-*') { throw '为防止远程连接中断，请在本地控制台执行此操作。' }
}
function Get-AccessScope {
    switch ($ui.FirewallScopeMode.SelectedIndex) {
        0 { return 'LocalSubnet' }
        1 { return 'Any' }
        2 { break }
        default { throw '请选择防火墙访问范围。' }
    }
    $values=@($ui.FirewallScope.Text -split '[,，]' | ForEach-Object { $_.Trim() })
    foreach ($v in $values) {
        if (!$v) { throw '请输入 IP 或网段，逗号之间不能留空。' }
        if ($v -eq 'LocalSubnet') { continue } # 兼容旧版混合范围
        $parts=$v.Split('/'); $ip=$null
        $address=$parts[0]
        if ($address -notmatch '^(?:(?:0|[1-9][0-9]{0,2})\.){3}(?:0|[1-9][0-9]{0,2})$' -and $address -notmatch '^[a-f0-9.]*:[a-f0-9:.]+$') {
            throw "IP 地址格式无效：$v"
        }
        if (-not [Net.IPAddress]::TryParse($address,[ref]$ip)) { throw "IP 地址无效：$v" }
        $max=if ($ip.AddressFamily -eq [Net.Sockets.AddressFamily]::InterNetworkV6) {128} else {32}
        if ($parts.Count -gt 1 -and ($parts.Count -ne 2 -or $parts[1] -notmatch '^[1-9][0-9]{0,2}$' -or [int]$parts[1] -gt $max)) {
            throw "网段前缀须为 1 到 $max 之间的整数：$v"
        }
    }
    return $values
}
function Format-AccessScope([string[]]$scope) {
    if ($scope -contains 'Any') { return '允许所有 IP（可能开放公网访问）' }
    return (($scope -replace '^LocalSubnet$','本地子网') -join ', ')
}
function Set-ScopedRules([int]$port,[string[]]$scope) {
    foreach ($proto in @('TCP','UDP')) {
        $name="MyRDP-In-$port-$proto"
        $rule=Get-NetFirewallRule -Name $name -ErrorAction SilentlyContinue
        if ($rule) { Set-NetFirewallRule -Name $name -Enabled True -Direction Inbound -Action Allow -Profile Any -Protocol $proto -LocalPort $port -RemoteAddress $scope -ErrorAction Stop }
        else { New-NetFirewallRule -Name $name -DisplayName "MyRDP $proto $port" -Direction Inbound -Action Allow -Enabled True -Profile Any -Protocol $proto -LocalPort $port -RemoteAddress $scope -Service TermService -ErrorAction Stop | Out-Null }
    }
}
function Apply-RemoteAccess {
    Assert-Console
    if ($null -ne (Get-RegValue $policy 'fDenyTSConnections')) { throw '远程桌面开关由策略控制，请通过组策略修改。' }
    $v=$ui.RemoteAccess.SelectedItem.Tag
    if ($null -eq $v -or $v -notin @(0,1)) { throw '请选择开关状态。' }
    if ((Get-RegValue $ts 'fDenyTSConnections') -eq $v) { return }
    if (Confirm-Action "更改远程桌面开关？此操作不自动开放防火墙。关闭后将无法远程登录。") {
        $setting=Get-CimInstance -Namespace root/cimv2/TerminalServices -ClassName Win32_TerminalServiceSetting -ErrorAction Stop
        $result=Invoke-CimMethod -InputObject $setting -MethodName SetAllowTSConnections -Arguments @{AllowTSConnections=[uint32](1-$v);ModifyFirewallException=[uint32]0} -ErrorAction Stop
        if ($result.ReturnValue -ne 0) { throw "系统返回错误 $($result.ReturnValue)" }
        Set-SystemCacheValue $ts 'fDenyTSConnections' $v $true; Save-SystemCache
        Read-AccessSettings; Check-Host; Update-Overview
    }
}
function Apply-ListenPort {
    Assert-Console
    $port=0
    if (-not [int]::TryParse($ui.ListenPort.Text,[ref]$port) -or $port -lt 1 -or $port -gt 65535) { throw '端口须为 1–65535。' }
    if ($port -eq (Get-RdpPort)) { return }
    if (@(Get-NetTCPConnection -LocalPort $port -State Listen -ErrorAction SilentlyContinue).Count -or @(Get-NetUDPEndpoint -LocalPort $port -ErrorAction SilentlyContinue).Count) { throw '新端口已被占用。' }
    $scope=@(Get-AccessScope)
    if (Confirm-Action ("将 RDP 端口改为 $port，并为新端口创建 TCP/UDP 入站规则？"+$nl+"访问范围：$(Format-AccessScope $scope)"+$nl+'旧规则保留，不自动重启。重启后请使用新端口连接。')) {
        Set-ScopedRules $port $scope
        $script:CachedFirewallScope=$scope -join ','; $script:HasCachedFirewallScope=$true; $script:SystemCacheDirty=$true; Save-SystemCache
        Set-RegValue "$stations\RDP-Tcp" 'PortNumber' $port
        Read-AccessSettings; $ui.Status.Text='新端口已配置，需重启后生效。'
    }
}
function Apply-FirewallScope {
    Assert-Console
    $scope=@(Get-AccessScope); $port=Get-RdpPort
    if (Confirm-Action ("为 RDP $port 设置 MyRDP 专用入站规则？范围：$(Format-AccessScope $scope)。其他已有允许规则不会被修改，实际范围可能更宽。")) { Set-ScopedRules $port $scope; $script:CachedFirewallScope=$scope -join ','; $script:HasCachedFirewallScope=$true; $script:SystemCacheDirty=$true; Save-SystemCache; Read-AccessSettings; Check-Host }
}
function Disable-BuiltinRules {
    Assert-Console
    if (Confirm-Action '禁用 Windows 内置 RDP TCP/UDP 入站规则？其他规则仍可能允许访问。') { Disable-NetFirewallRule -Name 'RemoteDesktop-UserMode-In-TCP','RemoteDesktop-UserMode-In-UDP' -ErrorAction Stop; Check-Host }
}
function Get-LocalSessionReport {
    # Preserve quser's idle and logon times when available, including under WOW64.
    try {
        $folder = [Environment]::SystemDirectory
        if ([Environment]::Is64BitOperatingSystem -and -not [Environment]::Is64BitProcess) {
            $folder = Join-Path $env:SystemRoot 'Sysnative'
        }
        $lines = & (Join-Path $folder 'quser.exe') 2>&1
        if ($LASTEXITCODE -eq 0 -and $lines) { return (To-Report $lines) }
        $reason = "quser ($LASTEXITCODE) $(To-Report $lines)"
    } catch { $reason = $_.Exception.Message }
    try {
        if (-not ('MyRDP.LocalSessions' -as [type])) {
            Add-Type -TypeDefinition @'
using System;
using System.ComponentModel;
using System.Runtime.InteropServices;
using System.Text;
namespace MyRDP {
    public static class LocalSessions {
        [StructLayout(LayoutKind.Sequential)]
        struct Session { public int Id; public IntPtr Station; public int State; }
        [DllImport("wtsapi32.dll", ExactSpelling=true, SetLastError=true)]
        static extern bool WTSEnumerateSessionsW(IntPtr server, int reserved, int version, out IntPtr list, out int count);
        [DllImport("wtsapi32.dll", ExactSpelling=true, SetLastError=true)]
        static extern bool WTSQuerySessionInformationW(IntPtr server, int id, int field, out IntPtr data, out int size);
        [DllImport("wtsapi32.dll")]
        static extern void WTSFreeMemory(IntPtr data);

        public static string Read(int current) {
            string[] states = { "活动", "已连接", "连接中", "影子", "已断开", "空闲", "监听", "重置", "关闭", "初始化" };
            IntPtr list;
            int count;
            if (!WTSEnumerateSessionsW(IntPtr.Zero, 0, 1, out list, out count))
                throw new Win32Exception(Marshal.GetLastWin32Error());
            try {
                var report = new StringBuilder();
                int stride = Marshal.SizeOf(typeof(Session));
                for (int i = 0; i < count; i++) {
                    var s = (Session)Marshal.PtrToStructure(IntPtr.Add(list, i * stride), typeof(Session));
                    if (s.Id <= 0 || s.State == 6) continue;
                    IntPtr data;
                    int size;
                    string user = "用户名不可用";
                    if (WTSQuerySessionInformationW(IntPtr.Zero, s.Id, 5, out data, out size)) {
                        try { user = size > 2 ? Marshal.PtrToStringUni(data) : null; }
                        finally { if (data != IntPtr.Zero) WTSFreeMemory(data); }
                        if (String.IsNullOrEmpty(user)) continue;
                    }
                    string state = s.State >= 0 && s.State < states.Length ? states[s.State] : s.State.ToString();
                    report.AppendFormat("{0} ID {1}   {2}   {3}   {4}", s.Id == current ? ">" : " ", s.Id,
                        user, Marshal.PtrToStringUni(s.Station), state).AppendLine();
                }
                return report.Length == 0 ? "未找到已登录的用户会话。" : report.ToString().TrimEnd();
            } finally { if (list != IntPtr.Zero) WTSFreeMemory(list); }
        }
    }
}
'@
        }
        return [MyRDP.LocalSessions]::Read([Diagnostics.Process]::GetCurrentProcess().SessionId)
    } catch { throw "无法读取会话列表。quser：$reason；WTS：$($_.Exception.GetBaseException().Message)" }
}
function Read-HostSessions {
    $ui.HostSessionList.ItemsSource=$null
    $ui.HostSessionRaw.Visibility='Collapsed'
    $ui.HostSessionRaw.Text=''
    try { $report=Get-LocalSessionReport }
    catch { $ui.HostSessionNote.Text=$_.Exception.Message; throw }
    $lines=@($report -split '\r?\n' | Where-Object { $_.Trim() })
    $wts=$lines.Count -gt 0 -and $lines[0] -match '^\s*>?\s*ID\s+\d+\s+'
    $raw=@()
    $rows=@(
        for ($i=0; $i -lt $lines.Count; $i++) {
            $line=$lines[$i]
            if ($wts) {
                if ($line -notmatch '^\s*(>?)\s*ID\s+(\d+) {3}(.+?) {3}(.*?) {3}(\S+)\s*$') { $raw+=$line; continue }
                $marker,$id,$user,$station,$state=$Matches[1],$Matches[2],$Matches[3],$Matches[4],$Matches[5]
                $idle=$logon='—'
            } else {
                if ($i -eq 0) { continue }
                if ($line -notmatch '^\s*(>?)\s*(.+?)\s+(\d+)\s+(\S+)\s+(\S+)\s+(.+)$') { $raw+=$line; continue }
                $marker,$identity,$id,$state,$idle,$logon=$Matches[1],$Matches[2],$Matches[3],$Matches[4],$Matches[5],$Matches[6]
                $user=$identity; $station=''
                if ($identity -match '^(.+?)\s+(console|rdp-\S+|ica-\S+)$' -or $identity -match '^(.+)\s{2,}(\S+)$') {
                    $user=$Matches[1].Trim(); $station=$Matches[2]
                }
            }
            if ($marker) { $user+='（当前）' }
            if (!$station) { $station='—' }
            [pscustomobject]@{UserName=$user;Station=$station;Id=$id;State=$state;Idle=$idle;Logon=$logon}
        }
    )
    $ui.HostSessionList.ItemsSource=$rows
    $ui.HostSessionNote.Text=''
    if (!$rows.Count) { $ui.HostSessionNote.Text=$report }
    elseif ($raw.Count) {
        $ui.HostSessionNote.Text='以下会话无法分列，已保留原文。'
        $ui.HostSessionRaw.Text=$raw -join [Environment]::NewLine
        $ui.HostSessionRaw.Visibility='Visible'
    }
}
function Change-HostSession([bool]$logoff) {
    $id=0
    if (-not [int]::TryParse($ui.HostSessionId.Text,[ref]$id) -or $id -le 0 -or $id -eq [Diagnostics.Process]::GetCurrentProcess().SessionId) { throw '请输入其他有效会话 ID，不能操作当前会话。' }
    $command=if ($logoff) {'logoff.exe'} else {'tsdiscon.exe'}
    $description=if ($logoff) {'注销（可能丢失未保存工作）'} else {'断开（保留会话）'}
    if (Confirm-Action "$description 会话 $id？请确认会话 ID 对应正确用户。") {
        & (Join-Path ([Environment]::SystemDirectory) $command) $id
        if ($LASTEXITCODE -ne 0) { throw "会话操作失败：$LASTEXITCODE" }; Read-HostSessions
    }
}
$script:PowerFields=[ordered]@{
    MonitorTimeout=@{Guid='3c0bc021-c8a8-4e07-a973-6b14cbcb2b7e';Argument='monitor-timeout-ac'}
    SleepTimeout=@{Guid='29f6c1db-86da-48c5-9fdb-f2b67b1f44da';Argument='standby-timeout-ac'}
    HibernateTimeout=@{Guid='9d7815a6-7ee4-497e-8888-515a05f02364';Argument='hibernate-timeout-ac'}
}
$script:PowerReadGuid=$null
function Run-PowerCfg([string[]]$arguments) {
    $output=& (Join-Path ([Environment]::SystemDirectory) 'powercfg.exe') @arguments 2>&1
    if ($LASTEXITCODE -ne 0) { throw ('电源设置失败：'+(To-Report $output)) }
    return $output
}
function Read-PowerSettings {
    $script:PowerReadGuid=$null
    $ui.ApplyPower.IsEnabled=$false
    $active=To-Report (Run-PowerCfg @('/getactivescheme'))
    if ($active -notmatch '([0-9a-fA-F-]{36})') { throw '无法读取当前电源计划。' }
    $guid=$Matches[1]
    $plans=@(, @('当前计划',$guid))
    foreach ($line in (Run-PowerCfg @('/list'))) {
        if ([string]$line -match '([0-9a-fA-F-]{36})\s+\((.*?)\)') { if ($Matches[1] -ne $guid) { $plans+=,@($Matches[2],$Matches[1]) } else { $plans[0][0]=$Matches[2] } }
    }
    Add-Options $ui.PowerPlan $plans; Select-Value $ui.PowerPlan $guid
    $data=@(Get-CimInstance -Namespace root/cimv2/power -ClassName Win32_PowerSettingDataIndex -ErrorAction Stop)
    foreach ($id in $script:PowerFields.Keys) {
        $field=$script:PowerFields[$id]
        $matches=@($data | Where-Object { $_.InstanceID -like "*$guid*AC*$($field.Guid)*" })
        Add-Options $ui[$id] @(, @('从不',0); , @('5 分钟',5); , @('10 分钟',10); , @('15 分钟',15); , @('30 分钟',30); , @('60 分钟',60); , @('120 分钟',120))
        $ui[$id].IsEnabled=($matches.Count -eq 1)
        if ($matches.Count -eq 1) { $minutes=[double]$matches[0].SettingIndex/60; Select-Value $ui[$id] $minutes }
        else { $ui[$id].Items.Clear(); $ui[$id].ToolTip='系统未提供该电源设置。' }
    }
    $script:PowerReadGuid=$guid; $ui.ApplyPower.IsEnabled=$true; $ui.PowerStatus.Text='已读取当前计划的接电设置。切换计划后请重新读取。'
}
function Apply-PowerSettings {
    if (-not $script:PowerReadGuid) { throw '请先读取电源计划。' }
    $active=To-Report (Run-PowerCfg @('/getactivescheme'))
    if ($active -notmatch [regex]::Escape($script:PowerReadGuid)) { throw '活动计划已变化，请重新读取。' }
    $selected=[string]$ui.PowerPlan.SelectedItem.Tag
    if ($selected -ne $script:PowerReadGuid) {
        if (Confirm-Action '切换电源计划？本次只切换计划，切换后重新读取接电参数。') { Run-PowerCfg @('/setactive',$selected) | Out-Null; Read-PowerSettings }; return
    }
    if (-not (Confirm-Action '应用当前电源计划的接电超时参数？不会修改电池设置。')) { return }
    foreach ($id in $script:PowerFields.Keys) {
        if (-not $ui[$id].IsEnabled -or -not $ui[$id].SelectedItem) { continue }
        $value=$ui[$id].SelectedItem.Tag
        if ($value -eq [math]::Floor($value)) { Run-PowerCfg @('/change',$script:PowerFields[$id].Argument,[string][int]$value) | Out-Null }
    }
    Read-PowerSettings
}
function Show-HostSection($section) {
    $script:ActiveHostPage=$section
    foreach ($g in $script:HostGroups) {
        $ui[('HostSection'+$g)].Visibility=if ($g -eq $section) {'Visible'} else {'Collapsed'}
        $button=$ui[('HostNav'+$g)]
        $button.SetResourceReference([Windows.Controls.Control]::BackgroundProperty,'ThemePage')
        $button.Tag=($g -eq $section)
        $button.SetResourceReference([Windows.Controls.Control]::ForegroundProperty,$(if($g -eq $section){'ThemeAccent'}else{'ThemeSecondary'}))
        $button.SetResourceReference([Windows.Controls.Control]::BorderBrushProperty,$(if($g -eq $section){'ThemeAccent'}else{'ThemePage'}))
    }
    if ($section -eq 'Power' -and -not $script:PowerReadGuid) { try { Read-PowerSettings } catch { $ui.PowerStatus.Text='读取失败：'+$_.Exception.Message } }
}

$ui.HostNavGraphics.Add_Click({ Show-HostSection 'Graphics' })
$ui.HostNavConnection.Add_Click({ Show-HostSection 'Connection' })
$ui.HostNavSession.Add_Click({ Show-HostSection 'Session' })
$ui.HostNavResources.Add_Click({ Show-HostSection 'Resources' })
$ui.HostNavSecurity.Add_Click({ Show-HostSection 'Security' })
$ui.HostNavPower.Add_Click({ Show-HostSection 'Power' })
$ui.HostNavCheck.Add_Click({ Show-HostSection 'Check' })
$ui.DefaultGraphics.Add_Click({ Reset-Advanced 'Graphics' })
$ui.ReadGraphics.Add_Click({ Invoke-Ui '读取设置' { Read-Advanced 'Graphics' } })
$ui.ApplyGraphics.Add_Click({ Invoke-Ui '应用设置' { Apply-Advanced 'Graphics' } })
$ui.DefaultConnection.Add_Click({ Reset-Advanced 'Connection' })
$ui.ReadConnection.Add_Click({ Invoke-Ui '读取设置' { Read-Advanced 'Connection' } })
$ui.ApplyConnection.Add_Click({ Invoke-Ui '应用设置' { Apply-Advanced 'Connection' } })
$ui.DefaultSession.Add_Click({ Reset-Advanced 'Session' })
$ui.ReadSession.Add_Click({ Invoke-Ui '读取设置' { Read-Advanced 'Session' } })
$ui.ApplySession.Add_Click({ Invoke-Ui '应用设置' { Apply-Advanced 'Session' } })
$ui.DefaultResources.Add_Click({ Reset-Advanced 'Resources' })
$ui.ReadResources.Add_Click({ Invoke-Ui '读取设置' { Read-Advanced 'Resources' } })
$ui.ApplyResources.Add_Click({ Invoke-Ui '应用设置' { Apply-Advanced 'Resources' } })
$ui.DefaultSecurity.Add_Click({ Reset-Advanced 'Security' })
$ui.ReadSecurity.Add_Click({ Invoke-Ui '读取设置' { Read-Advanced 'Security' } })
$ui.ApplySecurity.Add_Click({ Invoke-Ui '应用设置' { Apply-Advanced 'Security' } })
$ui.ReadTransport.Add_Click({ Invoke-Ui '读取传输协议' { Select-Value $ui.Transport (Get-RegValue $policy 'SelectTransport') } })
$ui.ApplyTransport.Add_Click({ Invoke-Ui '应用传输协议' {
    $v=$ui.Transport.SelectedItem.Tag
    if ((Get-RegValue $policy 'SelectTransport') -ne $v -and (Confirm-Action '应用传输协议？重新连接或重启后生效。')) {
        Set-RegValue $policy 'SelectTransport' $v
        Select-Value $ui.Transport (Get-RegValue $policy 'SelectTransport')
        Update-Overview
    }
} })
$ui.ApplyRemoteAccess.Add_Click({ Invoke-Ui '远程桌面开关' { Apply-RemoteAccess } })
$ui.ApplyListenPort.Add_Click({ Invoke-Ui '修改端口' { Apply-ListenPort } })
$ui.ApplyFirewallScope.Add_Click({ Invoke-Ui '防火墙范围' { Apply-FirewallScope } })
$ui.DisableFirewall.Add_Click({ Invoke-Ui '禁用规则' { Disable-BuiltinRules } })
$ui.OpenServices.Add_Click({ Start-Process services.msc })
$ui.OpenRemoteUsers.Add_Click({ Start-Process 'ms-settings:remotedesktop' })
$ui.OpenDeviceManager.Add_Click({ Start-Process devmgmt.msc })
$ui.RefreshSessions.Add_Click({ Invoke-Ui '读取会话' { Read-HostSessions } })
$ui.DisconnectSession.Add_Click({ Invoke-Ui '断开会话' { Change-HostSession $false } })
$ui.LogoffSession.Add_Click({ Invoke-Ui '注销会话' { Change-HostSession $true } })
$ui.ReadPower.Add_Click({ Invoke-Ui '读取电源设置' { Read-PowerSettings } })
$ui.ApplyPower.Add_Click({ Invoke-Ui '应用电源设置' { Apply-PowerSettings } })

$ui.OverviewToggle.Add_Click({ Switch-Report $ui.OverviewDetails $ui.OverviewSummary $ui.OverviewToggle })
$ui.HostToggle.Add_Click({ Switch-Report $ui.HostDetails $ui.HostReport $ui.HostToggle })
$ui.OverviewExport.Add_Click({ Invoke-Ui '导出配置报告' { Export-TextReport $ui.OverviewSummary 'RDP-Configuration' } })
$ui.HostExport.Add_Click({ Invoke-Ui '导出本机报告' { Export-TextReport $ui.HostReport 'RDP-Host' } })
$window.Add_SizeChanged({
    $height = $window.ActualHeight
    $ui.SessionReport.Height = [Math]::Max(300,[Math]::Min(800,$height - 270))
    $ui.UpdateReport.Height = 82
})
function Get-LocalDisplays {
    Add-Type -AssemblyName System.Windows.Forms
    $screens=[System.Windows.Forms.Screen]::AllScreens
    if (!$screens.Count) { throw '未检测到显示器，请刷新。' }
    for ($i=0; $i -lt $screens.Count; $i++) {
        $b=$screens[$i].Bounds
        [pscustomobject]@{Id=$i; Primary=$screens[$i].Primary; X=$b.Left; Y=$b.Top; Right=$b.Right; Bottom=$b.Bottom; W=$b.Width; H=$b.Height}
    }
}
function Assert-DisplayGroup($screens,[string]$value) {
    if (!$value) { return }
    if ($value -notmatch '^[0-9]{1,3}(,[0-9]{1,3})*$') { throw '请重新选择显示器。' }
    $pending=@{}
    foreach ($key in $value.Split(',')) {
        $index=[int]$key
        if ($index -ge $screens.Count) { throw "未找到显示器 ID $index，请刷新后重新选择。" }
        if ($pending.ContainsKey($index)) { throw '显示器编号重复，请重新选择。' }
        $pending[$index]=$screens[$index]
    }
    $queue=New-Object System.Collections.Queue
    $first=[int]($value.Split(',')[0])
    $queue.Enqueue($pending[$first])
    while ($queue.Count) {
        $a=$queue.Dequeue()
        if (!$pending.ContainsKey($a.Id)) { continue }
        $pending.Remove($a.Id)
        foreach ($b in $pending.Values) {
            $side=($a.Right -eq $b.X -or $b.Right -eq $a.X) -and $a.Y -lt $b.Bottom -and $b.Y -lt $a.Bottom
            $vertical=($a.Bottom -eq $b.Y -or $b.Bottom -eq $a.Y) -and $a.X -lt $b.Right -and $b.X -lt $a.Right
            if ($side -or $vertical) { $queue.Enqueue($b) }
        }
    }
    if ($pending.Count) { throw '所选屏幕不相邻，请勾选中间的屏幕或调整选择。' }
}
function Sync-DisplayChecks {
    $value=$ui.SelectedMonitors.Text.Trim()
    $ids=@($value.Split(','))
    $ui.AllDisplays.IsChecked=(!$value)
    foreach ($box in $ui.DisplayChoices.Children) {
        $box.IsChecked=(!$value -or $ids -contains [string]$box.Tag)
    }
    foreach ($tile in $ui.DisplayMap.Children) {
        $tile.Opacity=if (!$value -or $ids -contains [string]$tile.Tag) {1.0} else {0.38}
    }
    try {
        Assert-DisplayGroup $script:LocalDisplays $value
        $ui.DisplayNotice.Text=if ($value) { "已选 ID $value，首个为远程主屏。" } else { '使用全部显示器。点击布局图或下方选项可排除单个屏幕。' }
        $ui.DisplayNotice.SetResourceReference([Windows.Controls.TextBlock]::ForegroundProperty,'ThemeSecondary')
    } catch {
        $ui.DisplayNotice.Text=$_.Exception.Message
        $ui.DisplayNotice.Foreground=[Windows.Media.Brushes]::DarkOrange
    }
}
function Switch-DisplayChoice([string]$key) {
    $value=$ui.SelectedMonitors.Text.Trim()
    $ids=@(foreach ($d in $script:LocalDisplays) { [string]$d.Id })
    if ($value) { $ids=@($value.Split(',') | Where-Object { $_ -in $ids } | Select-Object -Unique) }
    if ($key -in $ids) { $ids=@($ids | Where-Object { $_ -ne $key }) }
    else { $ids+=$key }
    if (!$ids.Count) {
        Sync-DisplayChecks
        $ui.DisplayNotice.Text='请至少保留一台显示器。'
        return
    }
    $ui.SelectedMonitors.Text=$ids -join ','
    Sync-DisplayChecks
}
function Update-DisplayPicker {
    $ui.DisplayPicker.Visibility=if ($ui.MultiMonitor.IsChecked) {'Visible'} else {'Collapsed'}
    if (!$ui.MultiMonitor.IsChecked) { return }
    $ui.DisplayChoices.Children.Clear()
    $ui.DisplayMap.Children.Clear()
    try {
        $script:LocalDisplays=@(Get-LocalDisplays)
        $left=($script:LocalDisplays | Measure-Object X -Minimum).Minimum
        $top=($script:LocalDisplays | Measure-Object Y -Minimum).Minimum
        $ui.DisplayMap.Width=($script:LocalDisplays | Measure-Object Right -Maximum).Maximum - $left
        $ui.DisplayMap.Height=($script:LocalDisplays | Measure-Object Bottom -Maximum).Maximum - $top
        foreach ($d in $script:LocalDisplays) {
            $box=[Windows.Controls.CheckBox]::new()
            $box.Tag=[string]$d.Id
            $box.Content="ID $($d.Id)   $($d.W) × $($d.H)"
            if ($d.Primary) { $box.Content+='（本地主屏）' }
            $box.Margin=[Windows.Thickness]::new(0,5,18,5)
            $box.Add_Click({ Switch-DisplayChoice $this.Tag })
            [void]$ui.DisplayChoices.Children.Add($box)
            $tile=[Windows.Controls.Border]::new()
            $tile.Tag=$box.Tag
            $tile.ToolTip=$box.Content
            $tile.Width=$d.W; $tile.Height=$d.H
            $tile.SetResourceReference([Windows.Controls.Border]::BackgroundProperty,'ThemeSelection')
            $tile.SetResourceReference([Windows.Controls.Border]::BorderBrushProperty,'ThemeAccent')
            $unit=[math]::Min($d.W,$d.H)
            $tile.BorderThickness=[Windows.Thickness]::new($unit*0.016)
            $tile.CornerRadius=[Windows.CornerRadius]::new($unit*0.06)
            $label=[Windows.Controls.TextBlock]::new()
            $label.Text=$box.Tag; $label.FontSize=$unit*0.36
            $label.VerticalAlignment='Center'; $label.HorizontalAlignment='Center'
            $label.SetResourceReference([Windows.Controls.TextBlock]::ForegroundProperty,'ThemeText')
            $tile.Child=$label; $tile.Cursor='Hand'
            $tile.Add_MouseLeftButtonUp({ Switch-DisplayChoice $this.Tag })
            [Windows.Controls.Canvas]::SetLeft($tile,($d.X-$left))
            [Windows.Controls.Canvas]::SetTop($tile,($d.Y-$top))
            [void]$ui.DisplayMap.Children.Add($tile)
        }
        Sync-DisplayChecks
    } catch { $ui.DisplayNotice.Text="显示器识别失败：$($_.Exception.Message)" }
}
function Initialize-Profile {
    $ui.MultiMonitor.Add_Checked({ Update-DisplayPicker })
    $ui.MultiMonitor.Add_Unchecked({ Update-DisplayPicker })
    $ui.RefreshDisplays.Add_Click({ Update-DisplayPicker })
    $ui.CheckDisplayIds.Add_Click({ Invoke-Ui '核对显示器' { Start-Process "$env:SystemRoot\System32\mstsc.exe" -ArgumentList '/l' } })
    $ui.AllDisplays.Add_Click({
        if ($this.IsChecked) { $ui.SelectedMonitors.Text='' }
        else { $ui.SelectedMonitors.Text=[string](($script:LocalDisplays | Where-Object Primary | Select-Object -First 1).Id) }
        Sync-DisplayChecks
    })
    Add-Options $ui.NetworkType @(, @('自动检测',7); , @('局域网 LAN（10 Mbps+）',6); , @('广域网 WAN（10 Mbps+，高延迟）',5); , @('高速宽带（2–10 Mbps）',4); , @('移动 / 卫星（2–16 Mbps，高延迟）',3); , @('低速宽带（256 Kbps–2 Mbps）',2); , @('拨号（56 Kbps）',1))
    Add-Options $ui.BandwidthMode @(, @('自动检测',1); , @('关闭自动检测',0))
    Add-Options $ui.DisplayMode @(, @('全屏',2); , @('窗口',1))
    Add-Options $ui.Resolution @(, @('客户端默认',$null); , @('1920 × 1080','1920x1080'); , @('2560 × 1440','2560x1440'); , @('3840 × 2160','3840x2160'); , @('3440 × 1440','3440x1440'); , @('自定义','custom'))
    Add-Options $ui.ColorDepth @(, @('32 位',32); , @('24 位',24); , @('16 位',16))
    Add-Options $ui.ScaleMode @(, @('固定分辨率','fixed'); , @('智能缩放','smart'); , @('动态分辨率（客户端支持时）','dynamic'))
    $ui.Resolution.Add_SelectionChanged({ $custom = $ui.Resolution.SelectedItem.Tag -eq 'custom'; $ui.CustomWidth.IsEnabled = $custom; $ui.CustomHeight.IsEnabled = $custom })
    $ui.CustomWidth.IsEnabled = $false; $ui.CustomHeight.IsEnabled = $false
    $ui.MultiMonitor.Add_Checked({ $ui.DisplayMode.SelectedIndex = 0; $ui.DisplayMode.IsEnabled = $false; $ui.Resolution.SelectedIndex = 0; $ui.Resolution.IsEnabled = $false })
    $ui.MultiMonitor.Add_Unchecked({ $ui.DisplayMode.IsEnabled = $true; $ui.Resolution.IsEnabled = $true })
}
function Get-ConnectionProfileLines {
    $address = $ui.ProfileAddress.Text.Trim()
    if (-not (Test-RdpAddress $address)) { throw '请输入有效主机名、IP 或地址:端口。' }
    $ip=$null
    if ([Net.IPAddress]::TryParse($address,[ref]$ip) -and $ip.AddressFamily -eq [Net.Sockets.AddressFamily]::InterNetworkV6) { $address='['+$address+']' }
    $multi = [int][bool]$ui.MultiMonitor.IsChecked
    $mode = [int]$ui.DisplayMode.SelectedItem.Tag
    $res = $ui.Resolution.SelectedItem.Tag
    $scale = $ui.ScaleMode.SelectedItem.Tag
    $connectionType = [int]$ui.NetworkType.SelectedItem.Tag
    $networkAuto = [int]($connectionType -eq 7)
    $bandwidthAuto = [int]$ui.BandwidthMode.SelectedItem.Tag
    $lines = @("full address:s:$address")
    if (-not [string]::IsNullOrWhiteSpace($ui.ProfileUserName.Text)) { $user=$ui.ProfileUserName.Text.Trim(); if($user.Length -gt 256 -or $user -match "[\r\n]"){throw '登录账号提示无效。' }; $lines += "username:s:$user" }
    $lines += @("screen mode id:i:$mode","use multimon:i:$multi","session bpp:i:$($ui.ColorDepth.SelectedItem.Tag)","smart sizing:i:$([int]($scale -eq 'smart'))","dynamic resolution:i:$([int]($scale -eq 'dynamic'))","connection type:i:$connectionType","networkautodetect:i:$networkAuto","bandwidthautodetect:i:$bandwidthAuto","bitmapcachepersistenable:i:$([int][bool]$ui.BitmapCache.IsChecked)","disable wallpaper:i:$([int](-not $ui.Wallpaper.IsChecked))","allow font smoothing:i:$([int][bool]$ui.FontSmooth.IsChecked)","disable menu anims:i:$([int](-not $ui.MenuAnim.IsChecked))")
    if ($multi -eq 0 -and $res) {
        $w = 0; $h = 0
        if ($res -eq 'custom') {
            if (-not [int]::TryParse($ui.CustomWidth.Text,[ref]$w) -or -not [int]::TryParse($ui.CustomHeight.Text,[ref]$h)) { throw '分辨率必须为整数。' }
        } else { $parts = $res.Split('x'); $w = [int]$parts[0]; $h = [int]$parts[1] }
        if ($w -lt 200 -or $w -gt 8192 -or $h -lt 200 -or $h -gt 8192) { throw '宽高须在 200–8192 像素之间。' }
        $lines += "desktopwidth:i:$w","desktopheight:i:$h"
    }
    if ($multi -and $ui.SelectedMonitors.Text.Trim()) {
        $ids=$ui.SelectedMonitors.Text.Trim()
        Assert-DisplayGroup @(Get-LocalDisplays) $ids
        $lines += "selectedmonitors:s:$ids"
    }
    if ($ui.DpiScale.SelectedItem.Tag) { $lines += "desktopscalefactor:i:$($ui.DpiScale.SelectedItem.Tag)" }
    $showBar=[int]($ui.ConnectionBar.IsChecked -and !$ui.ImmersiveMode.IsChecked)
    $lines += "displayconnectionbar:i:$showBar","autoreconnection enabled:i:$([int][bool]$ui.ProfileReconnect.IsChecked)","allow desktop composition:i:$([int][bool]$ui.DesktopComposition.IsChecked)","disable themes:i:$([int](-not $ui.VisualThemes.IsChecked))","disable full window drag:i:$([int](-not $ui.FullWindowDrag.IsChecked))","keyboardhook:i:$($ui.KeyboardMode.SelectedItem.Tag)","authentication level:i:$($ui.ServerAuth.SelectedItem.Tag)","prompt for credentials:i:$([int][bool]$ui.PromptCredentials.IsChecked)","enablecredsspsupport:i:1","audiomode:i:$($ui.AudioMode.SelectedItem.Tag)"
    $lines += "redirectclipboard:i:$([int][bool]$ui.RedirectClipboard.IsChecked)"
    $lines += "redirectprinters:i:$([int][bool]$ui.RedirectPrinter.IsChecked)"
    $lines += "audiocapturemode:i:$([int][bool]$ui.RedirectMic.IsChecked)"
    $lines += "redirectsmartcards:i:$([int][bool]$ui.RedirectSmart.IsChecked)"
    $lines += "redirectcomports:i:$([int][bool]$ui.RedirectCom.IsChecked)"
    $lines += "drivestoredirect:s:$(if ($ui.RedirectDrive.IsChecked) {'*'} else {''})","camerastoredirect:s:$(if ($ui.RedirectCamera.IsChecked) {'*'} else {''})","devicestoredirect:s:$(if ($ui.RedirectDevices.IsChecked) {'*'} else {''})"
    return $lines
}
function Export-ConnectionProfile {
    Assert-RdpUserContext
    $lines=@(Get-ConnectionProfileLines)
    $dialog = New-Object Microsoft.Win32.SaveFileDialog
    $dialog.Filter = '远程桌面配置 (*.rdp)|*.rdp'; $dialog.DefaultExt = '.rdp'; $dialog.FileName = 'MyRDP.rdp'; $dialog.OverwritePrompt = $true
    if ($dialog.ShowDialog($window)) { [IO.File]::WriteAllText($dialog.FileName,($lines -join $nl)+$nl,[Text.Encoding]::Unicode) }
}

# Per-target local profiles contain preferences only. Credentials remain in Windows.
$script:ProfileStore = Join-Path $env:LOCALAPPDATA 'MyRDP\Connections.json'
$script:Profiles=@()
$script:ProfileEditing=$null
$script:ClientSections=@('Records','Display','Performance','Resources','Security')
$script:ProfileCombos=@('DisplayMode','Resolution','ColorDepth','ScaleMode','NetworkType','BandwidthMode','DpiScale','AudioMode','KeyboardMode','ServerAuth')
$script:ProfileTexts=@('ProfileAddress','ProfileAlias','ProfileUserName','CustomWidth','CustomHeight','SelectedMonitors')
$script:ProfileChecks=@('MultiMonitor','BitmapCache','Wallpaper','FontSmooth','MenuAnim','ConnectionBar','ProfileReconnect','DesktopComposition','VisualThemes','FullWindowDrag','PromptCredentials','ProfileFavorite','RedirectClipboard','RedirectDrive','RedirectPrinter','RedirectMic','RedirectCamera','RedirectSmart','RedirectCom','RedirectDevices')
function Initialize-ProfileExtras {
    Add-Options $ui.DpiScale @(, @('跟随客户端',$null); , @('100%',100); , @('125%',125); , @('150%',150); , @('175%',175); , @('200%',200); , @('250%',250); , @('300%',300); , @('400%',400); , @('500%',500))
    Add-Options $ui.AudioMode @(, @('在控制端播放',0); , @('在被控端播放',1); , @('不播放',2))
    Add-Options $ui.KeyboardMode @(, @('仅全屏远程',2); , @('在远程电脑',1); , @('在本机',0))
    Add-Options $ui.ServerAuth @(, @('警告并确认',2); , @('验证失败时拒绝',1))
    Add-Options $ui.SaveCredentialPolicy @(, @('系统默认',$null); , @('允许保存',0); , @('禁止保存',1))
    Select-Value $ui.SaveCredentialPolicy (Get-RegValue $policy 'DisablePasswordSaving')
    Add-Options $ui.LiveInterval @(, @('2 秒',2); , @('3 秒',3); , @('5 秒',5))
    $ui.LiveInterval.SelectedIndex=1
}
function Get-ProfileDefaults {
    $data=[ordered]@{}
    foreach ($n in $script:ProfileCombos) { $data[$n]=$ui[$n].SelectedItem.Tag }
    foreach ($n in $script:ProfileTexts) { $data[$n]=[string]$ui[$n].Text }
    foreach ($n in $script:ProfileChecks) { $data[$n]=[bool]$ui[$n].IsChecked }
    [pscustomobject]$data
}
function Set-ProfileEditor($data) {
    if (-not $data) { $data=$script:ProfileDefaults }
    # Reset first; only restore known option values. Do not restore arbitrary .rdp keys.
    $ui.MultiMonitor.IsChecked=$false
    foreach ($n in $script:ProfileCombos) {
        $value=$script:ProfileDefaults.$n
        if ($data.PSObject.Properties[$n]) { $value=$data.$n }
        $match=@($ui[$n].Items | Where-Object { if ($null -eq $value) { $null -eq $_.Tag } else { $null -ne $_.Tag -and [string]$_.Tag -eq [string]$value } })
        if ($match.Count) { $ui[$n].SelectedItem=$match[0] } else { Select-Value $ui[$n] $script:ProfileDefaults.$n }
    }
    foreach ($n in $script:ProfileTexts) { $value=$script:ProfileDefaults.$n; if ($data.PSObject.Properties[$n] -and $data.$n -is [string]) { $value=$data.$n }; $ui[$n].Text=$value }
    foreach ($n in $script:ProfileChecks) { $value=$script:ProfileDefaults.$n; if ($data.PSObject.Properties[$n] -and $data.$n -is [bool]) { $value=$data.$n }; $ui[$n].IsChecked=$value }
}
function Read-Profiles {
    Assert-RdpUserContext
    if (-not (Test-Path -LiteralPath $script:ProfileStore -PathType Leaf)) { $script:Profiles=@(); return }
    $item=Get-Item -LiteralPath $script:ProfileStore
    if ($item.Length -gt 2000000 -or ($item.Attributes -band [IO.FileAttributes]::ReparsePoint)) { throw '配置文件异常。' }
    $json=Get-Content -LiteralPath $script:ProfileStore -Raw -Encoding UTF8 | ConvertFrom-Json
    $script:Profiles=@($json | Where-Object { $_ -and $_.ProfileAddress -is [string] -and (Test-RdpAddress $_.ProfileAddress) } | Select-Object -First 500)
}
function Write-Profiles {
    Assert-RdpUserContext
    $dir=Split-Path -Parent $script:ProfileStore
    if (-not (Test-Path -LiteralPath $dir)) { New-Item -ItemType Directory -Path $dir -Force | Out-Null }
    $temp=Join-Path $dir ('Connections-'+[guid]::NewGuid().ToString('N')+'.tmp')
    try {
        $json=ConvertTo-Json -InputObject @($script:Profiles) -Depth 4
        [IO.File]::WriteAllText($temp,$json,(New-Object Text.UTF8Encoding($true)))
        Replace-LocalFile $temp $script:ProfileStore $null
    } finally { if (Test-Path -LiteralPath $temp) { Remove-Item -LiteralPath $temp -Force } }
}
function Get-SavedProfile([string]$address) { $script:Profiles | Where-Object ProfileAddress -eq $address | Select-Object -First 1 }
function Show-ClientSection($section) {
    $script:ActiveClientPage=$section
    foreach ($n in $script:ClientSections) {
        $ui[('ClientSection'+$n)].Visibility=if ($section -eq $n) {'Visible'} else {'Collapsed'}
        $button=$ui[('ClientNav'+$n)]
        $button.SetResourceReference([Windows.Controls.Control]::BackgroundProperty,'ThemePage')
        $button.Tag=($section -eq $n)
        $button.SetResourceReference([Windows.Controls.Control]::ForegroundProperty,$(if($section -eq $n){'ThemeAccent'}else{'ThemeSecondary'}))
        $button.SetResourceReference([Windows.Controls.Control]::BorderBrushProperty,$(if($section -eq $n){'ThemeAccent'}else{'ThemePage'}))
    }
    $ui.ClientProfileFooter.Visibility=if ($section -eq 'Records') {'Collapsed'} else {'Visible'}
    $ui.ClientScroll.ScrollToTop()
}
function Open-ProfileEditor([string]$address) {
    if($script:ProfileEditBaseline -and (ConvertTo-Json -InputObject (Get-ProfileDefaults) -Compress) -cne $script:ProfileEditBaseline -and -not (Confirm-Action '当前连接配置未保存，放弃修改？')){return}
    $p=Get-SavedProfile $address
    Set-ProfileEditor $p
    $script:ProfileEditing=if ($p) {$p.ProfileAddress} else {$null}
    $ui.ProfileAddress.Text=$address
    $ui.ProfileState.Text=if ($p) {'正在编辑已保存配置'} else {'新建独立配置'}
    $script:ProfileEditBaseline=ConvertTo-Json -InputObject (Get-ProfileDefaults) -Compress
    Show-ClientSection 'Display'
}
function Save-ProfileEditor {
    Assert-RdpUserContext
    $null=Get-ConnectionProfileLines
    $p=Get-ProfileDefaults; $p.ProfileAddress=$p.ProfileAddress.Trim()
    if ($p.ProfileAlias.Length -gt 120) { throw '备注不能超过 120 个字符。' }
    if ($p.ProfileUserName.Length -gt 256 -or $p.ProfileUserName -match "[\r\n]") { throw '登录账号提示不能超过 256 个字符或包含换行。' }
    Read-Profiles
    $existing=Get-SavedProfile $p.ProfileAddress
    if ($existing -and $script:ProfileEditing -ne $p.ProfileAddress -and -not (Confirm-Action '该目标已有独立配置，覆盖？')) { return }
    $script:Profiles=@($script:Profiles | Where-Object { $_.ProfileAddress -ne $p.ProfileAddress -and $_.ProfileAddress -ne $script:ProfileEditing })+@($p)
    Write-Profiles
    $script:ProfileEditing=$p.ProfileAddress; $ui.ProfileState.Text='已保存'
    $script:ProfileEditBaseline=ConvertTo-Json -InputObject (Get-ProfileDefaults) -Compress
    Refresh-RdpRecords
}
function Remove-ProfileEditor {
    Assert-RdpUserContext
    if (-not $script:ProfileEditing) { throw '当前没有已保存的独立配置。' }
    if (-not (Confirm-Action ('删除独立配置 '+$script:ProfileEditing+'？保留 Windows 凭据和历史。'))) { return }
    Read-Profiles
    $script:Profiles=@($script:Profiles | Where-Object ProfileAddress -ne $script:ProfileEditing)
    Write-Profiles; Refresh-RdpRecords; $script:ProfileEditBaseline=$null; Open-ProfileEditor ''
}
function Filter-RdpRecords {
    $query=$ui.ProfileSearch.Text.Trim()
    $rows=@($script:RdpRecords | Where-Object { -not $query -or ($_.Address+' '+$_.UserName+' '+$_.Alias).IndexOf($query,[StringComparison]::OrdinalIgnoreCase) -ge 0 } | Sort-Object @{Expression={if ($_.Favorite) {0} else {1}}},@{Expression={if ($_.Credentials.Count) {0} else {1}}},Address)
    $ui.RdpGrid.ItemsSource=$rows
    Update-RdpRecordButtons
}
function Start-ConfiguredRdp([string[]]$lines) {
    Assert-RdpUserContext
    # Keep the native bar available for runtime controls. Exported files remain independent.
    if ($script:BarControl -and $ui.ImmersiveMode.IsChecked) {
        $lines=$lines -replace '^displayconnectionbar:i:0$','displayconnectionbar:i:1'
    }
    # File contains only validated preferences; Windows decides authentication.
    $dir=Join-Path $env:LOCALAPPDATA 'MyRDP\Launch'
    if (-not (Test-Path -LiteralPath $dir)) { New-Item -ItemType Directory -Path $dir -Force | Out-Null }
    foreach ($file in @(Get-ChildItem -LiteralPath $dir -Filter 'MyRDP-*.rdp' -File -ErrorAction SilentlyContinue | Where-Object { $_.LastWriteTime -lt (Get-Date).AddDays(-1) -and -not ($_.Attributes -band [IO.FileAttributes]::ReparsePoint) })) { Remove-Item -LiteralPath $file.FullName -Force -ErrorAction SilentlyContinue }
    $path=Join-Path $dir ('MyRDP-'+[guid]::NewGuid().ToString('N')+'.rdp')
    [IO.File]::WriteAllText($path,($lines -join $nl)+$nl,[Text.Encoding]::Unicode)
    Start-Process -FilePath (Join-Path ([Environment]::SystemDirectory) 'mstsc.exe') -ArgumentList ('"'+$path+'"')
}
function Connect-SavedProfile([string]$address) {
    Assert-RdpUserContext
    Read-Profiles
    $p=Get-SavedProfile $address
    if (-not $p) { Connect-RdpAddress $address; return }
    $before=Get-ProfileDefaults
    try { Set-ProfileEditor $p; $lines=@(Get-ConnectionProfileLines) }
    finally { Set-ProfileEditor $before }
    Start-ConfiguredRdp $lines
}
function Clear-ClientBitmapCache {
    Assert-RdpUserContext
    if (Get-Process mstsc -ErrorAction SilentlyContinue) { throw '请先关闭远程桌面客户端。' }
    if (-not (Confirm-Action '清理当前 Windows 用户的 RDP 位图缓存？保留凭据、历史和连接配置。')) { return }
    $dir=Join-Path $env:LOCALAPPDATA 'Microsoft\Terminal Server Client\Cache'
    if (Test-Path -LiteralPath $dir -PathType Container) {
        $item=Get-Item -LiteralPath $dir -Force
        if ($item.Attributes -band [IO.FileAttributes]::ReparsePoint) { throw '缓存目录为重解析点，未清理。' }
        Get-ChildItem -LiteralPath $dir -File -Force | Where-Object { $_.Name -match '^(Cache.*\.bin|bcache.*\.bmc)$' -and -not ($_.Attributes -band [IO.FileAttributes]::ReparsePoint) } | Remove-Item -Force -ErrorAction Stop
    }
}

$ui.ClientNavRecords.Add_Click({ Show-ClientSection 'Records' })
$ui.ClientNavDisplay.Add_Click({ Show-ClientSection 'Display' })
$ui.ClientNavPerformance.Add_Click({ Show-ClientSection 'Performance' })
$ui.ClientNavResources.Add_Click({ Show-ClientSection 'Resources' })
$ui.ClientNavSecurity.Add_Click({ Show-ClientSection 'Security' })
$ui.ProfileNew.Add_Click({ Open-ProfileEditor '' })
$ui.ProfileSearch.Add_TextChanged({ Filter-RdpRecords })
$ui.ProfileSave.Add_Click({ Invoke-Ui '保存连接配置' { Save-ProfileEditor } })
$ui.ProfileRemove.Add_Click({ Invoke-Ui '删除独立配置' { Remove-ProfileEditor } })
$ui.ListMonitors.Add_Click({ Start-Process -FilePath (Join-Path ([Environment]::SystemDirectory) 'mstsc.exe') -ArgumentList '/l' })
$ui.ClearBitmapCache.Add_Click({ Invoke-Ui '清理位图缓存' { Clear-ClientBitmapCache } })
$ui.ApplyCredentialPolicy.Add_Click({ Invoke-Ui '保存凭据策略' {
    if (Confirm-Action '修改本机 RDP 客户端保存密码策略？不会删除已有凭据。') { Set-RegValue $policy 'DisablePasswordSaving' $ui.SaveCredentialPolicy.SelectedItem.Tag; Select-Value $ui.SaveCredentialPolicy (Get-RegValue $policy 'DisablePasswordSaving') }
} })

# Short-lived asynchronous samplers: no background service, no overlapping samples.
$script:Workers=@{}
$script:NetRunning=$false; $script:LiveRunning=$false
$script:NetSamples=@(); $script:LiveSamples=@()
$script:Overlay=$null
function Start-SamplerJob($key,[scriptblock]$code,[object[]]$arguments) {
    if ($script:Workers.ContainsKey($key)) { return }
    $worker=[PowerShell]::Create()
    try {
        [void]$worker.AddScript($code.ToString())
        foreach ($arg in $arguments) { [void]$worker.AddArgument($arg) }
        $handle=$worker.BeginInvoke()
        $script:Workers[$key]=@{PS=$worker; Handle=$handle; Started=(Get-Date)}
    } catch { $worker.Dispose(); throw }
}
function Read-SamplerJob($key) {
    if (-not $script:Workers.ContainsKey($key)) { return $null }
    $job=$script:Workers[$key]
    if (-not $job.Handle.IsCompleted) {
        if ((Get-Date)-$job.Started -gt [timespan]::FromSeconds(35) -and -not $job.CancelRequested) { $job.CancelRequested=$true;try{$job.PS.BeginStop($null,$null)|Out-Null}catch{} }
        return $null
    }
    try {
        $out=@($job.PS.EndInvoke($job.Handle))
        if ($job.PS.HadErrors -and -not $out.Count) { throw ($job.PS.Streams.Error | Out-String) }
        return [pscustomobject]@{Ready=$true;Data=$out;Error=''}
    } catch { return [pscustomobject]@{Ready=$true;Data=@();Error=$_.Exception.Message} }
    finally { $job.PS.Dispose(); $script:Workers.Remove($key) }
}
function Draw-Trend($canvas,$samples,[string]$field,[double]$floorMax) {
    $canvas.Children.Clear()
    $width=$canvas.ActualWidth; if ($width -lt 30) { $width=600 }; $height=[double]$canvas.Height
    $valid=@($samples | ForEach-Object { if ($null -ne $_.$field) { [double]$_.$field } })
    $maximum=$floorMax
    if ($valid.Count) { $maximum=[Math]::Max($floorMax,($valid | Measure-Object -Maximum).Maximum*1.1) }
    for ($i=0;$i -le 4;$i++) {
        $y=8+($height-16)*$i/4
        $line=New-Object Windows.Shapes.Line; $line.X1=0; $line.X2=$width; $line.Y1=$y; $line.Y2=$y; $line.Stroke='#E3E7ED'; [void]$canvas.Children.Add($line)
    }
    $last=$null
    for ($i=0;$i -lt $samples.Count;$i++) {
        $v=$samples[$i].$field
        if ($null -eq $v) { $last=$null; continue }
        $point=[Windows.Point]::new((($width-8)*$i/59+4),(($height-8)-([double]$v/$maximum)*($height-16)))
        if ($null -ne $last) { $line=New-Object Windows.Shapes.Line; $line.X1=$last.X; $line.Y1=$last.Y; $line.X2=$point.X; $line.Y2=$point.Y; $line.Stroke='#1766D8'; $line.StrokeThickness=2; [void]$canvas.Children.Add($line) }
        $dot=New-Object Windows.Shapes.Ellipse; $dot.Width=4; $dot.Height=4; $dot.Fill='#1766D8'; [Windows.Controls.Canvas]::SetLeft($dot,$point.X-2); [Windows.Controls.Canvas]::SetTop($dot,$point.Y-2); [void]$canvas.Children.Add($dot)
        $last=$point
    }
}
$script:PingWorker={
    param($address)
    $ErrorActionPreference='Stop'; $p=New-Object Net.NetworkInformation.Ping
    try { $r=$p.Send($address,1200); [pscustomobject]@{Time=(Get-Date);Ms=$(if ($r.Status -eq 'Success') {[double]$r.RoundtripTime} else {$null});Status=[string]$r.Status} }
    catch { [pscustomobject]@{Time=(Get-Date);Ms=$null;Status=$_.Exception.Message} }
    finally { $p.Dispose() }
}
function Update-NetSample($sample) {
    $script:NetSamples=@($script:NetSamples+@($sample) | Select-Object -Last 60)
    $ok=@($script:NetSamples | Where-Object { $null -ne $_.Ms })
    $stats=$ok | Measure-Object Ms -Average -Minimum -Maximum
    $diff=@(); for ($i=1;$i -lt $script:NetSamples.Count;$i++) {
        $a=$script:NetSamples[$i-1].Ms; $b=$script:NetSamples[$i].Ms
        if ($null -ne $a -and $null -ne $b) { $diff += [Math]::Abs($b-$a) }
    }
    $ui.NetAvg.Text=if ($ok.Count) {'{0:F1} ms' -f $stats.Average} else {'不可用'}
    $ui.NetMin.Text=if ($ok.Count) {"$($stats.Minimum) ms"} else {'不可用'}
    $ui.NetMax.Text=if ($ok.Count) {"$($stats.Maximum) ms"} else {'不可用'}
    $ui.NetJitter.Text=if ($diff.Count) {'{0:F1} ms' -f (($diff | Measure-Object -Average).Average)} else {'不可用'}
    $loss=100*($script:NetSamples.Count-$ok.Count)/$script:NetSamples.Count
    $ui.NetLoss.Text='{0:F1}%' -f $loss
    $ui.NetCount.Text=[string]$script:NetSamples.Count
    $ui.NetSummary.Text="目标：$script:NetTarget | 最近结果：$(if ($null -ne $sample.Ms) {"$($sample.Ms) ms"} else {'未响应'})"
    $ui.NetAdvice.Text=if (-not $ok.Count) {'ICMP 可能被屏蔽。请同时检查 TCP 端口。'} elseif ($loss -gt 0) {'存在 ICMP 未响应；不等同于 RDP UDP 丢包。检查路径及防火墙。'} elseif ($stats.Average -gt 100) {'延迟较高，可检查中继或网络路径。'} elseif ($diff.Count -and ($diff | Measure-Object -Average).Average -gt 15) {'延迟波动较大，建议排查网络拥塞。'} else {'当前 Ping 样本未发现明显异常；不能据此判断 RDP UDP。'}
    Draw-Trend $ui.NetPlot $script:NetSamples 'Ms' 20
}
$script:TcpTestWorker={
    param($address,$port)
    $sw=[Diagnostics.Stopwatch]::StartNew();$client=New-Object Net.Sockets.TcpClient
    try{$pending=$client.BeginConnect($address,$port,$null,$null);if(-not $pending.AsyncWaitHandle.WaitOne(4000)){throw '连接超时（4 秒）'};$client.EndConnect($pending);$sw.Stop();[pscustomobject]@{Success=$true;Elapsed=$sw.ElapsedMilliseconds;Address=$address;Port=$port;Error=''}}
    catch{$sw.Stop();[pscustomobject]@{Success=$false;Elapsed=$sw.ElapsedMilliseconds;Address=$address;Port=$port;Error=$_.Exception.Message}}
    finally{$client.Close()}
}
$script:PathWorker={
    param($address,$kind,$port)
    $ErrorActionPreference='Stop'
    switch ($kind) {
        'DNS' { $r=[Net.Dns]::GetHostAddresses($address); "解析目标：$address"; $r | ForEach-Object {$_.IPAddressToString} }
        'TCP' { $c=New-Object Net.Sockets.TcpClient; try{$a=$c.BeginConnect($address,$port,$null,$null);if(-not $a.AsyncWaitHandle.WaitOne(4000)){throw '连接超时'};$c.EndConnect($a);'TCP 握手成功；这不代表 RDP 身份验证成功。'}finally{$c.Close()} }
        'Trace' { & (Join-Path ([Environment]::SystemDirectory) 'tracert.exe') -d -h 15 -w 500 $address | Out-String -Width 150 }
        'Adapters' { Get-NetAdapter | Select-Object Name,Status,LinkSpeed,InterfaceDescription | Format-Table -AutoSize | Out-String -Width 150 }
        'MTU' {
            $ip=[Net.Dns]::GetHostAddresses($address) | Where-Object AddressFamily -eq 'InterNetwork' | Select-Object -First 1
            if (-not $ip) { throw '此探测仅支持 IPv4。' }
            $p=New-Object Net.NetworkInformation.Ping; $opts=New-Object Net.NetworkInformation.PingOptions(64,$true)
            try {
                foreach ($size in @(1472,1432,1372,1272,1172)) {
                    $r=$p.Send($ip,1000,(New-Object byte[] $size),$opts)
                    "IPv4 总长度 $($size+28) 字节：$($r.Status)"
                }
                'DF 探测仅提供成功样本下限；超时可能是 ICMP 被屏蔽，并非 MTU 不足。'
            } finally { $p.Dispose() }
        }
    }
}
function Start-PathCheck($kind) {
    if ($script:Workers.ContainsKey('path')) { throw '路径检测正在进行，请完成后再操作。' }
    $target=if ($kind -eq 'Adapters') {$null} else {(Get-Target)}
    $address=if($target){$target.Address}else{''};$port=if($target){$target.Port}else{3389}
    $ui.ClientReport.Text='正在检测：'+$kind
    Start-SamplerJob 'path' $script:PathWorker @($address,$kind,$port)
}
$script:PerformanceWorker={
    param($sessionName,$sessionId)
    $ErrorActionPreference='SilentlyContinue'
    function Prop($obj,[string[]]$names) {
        if (-not $obj) {return $null}
        foreach ($n in $names) { if ($obj.PSObject.Properties[$n] -and $null -ne $obj.$n) {return [double]$obj.$n} }
        return $null
    }
    function Match-Session($instances) {
        if (!$sessionName -or $sessionName -eq 'Console') {return $null}
        $normalized=$sessionName -replace '[#\s-]+',' '
        $found=@($instances | Where-Object { ($_.Name -replace '[#\s-]+',' ') -eq $normalized })
        if ($found.Count -eq 1) {return $found[0]}
        return $null
    }
    $graphics=$null; $network=$null; $delay=$null
    $classes=@()
    if ($sessionName -and $sessionName -ne 'Console') { $classes=@(Get-CimClass -ClassName 'Win32_PerfFormattedData_*RemoteFX*') }
    foreach ($c in $classes) {
        if ($c.CimClassName -match 'Graphics') { $g=Match-Session @(Get-CimInstance -ClassName $c.CimClassName); if ($g) {$graphics=$g} }
        if ($c.CimClassName -match 'Network') { $n=Match-Session @(Get-CimInstance -ClassName $c.CimClassName); if ($n) {$network=$n} }
    }
    foreach ($c in @(Get-CimClass -ClassName 'Win32_PerfFormattedData_*UserInputDelay*Session*')) {
        $found=@(Get-CimInstance -ClassName $c.CimClassName | Where-Object { $_.Name -eq [string]$sessionId -or $_.Name -eq $sessionName -or $_.Name -eq ('Session '+$sessionId) })
        if ($found.Count -eq 1) { $delay=Prop $found[0] @('MaxInputDelay','AverageInputDelay','InputDelay') }
    }
    $cpu=Get-CimInstance Win32_PerfFormattedData_PerfOS_Processor -Filter "Name='_Total'" | Select-Object -First 1
    $os=Get-CimInstance Win32_OperatingSystem | Select-Object -First 1
    $memory=if ($os.TotalVisibleMemorySize -gt 0) {100*(1-$os.FreePhysicalMemory/$os.TotalVisibleMemorySize)} else {$null}
    $gpu=$null; $enc=$null; $dec=$null; $gpuEngine=$null; $gpuDetails=@()
    $engineRows=@(Get-CimInstance Win32_PerfFormattedData_GPUPerformanceCounters_GPUEngine -OperationTimeoutSec 4 | Where-Object {$_.Name -match 'pid_[0-9]+_(luid_.+_phys_[0-9]+_eng_[0-9]+_engtype_.+)'})
    $peaks=@()
    foreach($group in @($engineRows | Group-Object { $_.Name -replace '^pid_[0-9]+_','' })) {
        if($group.Group.Count){$value=[math]::Min(100,[double](($group.Group|Measure-Object UtilizationPercentage -Sum).Sum));$gpuDetails+=@("$($group.Name) = $value%");$peaks+=@($value)}
    }
    if($peaks.Count){$gpuEngine=($peaks|Measure-Object -Maximum).Maximum}
    $cmd=Get-Command nvidia-smi.exe
    if ($cmd) {
        $row=@(& $cmd.Source '--query-gpu=utilization.gpu,utilization.encoder,utilization.decoder' '--format=csv,noheader,nounits' 2>$null | Select-Object -First 1)
        if ($row.Count -and $row[0] -match '^\s*(\d+)\s*,\s*(\d+)\s*,\s*(\d+)\s*$') { $gpu=[double]$Matches[1]; $enc=[double]$Matches[2]; $dec=[double]$Matches[3] }
    }
    $tcpRtt=Prop $network @('CurrentTCPRTT','TCPRTT')
    $udpRtt=Prop $network @('CurrentUDPRTT','UDPRTT')
    $tcpBw=Prop $network @('CurrentTCPBandwidth','TCPBandwidth')
    $udpBw=Prop $network @('CurrentUDPBandwidth','UDPBandwidth')
    [pscustomobject]@{Time=(Get-Date);Instance=$(if ($graphics) {$graphics.Name} else {''});NetworkInstance=$(if ($network) {$network.Name} else {''});Fps=(Prop $graphics @('OutputFramesPerSecond'));Input=(Prop $graphics @('InputFramesPerSecond'));ServerDrops=(Prop $graphics @('FramesSkippedPerSecondInsufficientServerResources'));NetworkDrops=(Prop $graphics @('FramesSkippedPerSecondInsufficientNetworkResources'));ClientDrops=(Prop $graphics @('FramesSkippedPerSecondInsufficientClientResources'));EncodeTime=(Prop $graphics @('AverageEncodingTime'));TcpRtt=$tcpRtt;UdpRtt=$udpRtt;TcpBw=$tcpBw;UdpBw=$udpBw;InputDelay=$delay;Cpu=(Prop $cpu @('PercentProcessorTime'));Memory=$memory;Gpu=$gpu;GpuEngine=$gpuEngine;GpuEngines=($gpuDetails -join '; ');Encoder=$enc;Decoder=$dec}
}
function Show-Metric($value,[string]$unit,[int]$decimals=1) {
    if ($null -eq $value) { return '不可用' }
    return ([string]([math]::Round([double]$value,$decimals)))+$unit
}
function Update-LiveSample($x) {
    $script:LiveSamples=@($script:LiveSamples+@($x) | Select-Object -Last 60)
    $ui.LiveFps.Text=Show-Metric $x.Fps ''; $ui.LiveInput.Text=Show-Metric $x.Input ''
    $ui.LiveRtt.Text=if ($null -ne $x.UdpRtt -or $null -ne $x.TcpRtt) { "T $(Show-Metric $x.TcpRtt 'ms' 0) / U $(Show-Metric $x.UdpRtt 'ms' 0)" } else {'不可用'}
    $ui.LiveBandwidth.Text=if ($null -ne $x.TcpBw -or $null -ne $x.UdpBw) { "T $(Show-Metric $x.TcpBw '' 0) / U $(Show-Metric $x.UdpBw '' 0)" } else {'不可用'}
    $ui.LiveGpu.Text=if($null -ne $x.GpuEngine){Show-Metric $x.GpuEngine '%' 0}elseif($null -ne $x.Gpu){(Show-Metric $x.Gpu '%' 0)+' NVIDIA'}else{'不可用'}; $ui.LiveEncode.Text=Show-Metric $x.Encoder '%' 0
    $ui.LiveCpu.Text=Show-Metric $x.Cpu '%' 0; $ui.LiveMemory.Text=Show-Metric $x.Memory '%' 0; $ui.LiveDelay.Text=Show-Metric $x.InputDelay ' ms'
    $good=@($script:LiveSamples | Where-Object { $null -ne $_.Fps })
    $stats=$good | Measure-Object Fps -Average -Minimum
    $ui.LiveAverage.Text=if ($good.Count) {"最近样本平均 $(Show-Metric $stats.Average ' FPS') · 最低 $(Show-Metric $stats.Minimum ' FPS')"} else {'平均 / 最低：不可用'}
    $ui.LiveDrops.Text="每秒跳过帧：服务端 $(Show-Metric $x.ServerDrops '') | 网络 $(Show-Metric $x.NetworkDrops '') | 客户端 $(Show-Metric $x.ClientDrops '')"
    $messages=@()
    if ($x.ServerDrops -gt 0) {$messages+='服务端跳帧：检查 CPU、GPU 和编码负载。'}
    if ($x.NetworkDrops -gt 0) {$messages+='网络跳帧：检查带宽、延迟及分辨率。'}
    if ($x.ClientDrops -gt 0) {$messages+='客户端跳帧：检查客户端解码及渲染。'}
    if ($null -eq $x.Fps) {$messages+='未匹配当前会话图形计数器；无法判断实际 FPS。'}
    if ($null -eq $x.ServerDrops -or $null -eq $x.NetworkDrops -or $null -eq $x.ClientDrops) { $messages+='部分跳帧计数器不可用，不能排除瓶颈。' }
    if (-not $messages.Count) {$messages+='当前样本未发现上述跳帧；静止画面 FPS 低不一定异常。'}
    $ui.LiveAdvice.Text=$messages -join ' '
    $ui.LiveRaw.Text=($x | Format-List | Out-String -Width 150)
    if ($script:Overlay) { $ui.LiveRaw.Text += [Environment]::NewLine+'OSD 采集记录'+[Environment]::NewLine+$script:Overlay.Diagnostics }
    $ui.LiveDrops.Text += " | 编码耗时 $(Show-Metric $x.EncodeTime ' ms') | NVIDIA 解码 $(Show-Metric $x.Decoder '%' 0)"
    Draw-Trend $ui.LivePlot $script:LiveSamples 'Fps' 60

}
function Read-CurrentSessionDisplay {
    if(-not ('MyRdpSessionDisplay' -as [type])){
        Add-Type -TypeDefinition @'
using System;
using System.Runtime.InteropServices;
public static class MyRdpSessionDisplay {
    [DllImport("wtsapi32.dll", CharSet=CharSet.Unicode, SetLastError=true)]
    private static extern bool WTSQuerySessionInformationW(IntPtr server, int session, int info, out IntPtr buffer, out int bytes);
    [DllImport("wtsapi32.dll")] private static extern void WTSFreeMemory(IntPtr buffer);
    public static string Read(int id) {
        IntPtr p=IntPtr.Zero; int n=0; string proto="unknown";
        if (WTSQuerySessionInformationW(IntPtr.Zero,id,16,out p,out n)) {
            try { if(n>=2) { short v=Marshal.ReadInt16(p); proto=v==2?"RDP":v==0?"Console":"Other"; } } finally { WTSFreeMemory(p); }
        }
        p=IntPtr.Zero; n=0;
        if (proto=="RDP" && WTSQuerySessionInformationW(IntPtr.Zero,id,15,out p,out n)) {
            try { if(n>=12) { int w=Marshal.ReadInt32(p,0),h=Marshal.ReadInt32(p,4),b=Marshal.ReadInt32(p,8); int depth=b==1?4:b==2?8:b==4?16:b==8?24:b==16?15:b==24?24:b==32?32:0; if(w>0&&h>0)return proto+" "+w+" x "+h+" px"+(depth>0?" / "+depth+" bpp":" / depth code "+b); } } finally { WTSFreeMemory(p); }
        }
        return proto;
    }
}
'@ -Language CSharp
    }
    [MyRdpSessionDisplay]::Read([Diagnostics.Process]::GetCurrentProcess().SessionId)
}
function Start-LiveMonitor {
    $sessionId=[Diagnostics.Process]::GetCurrentProcess().SessionId
    $script:DiscardOldLive=$false
    try { Initialize-SessionOsd; $script:LiveSessionName=[MyRDP.Overlay]::CurrentName() }
    catch { $script:LiveSessionName=''; $ui.Status.Text='无法识别 RDP 会话，仅采集系统指标。' }
    $script:LiveSessionId=$sessionId
    $script:OsdStartedMonitor=$false
    $script:LiveSamples=@(); $script:LiveRunning=$true
    foreach ($n in @('LiveFps','LiveInput','LiveRtt','LiveGpu','LiveEncode','LiveCpu','LiveMemory','LiveDelay','LiveBandwidth')) { $ui[$n].Text='—' }
    $ui.LiveRaw.Text=''; $ui.LiveDrops.Text='丢帧：等待采样'; $ui.LiveAverage.Text='等待采样'; Draw-Trend $ui.LivePlot $script:LiveSamples 'Fps' 60
    $ui.LiveIdentity.Text="本机 $env:COMPUTERNAME · 会话 $sessionId ($script:LiveSessionName) · 桌面逻辑尺寸 $([Windows.SystemParameters]::PrimaryScreenWidth) × $([Windows.SystemParameters]::PrimaryScreenHeight) DIP"
    try { $ui.LiveIdentity.Text += ' | WTS 客户端显示：'+(Read-CurrentSessionDisplay) } catch { $ui.LiveIdentity.Text += ' | WTS 显示不可用' }
    $dpi=[Windows.Media.VisualTreeHelper]::GetDpi($window)
    $ui.LiveIdentity.Text += " | DPI $([math]::Round($dpi.PixelsPerInchX))"
    $ui.LiveAdvice.Text='正在读取计数器；GPU 引擎峰值及 CPU/内存为系统级数据，NVIDIA 编解码为首块 NVIDIA 显卡；均不是当前 RDP 独占。'
    $script:LiveNext=Get-Date
}
# Inspect startup configuration on load. Change it only in response to user actions.
$script:OsdMenuPath=Join-Path ([Environment]::GetFolderPath('Programs')) 'MyRDP OSD.lnk'
$script:OsdLoginPath=Join-Path ([Environment]::GetFolderPath('Startup')) 'MyRDP OSD.lnk'
$script:OsdDescription='MyRDP OSD - RDP session monitor'
$script:OsdArgs='"'+$script:AppPath+'" -OsdOnly'
$script:OsdExe=Join-Path $env:LOCALAPPDATA 'MyRDP\MyRDP.OSD.v1.exe'
function Install-OsdHost {
    if ([IO.File]::Exists($script:OsdExe)) { return }
    $dir=Split-Path -Parent $script:OsdExe
    [void][IO.Directory]::CreateDirectory($dir)
    $temp=Join-Path $dir ([guid]::NewGuid().ToString('N')+'.exe')
    try {
        Add-Type -OutputType WindowsApplication -OutputAssembly $temp -ReferencedAssemblies 'System.dll','System.Windows.Forms.dll' -TypeDefinition @'
using System;
using System.Diagnostics;
using System.IO;
using System.Windows.Forms;
[assembly:System.Reflection.AssemblyTitle("MyRDP OSD")]
internal static class OsdHost {
 [STAThread] static int Main(string[] args){
  try{
   if(args.Length!=2 || args[1]!="-OsdOnly" || !Path.IsPathRooted(args[0]) ||
      !String.Equals(Path.GetFileName(args[0]),"RDP-Panel.ps1",StringComparison.OrdinalIgnoreCase) ||
      !File.Exists(args[0]))throw new FileNotFoundException("请在 MyRDP 设置中修复 OSD 启动路径。");
   var psi=new ProcessStartInfo();
   psi.FileName=Path.Combine(Environment.SystemDirectory,@"WindowsPowerShell\v1.0\powershell.exe");
   psi.Arguments="-NoProfile -NonInteractive -STA -ExecutionPolicy Bypass -File \""+args[0]+"\" -OsdOnly";
   psi.UseShellExecute=false;
   psi.CreateNoWindow=true;
   psi.WorkingDirectory=Path.GetDirectoryName(args[0]);
   using(var child=Process.Start(psi)){child.WaitForExit();return child.ExitCode;}
  }catch(Exception ex){MessageBox.Show(ex.Message,"MyRDP OSD");return 1;}
 }
}
'@
        [IO.File]::Move($temp,$script:OsdExe)
    } finally { if ([IO.File]::Exists($temp)) { [IO.File]::Delete($temp) } }
}
$script:OsdStartingUntil=[datetime]::MinValue
$script:OsdCancelUntil=[datetime]::MinValue
function Test-OsdWatcher([switch]$Stop) {
    [Threading.EventWaitHandle]$signal=$null
    if (![Threading.EventWaitHandle]::TryOpenExisting($script:OsdSignalName,[ref]$signal)) { return $false }
    try {
        if ($Stop) { [void]$signal.Set() }
        return $true
    } finally { $signal.Dispose() }
}
function Start-OsdWatcher {
    $script:OsdCancelUntil=[datetime]::MinValue
    if ((Test-OsdWatcher) -or [datetime]::UtcNow -lt $script:OsdStartingUntil) { return }
    if ($script:Overlay) { $script:Overlay.Close() }
    $shell=New-Object -ComObject Shell.Application
    Install-OsdHost
    $shell.ShellExecute($script:OsdExe,$script:OsdArgs,(Split-Path -Parent $script:AppPath),'open',0)
    $script:OsdStartingUntil=[datetime]::UtcNow.AddSeconds(12)
}
function Stop-OsdWatcher {
    $script:OsdCancelUntil=$script:OsdStartingUntil
    $script:OsdStartingUntil=[datetime]::MinValue
    [void](Test-OsdWatcher -Stop)
}
function Get-OsdLink([string]$file) {
    if (![IO.File]::Exists($file)) { return $false }
    if (([IO.File]::GetAttributes($file) -band [IO.FileAttributes]::ReparsePoint)) { throw 'OSD 快捷方式路径异常。' }
    $shell=New-Object -ComObject WScript.Shell
    $link=$shell.CreateShortcut($file)
    $description=[string]$link.Description
    $legacy=($description -eq 'MyRDP OSD · RDP 会话悬浮监控' -or
        ($description -like 'MyRDP OSD *' -and $link.TargetPath -eq $script:OsdExe -and $link.Arguments -ceq $script:OsdArgs))
    if ((!$legacy -and $description -ne $script:OsdDescription) -or $link.Arguments -notlike '* -OsdOnly') {
        Write-AppLog 'OSD 快捷方式' ("说明匹配={0}，参数长度={1}" -f ($description -eq $script:OsdDescription),([string]$link.Arguments).Length)
        throw "已存在同名快捷方式，未覆盖：$file"
    }
    return $true
}
function Test-OsdLinkTarget([string]$file) {
    if (!(Get-OsdLink $file)) { return $false }
    $shell=New-Object -ComObject WScript.Shell
    $link=$shell.CreateShortcut($file)
    return ($link.TargetPath -eq $script:OsdExe -and $link.Arguments -ceq $script:OsdArgs -and [IO.File]::Exists($script:AppPath) -and [IO.File]::Exists($script:OsdExe))
}
function Set-OsdLink([string]$file,[bool]$enabled) {
    $exists=Get-OsdLink $file
    if (!$enabled) {
        if ($exists) { [IO.File]::Delete($file) }
        return
    }
    Install-OsdHost
    if ($exists -and (Test-OsdLinkTarget $file)) { return }
    $dir=Split-Path -Parent $file
    if (![IO.Directory]::Exists($dir)) { [void][IO.Directory]::CreateDirectory($dir) }
    $shell=New-Object -ComObject WScript.Shell
    $link=$shell.CreateShortcut($file)
    $link.TargetPath=$script:OsdExe
    $link.Arguments=$script:OsdArgs
    $link.WorkingDirectory=(Split-Path -Parent $script:AppPath)
    $link.Description=$script:OsdDescription
    $link.Save()
    if (!(Test-OsdLinkTarget $file)) { throw 'OSD 快捷方式校验失败，请检查程序路径和写入权限。' }
}
$script:OsdSid=[Security.Principal.WindowsIdentity]::GetCurrent().User.Value
$script:OsdTaskName='MyRDP OSD - '+$script:OsdSid
$script:OsdTaskTag='MyRDP OSD interactive logon v1'
function Get-OsdTaskFolder {
    $scheduler=New-Object -ComObject Schedule.Service
    $scheduler.Connect()
    return $scheduler.GetFolder('\')
}
function Get-OsdTask {
    $folder=Get-OsdTaskFolder
    try { $task=$folder.GetTask($script:OsdTaskName) }
    catch {
        if ($_.Exception.GetBaseException().HResult -eq -2147024894) { return $null }
        throw
    }
    if (!$task) { return $null }
    if ($task.Definition.RegistrationInfo.Description -ne $script:OsdTaskTag) { throw '存在同名计划任务，未修改。' }
    return $task
}
function New-OsdDefinition {
    $scheduler=New-Object -ComObject Schedule.Service
    $scheduler.Connect()
    $def=$scheduler.NewTask(0)
    $def.RegistrationInfo.Description=$script:OsdTaskTag
    $def.Principal.UserId=$script:OsdSid
    $def.Principal.LogonType=3
    $def.Principal.RunLevel=0
    $def.Settings.DisallowStartIfOnBatteries=$false
    $def.Settings.StopIfGoingOnBatteries=$false
    $def.Settings.ExecutionTimeLimit='PT0S'
    $def.Settings.MultipleInstances=2
    $trigger=$def.Triggers.Create(9)
    $trigger.UserId=$script:OsdSid
    $trigger.Delay='PT10S'
    $action=$def.Actions.Create(0)
    $action.Path=$script:OsdExe
    $action.Arguments=$script:OsdArgs
    $action.WorkingDirectory=Split-Path -Parent $script:AppPath
    return $def
}
function Repair-OsdLogin {
    if (!(Confirm-Action '使用无控制台启动器创建或更新 OSD 登录任务，并替换旧启动快捷方式？登录 10 秒后以普通权限启动，不保存密码。关闭开机自启会移除此任务。')) { return }
    Assert-RdpUserContext
    $old=Get-OsdTask
    $hadLink=Get-OsdLink $script:OsdLoginPath
    $null=Get-OsdLink $script:OsdMenuPath
    $folder=Get-OsdTaskFolder
    Install-OsdHost
    $def=New-OsdDefinition
    $mode=if ($old) {4} else {2}
    $null=$folder.RegisterTaskDefinition($script:OsdTaskName,$def,$mode,$script:OsdSid,$null,3)
    $task=Get-OsdTask
    if (!$task -or !$task.Enabled -or $task.Definition.Actions.Item(1).Path -ne $script:OsdExe -or $task.Definition.Actions.Item(1).Arguments -cne $script:OsdArgs) { throw '计划任务验证失败，保留原启动快捷方式。' }
    Set-OsdLink $script:OsdMenuPath $true
    if (!(Test-OsdWatcher)) { $null=$task.Run($null); $script:OsdStartingUntil=[datetime]::UtcNow.AddSeconds(15) }
    if ($hadLink) { Set-OsdLink $script:OsdLoginPath $false }
    Init-OsdOptions
    Write-AppLog 'OSD 自启' '已启用当前用户登录计划任务'
}
function Init-OsdOptions {
    $hasLink=Get-OsdLink $script:OsdLoginPath
    $task=$null
    $taskError=$false
    try { $task=Get-OsdTask } catch { $taskError=$true; Write-AppLog 'OSD 计划任务' $_.Exception.Message }
    $script:OsdLogin=$hasLink -or ($null -ne $task -and $task.Enabled)
    $script:OsdSeparate=(Get-OsdLink $script:OsdMenuPath) -or $script:OsdLogin
    $ui.OsdSeparate.IsChecked=$script:OsdSeparate
    $ui.OsdLogin.IsChecked=$script:OsdLogin
    $ui.OsdLoginState.Text=if ($task) {
        $action=$task.Definition.Actions.Item(1)
        if (!$task.Enabled) { '登录计划任务已禁用，可点击「修复登录自启」。' }
        elseif ($action.Path -ne $script:OsdExe -or $action.Arguments -cne $script:OsdArgs -or ![IO.File]::Exists($script:OsdExe)) { '请点击「修复登录自启」，切换到无控制台启动器。' }
        else {
            $last=if ($task.LastRunTime.Year -gt 2000) { $task.LastRunTime.ToString('MM-dd HH:mm:ss') } else { '尚未触发' }
            $result=if ($task.State -eq 4) { '运行中' } elseif ($task.LastTaskResult -eq 0) { '已正常结束' } else { '结果码 '+$task.LastTaskResult }
            "登录任务 · 延迟 10 秒 · 上次运行 $last · $result"
        }
    } elseif ($taskError -and !$hasLink) { '未发现启动快捷方式，无法读取任务计划程序。' }
        elseif (!$script:OsdLogin) { '登录自启未设置' }
        elseif (!(Test-OsdLinkTarget $script:OsdLoginPath)) { '启动项路径已失效，请点击「检查并保存」修复。' }
        else { '已设置启动快捷方式。若登录后托盘没有图标，请点击「修复登录自启」。' }
    Sync-OsdSwitch
}
function Save-OsdOptions {
    $separate=[bool]$ui.OsdSeparate.IsChecked
    $login=$separate -and $ui.OsdLogin.IsChecked
    $beforeMenu=Get-OsdLink $script:OsdMenuPath
    $beforeLogin=Get-OsdLink $script:OsdLoginPath
    $task=$null
    try { $task=Get-OsdTask } catch { if ($script:OsdLogin -and !$beforeLogin) { throw } }
    if ($task) {
        if ($login -and !$task.Enabled) { throw '登录任务已禁用，请点击「修复登录自启」。' }
        if (!$login -or $beforeMenu -ne $separate -or ($separate -and !(Test-OsdLinkTarget $script:OsdMenuPath))) {
            Assert-RdpUserContext
            Set-OsdLink $script:OsdMenuPath $separate
            if (!$login) {
                if ($beforeLogin) { Set-OsdLink $script:OsdLoginPath $false }
                (Get-OsdTaskFolder).DeleteTask($script:OsdTaskName,0)
            }
            if (!$separate) { Stop-OsdWatcher }
        }
        Init-OsdOptions
        return
    }
    if ($beforeMenu -eq $separate -and $beforeLogin -eq $login -and
        (!$separate -or (Test-OsdLinkTarget $script:OsdMenuPath)) -and
        (!$login -or (Test-OsdLinkTarget $script:OsdLoginPath))) {
        Init-OsdOptions
        return
    }
    Assert-RdpUserContext
    try {
        Set-OsdLink $script:OsdMenuPath $separate
        Set-OsdLink $script:OsdLoginPath $login
    } catch {
        if ($beforeMenu -ne $separate) { Set-OsdLink $script:OsdMenuPath $beforeMenu }
        throw
    }
    Init-OsdOptions
    if ($separate) { Start-OsdWatcher } else { Stop-OsdWatcher }
    Sync-OsdSwitch
}
$ui.OsdSeparate.Add_Unchecked({ $ui.OsdLogin.IsChecked=$false })
$ui.OsdLogin.Add_Checked({ $ui.OsdSeparate.IsChecked=$true })
$saveOsdClick={
    Invoke-Ui '保存 OSD 设置' {
        try { Save-OsdOptions } catch {
            $reason=$_.Exception.Message
            try { Init-OsdOptions } catch {}
            $ui.OsdLoginState.Text="OSD 设置未完成：$reason"
            throw
        }
    }
}
$ui.RepairOsdLogin.Add_Click({ Invoke-Ui '修复登录自启' { Repair-OsdLogin } })
$ui.OsdLogin.Add_Click($saveOsdClick)
$ui.OsdSeparate.Add_Click($saveOsdClick)
$script:OsdStartedMonitor=$false
function Sync-OsdSwitch {
    $running=Test-OsdWatcher
    if ($running -and [datetime]::UtcNow -lt $script:OsdCancelUntil) { [void](Test-OsdWatcher -Stop); return }
    $starting=!$running -and [datetime]::UtcNow -lt $script:OsdStartingUntil
    if ($running) {
        $script:OsdStartingUntil=[datetime]::MinValue
        if ($script:Overlay) { $script:Overlay.Close(); return }
    }
    if ($script:Overlay) { $script:Overlay.SyncSession() }
    $ui.OsdToggle.IsChecked=($running -or $starting -or $null -ne $script:Overlay)
    $ui.OsdRunState.Text=if ($script:Overlay) {
        if (!$script:Overlay.Visible) {'OSD 已开启 · 等待 RDP 接入'} elseif (!$script:Overlay.HotkeyReady) {'OSD 正在显示 · 快捷键被占用'} else {'OSD 正在显示'}
    } elseif ($running) {
        if (('MyRDP.Overlay' -as [type]) -and [MyRDP.Overlay]::CurrentName() -in @('','Console')) {'独立 OSD 已开启 · 等待 RDP 接入'} else {'独立 OSD 正在运行 · 右击托盘图标可暂停或退出'}
    } elseif ($starting) {'正在启动独立 OSD…'} elseif ($script:OsdSeparate) {'独立 OSD 未运行 · 可从开始菜单打开 MyRDP OSD'} else {'开启独立运行后，可从开始菜单单独启动。开机自启在当前用户登录后生效。'}
}
function Close-OsdMonitor {
    $script:Overlay=$null
    if ($script:OsdStartedMonitor) {
        $script:LiveRunning=$false
        $script:OsdStartedMonitor=$false
        $ui.LiveAdvice.Text='悬浮监控已关闭'
    }
    Sync-OsdSwitch
}
function Open-LiveOverlay {
    if ($script:OsdSeparate -or (Test-OsdWatcher)) { Start-OsdWatcher; Sync-OsdSwitch; return }
    if ($script:Overlay) { Sync-OsdSwitch; return }
    Initialize-SessionOsd
    if (!$script:LiveRunning -and !$script:Workers.ContainsKey('live') -and [MyRDP.Overlay]::CurrentName() -notin @('','Console')) {
        Start-LiveMonitor
        $script:OsdStartedMonitor=$true
    }
    try {
        $w=New-Object MyRDP.Overlay
        $w.Add_FormClosed({ Close-OsdMonitor })
        $script:Overlay=$w
        Sync-OsdSwitch
        if (!$w.Visible) { $ui.LiveAdvice.Text='悬浮监控已开启，等待 RDP 接入。' }
    } catch {
        Close-OsdMonitor
        throw
    }
}
$ui.OsdToggle.Add_Click({
    try {
        Invoke-Ui 'OSD 悬浮监控' {
            if ($ui.OsdToggle.IsChecked) { Open-LiveOverlay }
            elseif ($script:Overlay) { $script:Overlay.Close() }
            else { Stop-OsdWatcher }
        }
    } finally { Sync-OsdSwitch }
})

$script:MonitorTimer=New-Object Windows.Threading.DispatcherTimer
$script:MonitorTimer.Interval=[TimeSpan]::FromMilliseconds(250)
$script:MonitorTimer.Add_Tick({
    try {
        $now=Get-Date
        $update=Read-SamplerJob 'update'
        if($update){
            if($update.Error -or -not $update.Data.Count){$ui.UpdateReport.Text='检查失败：'+$update.Error}
            else{
                $r=$update.Data[0]
                $ui.UpdateReport.Text="当前版本：$script:AppVersion"+$nl+"最新版本：$($r.Version)"+$nl+'更新文件完整性与脚本语法校验通过（未验证发布者签名）。'
                if([version]$r.Version -gt [version]$script:AppVersion){$script:Release=$r;$ui.InstallUpdate.IsEnabled=$true;$ui.UpdateReport.AppendText($nl+'有新版本，请确认安装。');$ui.Status.Text='发现新版 MyRDP，可在软件设置中安装。'}
            }
        }
        $net=Read-SamplerJob 'net'
        if ($net -and $script:NetRunning -and $net.Data.Count) { Update-NetSample $net.Data[0] }
        if ($script:NetRunning -and -not $script:Workers.ContainsKey('net') -and $now -ge $script:NetNext) { $script:NetNext=$now.AddSeconds(2); Start-SamplerJob 'net' $script:PingWorker @($script:NetTarget) }
        $tcpResult=Read-SamplerJob 'tcpcheck'
        if($tcpResult){$ui.ClientReport.Text=if($tcpResult.Error){'TCP 检测失败：'+$tcpResult.Error}else{$r=$tcpResult.Data[0];'目标：'+$r.Address+':'+$r.Port+$nl+'TCP 握手：'+$(if($r.Success){'成功'}else{'失败'})+$nl+'连接耗时：'+$r.Elapsed+' ms'+$nl+'仅验证 TCP 三次握手，不验证 RDP/NLA/UDP。'}}
        $path=Read-SamplerJob 'path'
        if ($path) { $ui.ClientReport.Text=if ($path.Error) {'检测失败：'+$path.Error} else {($path.Data | Out-String -Width 150).Trim()} }
        $live=Read-SamplerJob 'live'
        if ($script:LiveRunning -and ($live -or $now -ge $script:LiveNext) -and ('MyRDP.Overlay' -as [type])) {
            $latest=[MyRDP.Overlay]::CurrentName()
            if ($latest -ne $script:LiveSessionName) {
                $script:LiveSessionName=$latest
                $script:LiveSamples=@()
                foreach ($metric in @('LiveFps','LiveInput','LiveRtt','LiveBandwidth','LiveDelay')) { $ui[$metric].Text='—' }
                $ui.LiveAverage.Text='等待新会话样本'
                $ui.LiveDrops.Text='丢帧：等待采样'
                $ui.LiveRaw.Text=''
                Draw-Trend $ui.LivePlot $script:LiveSamples 'Fps' 60
                $ui.LiveIdentity.Text="会话 $script:LiveSessionId  $latest"
                $script:DiscardOldLive=$script:Workers.ContainsKey('live')
                $live=$null
            } elseif ($live -and $script:DiscardOldLive) { $live=$null; $script:DiscardOldLive=$false }
        }
        if ($live -and $script:LiveRunning) { if ($live.Data.Count) { Update-LiveSample $live.Data[0] } else { $ui.LiveAdvice.Text='采样不可用：'+$live.Error } }
        if ($script:LiveRunning -and -not $script:Workers.ContainsKey('live') -and $now -ge $script:LiveNext) {
            $script:LiveNext=$now.AddSeconds([int]$ui.LiveInterval.SelectedItem.Tag)
            Start-SamplerJob 'live' $script:PerformanceWorker @($script:LiveSessionName,$script:LiveSessionId)
        }
    } catch { $ui.Status.Text='采样失败：'+$_.Exception.Message }
})
$ui.ClientReport.Add_TextChanged({ Update-ClientReportSummary })
$ui.NetStart.Add_Click({ Invoke-Ui '开始连续检测' {
    if ($script:Workers.ContainsKey('net')) { throw '上一项 Ping 尚未结束。' }
    $script:NetTarget=(Get-Target).Address; $script:NetSamples=@(); $script:NetRunning=$true; $script:NetNext=Get-Date
    foreach ($n in @('NetAvg','NetJitter','NetLoss','NetMin','NetMax','NetCount')) { $ui[$n].Text='—' }
    Draw-Trend $ui.NetPlot $script:NetSamples 'Ms' 20
    $ui.NetSummary.Text='正在采样：'+$script:NetTarget
} })
$ui.NetStop.Add_Click({ $script:NetRunning=$false; $ui.NetSummary.Text+=' · 已停止' })
$ui.NetDns.Add_Click({ Invoke-Ui 'DNS 检测' { Start-PathCheck 'DNS' } })
$ui.NetTrace.Add_Click({ Invoke-Ui '路由追踪' { Start-PathCheck 'Trace' } })
$ui.NetAdapters.Add_Click({ Invoke-Ui '网卡检测' { Start-PathCheck 'Adapters' } })
$ui.NetMtu.Add_Click({ Invoke-Ui 'MTU 探测' { Start-PathCheck 'MTU' } })
$ui.NetExport.Add_Click({ Invoke-Ui '导出网络诊断' {
    $dlg=New-Object Microsoft.Win32.SaveFileDialog; $dlg.Filter='文本文件 (*.txt)|*.txt'; $dlg.FileName='MyRDP-Network.txt'
    if ($dlg.ShowDialog($window)) { @($ui.NetSummary.Text,$ui.NetAdvice.Text,($script:NetSamples|Format-Table -AutoSize|Out-String),$ui.ClientReport.Text)|Set-Content -LiteralPath $dlg.FileName -Encoding UTF8 }
} })
$ui.LiveStart.Add_Click({ Invoke-Ui '启动性能监控' { if ($script:Workers.ContainsKey('live')) { throw '上一项采样尚未结束。' }; Start-LiveMonitor } })
$ui.LiveStop.Add_Click({ $script:LiveRunning=$false; $ui.LiveAdvice.Text+=' · 已停止'; if ($script:Overlay) { $script:Overlay.Close() } })
function Show-ChromaPattern {
    if ($ui.ChromaPattern.Visibility -eq 'Visible') {
        $ui.ChromaPattern.Visibility='Collapsed'
        $ui.ChromaTest.Content='色彩测试图'
        return
    }
    # Keep one bitmap pixel per device pixel. Black/white is the scaling reference.
    $dpi=[Windows.Media.VisualTreeHelper]::GetDpi($window)
    $width=144; $height=72; $stride=$width*4
    foreach ($pair in @(@('ChromaRef',0,0,0,255,255,255),@('ChromaRed',255,0,0,0,76,0),@('ChromaBlue',0,0,255,0,26,0))) {
        $pixels=[byte[]]::new($stride*$height)
        for ($y=0;$y -lt $height;$y++) {
            for ($x=0;$x -lt $width;$x++) {
                $pos=$y*$stride+$x*4
                $axis=if ($x -lt 72) { $x } else { $y }
                $mask=if ($y -lt 36) { 1 } else { 4 }
                $offset=if ($axis -band $mask) { 1 } else { 4 }
                $pixels[$pos]=$pair[$offset+2]
                $pixels[$pos+1]=$pair[$offset+1]
                $pixels[$pos+2]=$pair[$offset]
            }
        }
        $image=$ui[$pair[0]]
        $image.Width=$width/$dpi.DpiScaleX
        $image.Height=$height/$dpi.DpiScaleY
        $image.Source=[Windows.Media.Imaging.BitmapSource]::Create($width,$height,96,96,[Windows.Media.PixelFormats]::Bgr32,$null,$pixels,$stride)
    }
    $ui.ChromaPattern.Visibility='Visible'
    $ui.ChromaTest.Content='收起测试图'
}
$ui.ChromaTest.Add_Click({ Invoke-Ui '色彩测试' { Show-ChromaPattern } })
$ui.LiveOverlay.Add_Click({ Invoke-Ui '悬浮监控' { Open-LiveOverlay } })
$ui.LiveToggleRaw.Add_Click({ if ($ui.LiveRaw.Visibility -eq 'Visible') { $ui.LiveRaw.Visibility='Collapsed'; $ui.LiveToggleRaw.Content='查看原始样本' } else {$ui.LiveRaw.Visibility='Visible'; $ui.LiveToggleRaw.Content='隐藏原始样本'} })
$ui.NetPlot.Add_SizeChanged({ Draw-Trend $ui.NetPlot $script:NetSamples 'Ms' 20 })
$ui.LivePlot.Add_SizeChanged({ Draw-Trend $ui.LivePlot $script:LiveSamples 'Fps' 60 })
$window.Add_Closed({
    $script:MonitorTimer.Stop()
    if ($script:Overlay) { $script:Overlay.Close() }
    foreach ($key in @($script:Workers.Keys)) { $job=$script:Workers[$key]; try { $job.PS.BeginStop($null,$null) | Out-Null } catch {}; try { $job.PS.Dispose() } catch {} }
})
$script:MonitorTimer.Start()

$ui.ExportRdp.Add_Click({ Invoke-Ui '保存连接文件' { Export-ConnectionProfile } })
$ui.PingHost.Add_Click({ Invoke-Ui 'Ping 检测' {
    $t = Get-Target; $p = New-Object Net.NetworkInformation.Ping
    try { $reply = $p.Send($t.Address,2500); $ui.ClientReport.Text = @("目标：$($t.Address)","ICMP：$($reply.Status)","往返延迟：$(if ($reply.Status -eq 'Success') { [string]$reply.RoundtripTime + ' ms' } else { '不可用' })",'ICMP 不代表 RDP UDP 可达。') -join $nl } finally { $p.Dispose() }
} })
$ui.PresetQuality.Add_Click({ Set-Preset 33; Select-Value $ui.Chroma 1 })
$ui.PresetLow.Add_Click({ Set-Preset 33; Select-Value $ui.Chroma 0 })
$ui.PresetTail.Add_Click({ Set-Preset 15; Select-Value $ui.Chroma $null })
$ui.Preset60.Add_Click({ Set-Preset 15 })
$ui.Preset120.Add_Click({ Set-Preset 8 })
$ui.Defaults.Add_Click({ foreach ($key in $hostFields.Keys) { Select-Value $ui[$key] $null }; $ui.Status.Text = '已选中系统默认，尚未写入。' })
$ui.ReloadHost.Add_Click({ Invoke-Ui '读取被控端设置' { Invoke-SystemCacheRefresh { Read-HostSettings; Read-AccessSettings; Check-Host } } })
$ui.RefreshHost.Add_Click({ Invoke-Ui '本机检测' { Refresh-SystemConfiguration } })
$ui.ApplyHost.Add_Click({
    $summary = @($hostFields.Keys | ForEach-Object { "$($hostFields[$_]) = $($ui[$_].SelectedItem.Content)" }) -join $nl
    if (Confirm-Action ("直接写入注册表，不创建备份；系统默认将删除对应值。"+$nl+$summary+$nl+'应用后需要重连或重启。继续？')) {
        Invoke-Ui '应用被控端设置' { foreach ($key in $hostFields.Keys) { $path = if ($key -eq 'Frame') { $stations } else { $policy }; if ((Get-RegValue $path $hostFields[$key]) -ne $ui[$key].SelectedItem.Tag) { Set-RegValue $path $hostFields[$key] $ui[$key].SelectedItem.Tag } }; Read-HostSettings; Check-Host; Update-Overview }
    }
})
$ui.EnableRules.Add_Click({ if (Confirm-Action '启用本机现有 RDP TCP/UDP 入站规则（保留原范围）？') { Invoke-Ui '启用防火墙规则' { if ((Get-RdpPort) -ne 3389) { throw '当前使用自定义端口，请手动核对防火墙。' }; Enable-NetFirewallRule -Name 'RemoteDesktop-UserMode-In-TCP','RemoteDesktop-UserMode-In-UDP'; Check-Host } } })
$ui.Settings.Add_Click({ Start-Process 'ms-settings:remotedesktop' })
$ui.Restart.Add_Click({ if (Confirm-Action '保存所有工作后再继续。现在重启本机？远程会话将断开。') { Invoke-Ui '重启' { Restart-Computer } } })
$ui.ReloadClient.Add_Click({ Invoke-Ui '读取客户端设置' { Invoke-SystemCacheRefresh { Read-ClientSettings } } })
$ui.ApplyClient.Add_Click({ if (Confirm-Action '写入本机客户端 UDP 策略，不备份。请关闭 mstsc 后重连。继续？') { Invoke-Ui '应用客户端设置' { Set-RegValue $client 'fClientDisableUDP' $ui.ClientUdp.SelectedItem.Tag; Read-ClientSettings; Update-Overview } } })
$ui.TestTcp.Add_Click({ Invoke-Ui 'TCP 检测' { $t=Get-Target; if($script:Workers.ContainsKey('tcpcheck')){throw 'TCP 检测正在进行。'}; $ui.ClientReport.Text='正在测试 TCP 握手…'; Start-SamplerJob 'tcpcheck' $script:TcpTestWorker @($t.Address,$t.Port) } })
$ui.TsPing.Add_Click({ Invoke-Ui 'Tailscale 连接检测' { $peerName = $ui.Peer.Text.Trim(); if ($peerName -notmatch '^[a-zA-Z0-9_.:\-]+$' -or $peerName.StartsWith('-')) { throw '请输入被控端的 Tailscale IP（100.x）或 MagicDNS 名称；不要填写局域网 IP。' }; Run-Tailscale @('ping','--c=3','--timeout=2s',$peerName) } })
$ui.TsStatus.Add_Click({ Invoke-Ui 'Tailscale 状态' { Run-Tailscale @('status') } })
$ui.TsNetcheck.Add_Click({ Invoke-Ui 'Tailscale 网络检测' { Run-Tailscale @('netcheck') } })
$ui.ClientEvents.Add_Click({ Invoke-Ui '客户端日志' {
    $events = @(Read-Events 'Microsoft-Windows-TerminalServices-RDPClient/Operational' @(1102,1103,1104))
    $rows = @('最近 24 小时客户端多传输日志；1102 为发起请求，不代表成功。请在 mstsc 连接栏核对当前 UDP。')
    foreach ($e in ($events | Select-Object -First 30)) { $rows += Event-Text $e; $rows += '' }; if (-not $events.Count) { $rows += '无匹配日志。' }; $ui.ClientReport.Text = $rows -join $nl
} })
$ui.SessionEvents.Add_Click({ Invoke-Ui '会话事件检测' { Check-Session } })
$ui.Perf.Add_Click({ Invoke-Ui '实际帧率采样' { Check-Perf } })
$ui.Nvidia.Add_Click({ Invoke-Ui 'NVIDIA 检测' {
    $cmd = Get-Command nvidia-smi.exe -ErrorAction SilentlyContinue
    $exe = if ($cmd) { $cmd.Source } else { Join-Path $env:ProgramFiles 'NVIDIA Corporation\NVSMI\nvidia-smi.exe' }
    if (-not (Test-Path -LiteralPath $exe)) { throw '未找到 nvidia-smi.exe。可在任务管理器查看 Video Encode。' }
    $result = & $exe '--query-gpu=name,driver_version,utilization.gpu,utilization.encoder,utilization.decoder' '--format=csv' 2>&1
    $ui.SessionReport.Text = @('NVIDIA GPU 瞬时利用率：',(To-Report $result),'编码利用率是全 GPU 的瞬时值，不是 RDP 专属。') -join $nl
} })
$ui.Perfmon.Add_Click({ Start-Process perfmon.exe })
function Protect-DiagnosticText([string]$value) {
    if(-not $ui.DiagRedact.IsChecked){return $value}
    $v=$value
    foreach($item in @($env:USERNAME,$env:COMPUTERNAME)){if($item){$v=$v -replace [regex]::Escape($item),'[已脱敏]'}}
    $v=[regex]::Replace($v,'(?<![\w.])(?:10\.\d{1,3}\.\d{1,3}\.\d{1,3}|192\.168\.\d{1,3}\.\d{1,3}|172\.(?:1[6-9]|2\d|3[01])\.\d{1,3}\.\d{1,3})(?![\w.])','[内网IP]')
    $v=[regex]::Replace($v,'(?im)(username|user name|用户|账号)\s*[:=]\s*([^\r\n]+)','$1: [已脱敏]')
    return $v
}
function Get-DiagnosticReportText {
    $os=Get-CimInstance Win32_OperatingSystem -ErrorAction SilentlyContinue
    $cpu=Get-CimInstance Win32_Processor -ErrorAction SilentlyContinue|Select-Object -First 1
    $gpu=@(Get-CimInstance Win32_VideoController -ErrorAction SilentlyContinue|Select-Object Name,DriverVersion)
    $lines=@("MyRDP $script:AppVersion","生成时间：$(Get-Date -Format 'yyyy-MM-dd HH:mm:ss')","系统：$($os.Caption) / $($os.Version) / $($os.OSArchitecture)","CPU：$($cpu.Name)","GPU：$(($gpu|ForEach-Object {$_.Name+' / Driver '+$_.DriverVersion}) -join '; ')","会话：$env:SESSIONNAME / ID $([Diagnostics.Process]::GetCurrentProcess().SessionId)",'=== 被控端 / 系统 ===',$ui.HostReport.Text,'=== 控制端 / 网络 ===',$ui.ClientReport.Text,'=== 会话诊断 ===',$ui.SessionReport.Text,'=== 实时监控 ===',$ui.LiveIdentity.Text,$ui.LiveAdvice.Text,$ui.LiveRaw.Text,'=== 网络采样 ===',($script:NetSamples|Format-Table -AutoSize|Out-String -Width 180),'=== 会话采样 ===',($script:LiveSamples|Format-Table -AutoSize|Out-String -Width 180))
    Protect-DiagnosticText ($lines -join $nl)
}
$ui.SaveReport.Add_Click({Invoke-Ui '导出诊断报告' {
    $dlg=New-Object Microsoft.Win32.SaveFileDialog;$dlg.Filter='文本文件 (*.txt)|*.txt';$dlg.FileName='MyRDP-Diagnostics-'+(Get-Date -Format 'yyyyMMdd-HHmmss')+'.txt'
    if($dlg.ShowDialog($window)){[IO.File]::WriteAllText($dlg.FileName,(Get-DiagnosticReportText),[Text.UTF8Encoding]::new($true));Write-AppLog '诊断' '已导出诊断报告。'}
}})
$ui.SaveDiagBundle.Add_Click({Invoke-Ui '导出诊断包' {
    $dlg=New-Object Microsoft.Win32.SaveFileDialog;$dlg.Filter='ZIP 诊断包 (*.zip)|*.zip';$dlg.FileName='MyRDP-Diagnostics-'+(Get-Date -Format 'yyyyMMdd-HHmmss')+'.zip'
    if($dlg.ShowDialog($window)){
        $tmp=Join-Path $env:TEMP ('MyRDP-Diag-'+[guid]::NewGuid().ToString('N'));New-Item -ItemType Directory -Path $tmp|Out-Null
        try{
            [IO.File]::WriteAllText((Join-Path $tmp 'diagnostics.txt'),(Get-DiagnosticReportText),[Text.UTF8Encoding]::new($true))
            $meta=[ordered]@{version=$script:AppVersion;generated=(Get-Date).ToString('o');redacted=[bool]$ui.DiagRedact.IsChecked;networkSamples=$script:NetSamples.Count;sessionSamples=$script:LiveSamples.Count}
            [IO.File]::WriteAllText((Join-Path $tmp 'manifest.json'),(ConvertTo-Json $meta -Depth 3),[Text.UTF8Encoding]::new($true))
            $log=Join-Path $env:LOCALAPPDATA 'MyRDP\myrdp.log';if(Test-Path $log){$logText=Get-Content $log -Raw -ErrorAction SilentlyContinue;if($ui.DiagRedact.IsChecked){$logText=Protect-DiagnosticText $logText};[IO.File]::WriteAllText((Join-Path $tmp 'application.log'),$logText,[Text.UTF8Encoding]::new($true))}
            Compress-Archive -Path (Join-Path $tmp '*') -DestinationPath $dlg.FileName -CompressionLevel Optimal -Force
            Write-AppLog '诊断' '已导出诊断 ZIP。'
        }finally{Remove-Item $tmp -Recurse -Force -ErrorAction SilentlyContinue}
    }
}})
# Product preferences and safe configuration plans (not registry backups).
$script:AppDataDir=Join-Path $env:LOCALAPPDATA 'MyRDP'
$script:PrefsPath=Join-Path $script:AppDataDir 'Preferences.json'
$script:SchemePath=Join-Path $script:AppDataDir 'Schemes.json'
$script:SystemCachePath=Join-Path $script:AppDataDir 'SystemSnapshot.json'
$script:Palette=@{
    Bar=@('#DFE7F2','#263344')
    BarEdge=@('#8596AC','#607995')
    BarWarning=@('#804300','#FFD17A')
    Success=@('#16794A','#6EE7A0')
    Warning=@('#9A5B00','#F9C66B')
    Page=@('#F4F6FA','#151922')
    Surface=@('#FFFFFF','#202733')
    Subtle=@('#F7F9FC','#252F3B')
    NavBg=@('#FBFCFE','#1B222C')
    Line=@('#E7ECF2','#354151')
    Border=@('#DCE4ED','#465568')
    Text=@('#182230','#E6EDF6')
    Secondary=@('#64748B','#A7B5C8')
    NavText=@('#66758A','#B8C5D6')
    Hover=@('#F1F5F9','#303B49')
    Selection=@('#EAF2FF','#263D5D')
    SelectionText=@('#245EC7','#93BEFF')
    Accent=@('#2563EB','#4C8DFF')
    LightText=@('#FFFFFF','#FFFFFF')
}
$script:Preferences=[ordered]@{Theme='system';Zoom=100;Immersive=$false;TrayRequests=$false;ExitKey='F8';Remember=$true;AutoCheck=$true;Pause=$false;Bounds=$null;Maximized=$false;LayoutVersion=2}
$script:DirtyBaseline=@{}
$script:SchemeSelected=$null
$script:SavedSchemes=@()
$script:Builtins=@(
    [pscustomobject]@{Label='系统默认 · 清除本工具管理的基础性能策略';Values=@{Transport=$null;Gpu=$null;Encode=$null;Chroma=$null;Wddm=$null;Frame=$null}},
    [pscustomobject]@{Label='局域网流畅 · 60 FPS';Values=@{Transport=2;Gpu=1;Encode=1;Chroma=1;Wddm=1;Frame=15}},
    [pscustomobject]@{Label='局域网高帧率 · 120 FPS（实验）';Values=@{Transport=2;Gpu=1;Encode=1;Chroma=1;Wddm=1;Frame=8}},
    [pscustomobject]@{Label='高画质 · 30 FPS';Values=@{Transport=2;Gpu=1;Encode=1;Chroma=1;Wddm=1;Frame=33}},
    [pscustomobject]@{Label='低带宽 · 30 FPS';Values=@{Transport=2;Gpu=1;Encode=1;Chroma=0;Wddm=1;Frame=33}},
    [pscustomobject]@{Label='Tailscale / 办公 · 60 FPS';Values=@{Transport=2;Gpu=1;Encode=1;Chroma=$null;Wddm=1;Frame=15}}
)
function Write-LocalJson($path,$value) {
    if (-not (Test-Path -LiteralPath $script:AppDataDir)) { New-Item -ItemType Directory -Path $script:AppDataDir -Force|Out-Null }
    $temp=Join-Path $script:AppDataDir ([guid]::NewGuid().ToString('N')+'.tmp')
    try {
        [IO.File]::WriteAllText($temp,(ConvertTo-Json -InputObject $value -Depth 8),(New-Object Text.UTF8Encoding($true)))
        Replace-LocalFile $temp $path $null
    } finally { if (Test-Path -LiteralPath $temp) { Remove-Item -LiteralPath $temp -Force } }
}
$script:SystemCache=@{}
$script:SystemCacheReady=$false
$script:SystemCacheBypass=$false
$script:SystemCacheDirty=$false
$script:CachedAdmxValues=$null
$script:CachedFirewallScope=$null
$script:HasCachedFirewallScope=$false
function Set-SystemCacheValue($path,$name,$value,[bool]$exists=$true) {
    if ($null -eq $script:SystemCache) { $script:SystemCache=@{} }
    $key=Get-SystemCacheKey $path $name
    $script:SystemCache[$key]=[pscustomobject]@{Exists=$exists;Value=$value}
    $script:SystemCacheDirty=$true
}
function Initialize-SystemCache {
    $script:SystemCache=@{}
    $script:CachedAdmxValues=$null
    $script:CachedFirewallScope=$null
    $script:HasCachedFirewallScope=$false
    try {
        $snapshot=Read-LocalJson $script:SystemCachePath
        if ($snapshot -and $snapshot.Version -eq 1 -and $snapshot.Entries) {
            foreach ($property in $snapshot.Entries.PSObject.Properties) {
                $entry=$property.Value
                $script:SystemCache[$property.Name]=[pscustomobject]@{Exists=[bool]$entry.Exists;Value=$entry.Value}
            }
        }
        if ($snapshot -and $snapshot.PSObject.Properties['AdmxValues']) {
            $script:CachedAdmxValues=@{}
            foreach ($property in $snapshot.AdmxValues.PSObject.Properties) { if ($property.Value) { $script:CachedAdmxValues[$property.Name]=$true } }
        }
        if ($snapshot -and $snapshot.PSObject.Properties['HasFirewallScope']) {
            $script:HasCachedFirewallScope=[bool]$snapshot.HasFirewallScope
            $script:CachedFirewallScope=[string]$snapshot.FirewallScope
        }
    } catch { $script:SystemCache=@{}; $script:CachedAdmxValues=$null }
    $script:SystemCacheReady=$true
}
function Save-SystemCache {
    if (-not $script:SystemCacheReady -or -not $script:SystemCacheDirty) { return }
    $entries=[ordered]@{}
    foreach ($key in $script:SystemCache.Keys) {
        $entry=$script:SystemCache[$key]
        $entries[$key]=[ordered]@{Exists=[bool]$entry.Exists;Value=$entry.Value}
    }
    $admx=@{}
    if ($script:AdmxValues) { foreach ($key in $script:AdmxValues.Keys) { $admx[$key]=$true } }
    $snapshot=[ordered]@{Version=1;UpdatedAt=(Get-Date).ToString('o');Entries=$entries;AdmxValues=$admx;HasFirewallScope=$script:HasCachedFirewallScope;FirewallScope=$script:CachedFirewallScope}
    Write-LocalJson $script:SystemCachePath $snapshot
    $script:CachedAdmxValues=$admx
    $script:SystemCacheDirty=$false
}
function Invoke-SystemCacheRefresh([scriptblock]$work) {
    $previous=$script:SystemCacheBypass
    $script:SystemCacheBypass=$true
    try { & $work; Save-SystemCache } finally { $script:SystemCacheBypass=$previous }
}
Initialize-SystemCache
function Apply-Theme($mode) {
    $gradientThemes = @{
        'gradient-ocean' = @{
            Start='#2563EB'; End='#0891B2'; PageStart='#F5FAFF'; PageEnd='#EAF5FB'
            NavStart='#EAF4FC'; NavEnd='#E3F0F9'; HoverStart='#E6F2FA'; HoverEnd='#DDECF7'
            SelectionStart='#DCEBFF'; SelectionEnd='#D9F2F6'; SurfaceStart='#FFFFFF'; SurfaceEnd='#F8FCFF'
            SubtleStart='#F3F9FD'; SubtleEnd='#EBF5FB'
            Palette=@{Bar='#D4E9FA';BarEdge='#759AB7';Success='#167A62';Warning='#9A5B00';Surface='#FFFFFF';Subtle='#F1F8FC';NavBg='#EAF4FC';Line='#DCEAF3';Border='#CFE0EC';Text='#173047';Secondary='#5F7487';NavText='#566F84';Hover='#E5F1F8';Selection='#DCEBFF';SelectionText='#1D5EA8';Accent='#2563EB';LightText='#FFFFFF'}
        }
        'gradient-aurora' = @{
            Start='#8B5CF6'; End='#D946EF'; PageStart='#FBF8FF'; PageEnd='#F1E9FF'
            NavStart='#F4ECFF'; NavEnd='#ECE2FB'; HoverStart='#F5EDFF'; HoverEnd='#EEE4FC'
            SelectionStart='#EAD9FF'; SelectionEnd='#F7DDF2'; SurfaceStart='#FFFFFF'; SurfaceEnd='#FFFBFF'
            SubtleStart='#FBF8FF'; SubtleEnd='#F5EEFF'
            Palette=@{Bar='#E5D9FA';BarEdge='#9B82BE';Success='#167A5B';Warning='#9A5B00';Surface='#FFFFFF';Subtle='#F9F4FF';NavBg='#F2EAFB';Line='#E8DEF3';Border='#DCCFF0';Text='#302244';Secondary='#796C8D';NavText='#6D5C82';Hover='#F3EAFB';Selection='#EBD9FF';SelectionText='#7139B6';Accent='#9333EA';LightText='#FFFFFF'}
        }
        'gradient-mint' = @{
            Start='#059669'; End='#0F766E'; PageStart='#F5FCF8'; PageEnd='#E5F6F0'
            NavStart='#EAF8F1'; NavEnd='#E1F3EB'; HoverStart='#E8F6EF'; HoverEnd='#DDF1E8'
            SelectionStart='#D8F3E7'; SelectionEnd='#D5F2EF'; SurfaceStart='#FFFFFF'; SurfaceEnd='#F8FFFB'
            SubtleStart='#F3FBF7'; SubtleEnd='#EAF7F1'
            Palette=@{Bar='#D2ECE3';BarEdge='#709F91';Success='#137A55';Warning='#946000';Surface='#FFFFFF';Subtle='#F0FAF5';NavBg='#E8F6EF';Line='#D8EBE1';Border='#CDE3D8';Text='#173B32';Secondary='#5E7B72';NavText='#55746A';Hover='#E4F3EB';Selection='#D8F3E7';SelectionText='#0B7654';Accent='#047857';LightText='#FFFFFF'}
        }
        'gradient-sunset' = @{
            Start='#F59E0B'; End='#E11D48'; PageStart='#FFFBF4'; PageEnd='#FFF0EC'
            NavStart='#FFF3E9'; NavEnd='#FCEAE8'; HoverStart='#FFF0E5'; HoverEnd='#FCE5E8'
            SelectionStart='#FFE6D4'; SelectionEnd='#FFE0E5'; SurfaceStart='#FFFFFF'; SurfaceEnd='#FFFAF7'
            SubtleStart='#FFFAF5'; SubtleEnd='#FFF1EB'
            Palette=@{Bar='#F9DED5';BarEdge='#BC887D';Success='#167A5B';Warning='#9A5B00';Surface='#FFFFFF';Subtle='#FFF7F1';NavBg='#FFF1E8';Line='#F2E2D8';Border='#EBD5C8';Text='#422C28';Secondary='#826A63';NavText='#7A5D56';Hover='#FCEEE5';Selection='#FFE3D1';SelectionText='#B5472D';Accent='#B45309';LightText='#FFFFFF'}
        }
    }
    $isGradient=$gradientThemes.ContainsKey([string]$mode)
    $dark=$mode -eq 'dark'
    if ($mode -eq 'system') { try { $dark=(Get-ItemProperty -LiteralPath 'HKCU:\Software\Microsoft\Windows\CurrentVersion\Themes\Personalize' -Name AppsUseLightTheme -ErrorAction Stop).AppsUseLightTheme -eq 0 } catch {} }
    $idx=[int]$dark
    foreach ($k in $script:Palette.Keys) {
        $window.Resources['Theme'+$k]=[Windows.Media.SolidColorBrush]::new([Windows.Media.ColorConverter]::ConvertFromString($script:Palette[$k][$idx]))
    }
    if ($isGradient) {
        $theme=$gradientThemes[[string]$mode]
        foreach ($k in $theme.Palette.Keys) {
            $window.Resources['Theme'+$k]=[Windows.Media.SolidColorBrush]::new([Windows.Media.ColorConverter]::ConvertFromString($theme.Palette[$k]))
        }
        $makeGradient = {
            param([string]$startColor,[string]$endColor)
            $brush=[Windows.Media.LinearGradientBrush]::new()
            $brush.StartPoint=[Windows.Point]::new(0,0)
            $brush.EndPoint=[Windows.Point]::new(1,1)
            $brush.GradientStops.Add([Windows.Media.GradientStop]::new([Windows.Media.ColorConverter]::ConvertFromString($startColor),0))
            $brush.GradientStops.Add([Windows.Media.GradientStop]::new([Windows.Media.ColorConverter]::ConvertFromString($endColor),1))
            $brush.Freeze()
            return $brush
        }
        $window.Resources['ThemeAccent']=& $makeGradient $theme.Start $theme.End
        $window.Resources['ThemePage']=& $makeGradient $theme.PageStart $theme.PageEnd
        $window.Resources['ThemeNavBg']=& $makeGradient $theme.NavStart $theme.NavEnd
        $window.Resources['ThemeHover']=& $makeGradient $theme.HoverStart $theme.HoverEnd
        $window.Resources['ThemeSelection']=& $makeGradient $theme.SelectionStart $theme.SelectionEnd
        $window.Resources['ThemeSurface']=& $makeGradient $theme.SurfaceStart $theme.SurfaceEnd
        $window.Resources['ThemeSubtle']=& $makeGradient $theme.SubtleStart $theme.SubtleEnd
    }
    foreach ($g in $script:HostGroups) {
        $b=$ui['HostNav'+$g]; $active=$ui['HostSection'+$g].Visibility -eq 'Visible'
        $b.SetResourceReference([Windows.Controls.Control]::BackgroundProperty,'ThemePage')
        $b.Tag=[bool]$active
        $b.SetResourceReference([Windows.Controls.Control]::ForegroundProperty,$(if($active){'ThemeAccent'}else{'ThemeSecondary'}))
        $b.SetResourceReference([Windows.Controls.Control]::BorderBrushProperty,$(if($active){'ThemeAccent'}else{'ThemePage'}))
    }
    foreach ($g in @('Records','Display','Performance','Resources','Security')) {
        $b=$ui['ClientNav'+$g];$active=$ui['ClientSection'+$g].Visibility -eq 'Visible'
        $b.SetResourceReference([Windows.Controls.Control]::BackgroundProperty,'ThemePage')
        $b.Tag=[bool]$active
        $b.SetResourceReference([Windows.Controls.Control]::ForegroundProperty,$(if($active){'ThemeAccent'}else{'ThemeSecondary'}))
        $b.SetResourceReference([Windows.Controls.Control]::BorderBrushProperty,$(if($active){'ThemeAccent'}else{'ThemePage'}))
    }
    if($script:SidebarSettingsButton){$active=$ui.MainTabs.SelectedIndex -eq 6;$script:SidebarSettingsButton.Tag=[bool]$active;$script:SidebarSettingsButton.SetResourceReference([Windows.Controls.Control]::BackgroundProperty,$(if($active){'ThemeHover'}else{'ThemeNavBg'}));$script:SidebarSettingsButton.SetResourceReference([Windows.Controls.Control]::ForegroundProperty,$(if($active){'ThemeText'}else{'ThemeNavText'}))}
}
function Save-Preferences {
    $script:Preferences.Theme=[string]$ui.AppTheme.SelectedItem.Tag
    $script:Preferences.Zoom=[int]$ui.AppZoom.SelectedItem.Tag
    $script:Preferences.Immersive=[bool]$ui.ImmersiveMode.IsChecked
    $script:Preferences.Remember=[bool]$ui.RememberWindow.IsChecked
    $script:Preferences.AutoCheck=[bool]$ui.AutoCheck.IsChecked
    $script:Preferences.Pause=[bool]$ui.PauseUpdate.IsChecked
    if ($script:Preferences.Remember) {
        $b=$window.RestoreBounds
        if (-not $b.IsEmpty) { $script:Preferences.Bounds=@{Left=$b.Left;Top=$b.Top;Width=$b.Width;Height=$b.Height} }
        $script:Preferences.Maximized=$window.WindowState -eq 'Maximized'
    } else { $script:Preferences.Bounds=$null; $script:Preferences.Maximized=$false }
    Write-LocalJson $script:PrefsPath $script:Preferences
}
function Init-Preferences {
    try {
        $p=Read-LocalJson $script:PrefsPath
        if ($p) {
            if ($p.Theme -in @('system','light','dark','gradient-ocean','gradient-aurora','gradient-mint','gradient-sunset')) {$script:Preferences.Theme=$p.Theme}
            if ($p.Zoom -in @(90,100,110,125,150)) {$script:Preferences.Zoom=[int]$p.Zoom}
            if ($p.ExitKey -cin @('F6','F7','F8','F10','F11')) {$script:Preferences.ExitKey=$p.ExitKey}
            foreach ($k in @('Remember','AutoCheck','Pause','Maximized','Immersive','TrayRequests')) {if ($p.$k -is [bool]) {$script:Preferences[$k]=$p.$k}}
            $storedLayoutVersion=if ($p.PSObject.Properties['LayoutVersion']) {[int]$p.LayoutVersion} else {0}
            if ($storedLayoutVersion -lt 2) {
                $script:Preferences.Bounds=$null
                $script:Preferences.Maximized=$false
                $script:Preferences.LayoutVersion=2
            } else {
                $script:Preferences.Bounds=$p.Bounds
            }
        }
    } catch { $ui.Status.Text='软件配置读取失败，使用默认值。' }
    Add-Options $ui.AppTheme @(, @('跟随系统','system'); , @('浅色','light'); , @('深色','dark'); , @('深海蓝渐变','gradient-ocean'); , @('极光紫渐变','gradient-aurora'); , @('薄荷青渐变','gradient-mint'); , @('落日暖橙渐变','gradient-sunset'))
    Add-Options $ui.AppZoom @(, @('90%',90); , @('100%',100); , @('110%',110); , @('125%',125); , @('150%',150))
    Select-Value $ui.AppTheme $script:Preferences.Theme; Select-Value $ui.AppZoom $script:Preferences.Zoom
    $ui.ImmersiveMode.IsChecked=$script:Preferences.Immersive
    $ui.TrayRequests.IsChecked=$script:Preferences.TrayRequests
    $ui.ExitFullKey.SelectedValue=$script:Preferences.ExitKey
    $ui.RememberWindow.IsChecked=$script:Preferences.Remember; $ui.AutoCheck.IsChecked=$script:Preferences.AutoCheck; $ui.PauseUpdate.IsChecked=$script:Preferences.Pause
    $window.FontSize=13*$script:Preferences.Zoom/100
    Apply-Theme $script:Preferences.Theme
    if ($script:Preferences.Remember -and $script:Preferences.Bounds) {
        try {
            $b=$script:Preferences.Bounds; $area=[Windows.SystemParameters]::WorkArea
            $window.Width=[Math]::Max($window.MinWidth,[Math]::Min([double]$b.Width,$area.Width))
            $window.Height=[Math]::Max($window.MinHeight,[Math]::Min([double]$b.Height,$area.Height))
            $window.WindowStartupLocation='Manual'
            $window.Left=[Math]::Max($area.Left,[Math]::Min([double]$b.Left,$area.Right-$window.Width))
            $window.Top=[Math]::Max($area.Top,[Math]::Min([double]$b.Top,$area.Bottom-$window.Height))
            if ($script:Preferences.Maximized) {$window.WindowState='Maximized'}
        } catch {}
    } else {
        $area=[Windows.SystemParameters]::WorkArea
        $window.Width=[Math]::Min($window.Width,[Math]::Max($window.MinWidth,$area.Width*0.94))
        $window.Height=[Math]::Min($window.Height,[Math]::Max($window.MinHeight,$area.Height*0.92))
    }
}
function Get-EditablePolicyValues {
    $m=[ordered]@{}
    foreach ($k in $hostFields.Keys) { $m[$k]=$ui[$k].SelectedItem.Tag }
    foreach ($k in $script:Advanced.Keys) { if ($ui[$k].IsEnabled) {$m[$k]=$ui[$k].SelectedItem.Tag} }
    foreach ($k in @('KeepAlive','ResolutionLimit','ClientUdp')) { if ($ui[$k].IsEnabled) {$m[$k]=$ui[$k].SelectedItem.Tag} }
    $m
}
function Get-DirtyCount {
    $m=Get-EditablePolicyValues; $count=0
    foreach ($k in $m.Keys) { if ($script:DirtyBaseline.Contains($k) -and [string]$m[$k] -cne [string]$script:DirtyBaseline[$k]) {$count++} }
    $count
}
function Update-DirtyBadge {
    if (-not $script:DirtyBaseline.Count) {return}
    $n=Get-DirtyCount
    $profileDirty=$script:ProfileEditBaseline -and (ConvertTo-Json -InputObject (Get-ProfileDefaults) -Compress) -cne $script:ProfileEditBaseline
    $ui.DirtyIndicator.Text=if($n -or $profileDirty){"$n 项策略待应用"+$(if($profileDirty){' · 连接配置未保存'}else{''})}else{'无待应用修改'}
    $ui.DirtyIndicator.Foreground=if($n -or $profileDirty){$window.Resources['ThemeBarWarning']}else{$window.Resources['ThemeText']}
}
function Capture-PolicyBaseline($keys) {
    if (-not $script:DirtyBaseline) {$script:DirtyBaseline=[ordered]@{}}
    foreach ($k in $keys) { if ($ui[$k] -and $ui[$k].SelectedItem) {$script:DirtyBaseline[$k]=$ui[$k].SelectedItem.Tag} }
}
function Get-SchemeValues($obj) {
    $allowed=@($hostFields.Keys)+@($script:Advanced.Keys)+@('KeepAlive','ResolutionLimit','ClientUdp')
    $m=[ordered]@{}
    if ($obj -is [System.Collections.IDictionary]) {$names=@($obj.Keys)} else {$names=@($obj.PSObject.Properties.Name)}
    foreach ($k in $names) {
        if ($k -notin $allowed -or -not $ui[$k]) {throw "不支持的方案字段：$k"}
        $v=if ($obj -is [System.Collections.IDictionary]) {$obj[$k]}else{$obj.$k}
        $found=@($ui[$k].Items|Where-Object {($null -eq $v -and $null -eq $_.Tag) -or ($null -ne $v -and $null -ne $_.Tag -and [string]$_.Tag -ceq [string]$v)})
        if (-not $found.Count) {throw "方案参数无效：$k"}
        $m[$k]=$found[0].Tag
    }
    if (-not $m.Count) {throw '方案为空。'}
    $m
}
function Refresh-Schemes {
    $script:SavedSchemes=@()
    $items=Read-LocalJson $script:SchemePath
    foreach ($item in @($items)) {
        if ($item -and $item.Name -is [string] -and $item.Name.Length -le 80 -and $item.Values) { try {$null=Get-SchemeValues $item.Values; $script:SavedSchemes+=@($item)}catch{} }
    }
    $ui.SchemeList.ItemsSource=$script:SavedSchemes
}
function Preview-Scheme($name,$values) {
    $m=Get-SchemeValues $values
    $script:SchemeSelected=$m
    $labels=@{Transport='传输协议';Gpu='GPU 硬件渲染';Encode='H.264 硬件编码';Chroma='AVC444';Wddm='WDDM';Frame='帧率';KeepAlive='连接保活';ResolutionLimit='最大分辨率';ClientUdp='客户端 UDP'}
    $lines=@("方案：$name",'仅载入编辑器，需分别应用相关设置。','兼容性：逐项验证当前 Windows 策略字段；不支持项会拒绝载入。','')
    foreach($k in $m.Keys){
        $label=if($labels[$k]){$labels[$k]}elseif($script:Advanced[$k]){$script:Advanced[$k].Label}else{$k}
        $item=@($ui[$k].Items|Where-Object {($null -eq $m[$k] -and $null -eq $_.Tag) -or ($null -ne $m[$k] -and $null -ne $_.Tag -and [string]$_.Tag -ceq [string]$m[$k])})[0]
        $lines+=("$label : "+[string]$item.Content)
    }
    $ui.SchemeReport.Text=$lines -join $nl
}
function Stage-Scheme {
    if (-not $script:SchemeSelected) {throw '请先预览方案。'}
    foreach($k in $script:SchemeSelected.Keys){if($ui[$k].IsEnabled){Select-Value $ui[$k] $script:SchemeSelected[$k]}}
    $ui.MainTabs.SelectedIndex=1;Show-HostSection 'Graphics';Update-DirtyBadge
}
function Save-Scheme {
    $name=$ui.SchemeName.Text.Trim();if(-not $name -or $name.Length -gt 80){throw '请输入 1–80 字符的方案名称。'}
    if (@($script:SavedSchemes|Where-Object Name -eq $name).Count -and -not (Confirm-Action '覆盖同名方案？')){return}
    $item=[pscustomobject]@{Schema=1;Name=$name;Saved=(Get-Date -Format 'yyyy-MM-dd HH:mm');AppVersion=$script:AppVersion;Values=(Get-EditablePolicyValues)}
    $all=@($script:SavedSchemes|Where-Object Name -ne $name)+@($item)
    Write-LocalJson $script:SchemePath $all;Refresh-Schemes
}
function Import-Scheme {
    $d=New-Object Microsoft.Win32.OpenFileDialog;$d.Filter='MyRDP 方案 (*.json)|*.json'
    if(-not $d.ShowDialog($window)){return}
    $item=Read-LocalJson $d.FileName
    if(-not $item.Name -or $item.Name -isnot [string] -or $item.Name.Length -gt 80 -or -not $item.Values){throw '不是有效的 MyRDP 方案。'}
    if($item.Schema -and [int]$item.Schema -gt 1){throw '此方案来自更新版本，当前版本不支持。'}
    $m=Get-SchemeValues $item.Values
    if (@($script:SavedSchemes|Where-Object Name -eq $item.Name).Count -and -not (Confirm-Action '覆盖同名方案？')){return}
    $entry=[pscustomobject]@{Schema=1;Name=$item.Name;Saved=(Get-Date -Format 'yyyy-MM-dd HH:mm');AppVersion=$script:AppVersion;Values=$m}
    Write-LocalJson $script:SchemePath (@($script:SavedSchemes|Where-Object Name -ne $entry.Name)+@($entry));Refresh-Schemes;Preview-Scheme $entry.Name $m
}
function Export-Scheme {
    $item=$ui.SchemeList.SelectedItem;if(-not $item){throw '请选择已保存方案。'}
    $d=New-Object Microsoft.Win32.SaveFileDialog;$d.Filter='MyRDP 方案 (*.json)|*.json';$d.FileName='MyRDP-Scheme.json'
    if($d.ShowDialog($window)){[IO.File]::WriteAllText($d.FileName,(ConvertTo-Json -InputObject $item -Depth 8),[Text.Encoding]::UTF8)}
}
function Get-HealthRows {
    $port=Get-RdpPort;$deny=Get-RegValue $ts 'fDenyTSConnections';$svc=Get-Service TermService -ErrorAction SilentlyContinue
    $rows=@()
    $rows+=[pscustomobject]@{Title='远程桌面开关';State=$(if($deny -eq 0){'正常'}elseif($deny -eq 1){'建议检查'}else{'未确认'});Advice=$(if($deny -eq 0){'已启用；不代表外部可达。'}else{'仅作为控制端时可保持关闭。'});Target='RemoteAccess'}
    $rows+=[pscustomobject]@{Title='远程桌面服务';State=$(if($svc -and $svc.Status -eq 'Running'){'正常'}elseif($deny -eq 0){'建议检查'}else{'未确认'});Advice='查看服务运行状态，不自动启动。';Target='RemoteAccess'}
    $tcp=@(Get-NetTCPConnection -LocalPort $port -State Listen -ErrorAction SilentlyContinue)
    $udp=@(Get-NetUDPEndpoint -LocalPort $port -ErrorAction SilentlyContinue)
    $rows+=[pscustomobject]@{Title='TCP 监听';State=$(if($tcp.Count){'正常'}elseif($deny -eq 0){'建议检查'}else{'未确认'});Advice="端口 $port，监听端点 $($tcp.Count)；不代表外部可达。";Target='ListenPort'}
    $rows+=[pscustomobject]@{Title='UDP 绑定';State=$(if($udp.Count){'正常'}else{'未确认'});Advice="绑定端点 $($udp.Count)；不是会话 UDP 协议证据。";Target='Transport'}
    foreach($key in @('Gpu','Encode','Chroma','Wddm')){
        $v=Get-RegValue $policy $hostFields[$key]
        $label=@{Gpu='GPU 渲染';Encode='H.264 硬件编码';Chroma='AVC444';Wddm='WDDM'}[$key]
        $rows+=[pscustomobject]@{Title=$label;State=$(if($v -eq 1){'正常'}elseif($v -eq 0){'建议检查'}else{'未确认'});Advice=$(if($v -eq 1){'策略已启用；实际使用需会话证据。'}elseif($v -eq 0){'策略已禁用，按设备及用途决定是否启用。'}else{'系统默认，不代表未启用。'});Target=$key}
    }
    $v=Get-RegValue $client 'fClientDisableUDP'
    $rows+=[pscustomobject]@{Title='控制端 UDP';State=$(if($v -eq 1){'建议检查'}elseif($v -eq 0){'正常'}else{'未确认'});Advice=$(if($v -eq 1){'策略仅允许 TCP。'}else{'未明确禁用 UDP；协商结果需验证。'});Target='ClientUdp'}
    $v=Get-RegValue $policy 'UserAuthentication'
    $rows+=[pscustomobject]@{Title='NLA 安全策略';State=$(if($v -eq 1){'正常'}elseif($v -eq 0){'建议检查'}else{'未确认'});Advice='建议要求网络级身份验证；系统默认需核实。';Target='Nla'}
    $os=Get-CimInstance Win32_OperatingSystem -ErrorAction SilentlyContinue;$edition=(Get-ItemProperty 'HKLM:\SOFTWARE\Microsoft\Windows NT\CurrentVersion' -ErrorAction SilentlyContinue).EditionID;$isHomeEdition=($edition -match 'Core|Home')
    $rows+=[pscustomobject]@{Title='Windows 远程主机版本';State=$(if($isHomeEdition){'建议检查'}elseif($os){'正常'}else{'未确认'});Advice=$(if($isHomeEdition){'此 Windows 版本通常不能作为内置 RDP 主机；请核对版本能力。'}elseif($os){$os.Caption+' / '+$edition}else{'无法读取系统版本。'});Target='RemoteAccess'}
    $cpu=Get-CimInstance Win32_Processor -ErrorAction SilentlyContinue|Select-Object -First 1;$memory=Get-CimInstance Win32_OperatingSystem -ErrorAction SilentlyContinue;$gpu=@(Get-CimInstance Win32_VideoController -ErrorAction SilentlyContinue|Select-Object -ExpandProperty Name)
    $rows+=[pscustomobject]@{Title='硬件环境';State=$(if($cpu -and $memory){'正常'}else{'未确认'});Advice="CPU：$($cpu.Name)（逻辑处理器 $($cpu.NumberOfLogicalProcessors)）；内存：$([math]::Round($memory.TotalVisibleMemorySize/1MB,1)) GB；GPU：$(if($gpu.Count){$gpu -join ' / '}else{'未读取到'})。仅用于方案参考，不代表编码器能力。";Target='Graphics'}
    $rows
}
function Refresh-Health {
    $rows=@(Get-HealthRows);$ui.HealthGrid.ItemsSource=$rows
    $ui.HealthEmptyState.Visibility='Collapsed';$ui.HealthResultsPanel.Visibility='Visible'
    $ui.HealthOK.Text=[string]@($rows|Where-Object State -eq '正常').Count
    $ui.HealthWarn.Text=[string]@($rows|Where-Object State -eq '建议检查').Count
    $ui.HealthUnknown.Text=[string]@($rows|Where-Object State -eq '未确认').Count
    $ui.HealthTime.Text='检测时间：'+(Get-Date -Format 'yyyy-MM-dd HH:mm:ss')+' · 检查项仅说明本机状态，不等同于端到端连接质量。'
    $ui.OverviewHealth.Text=if(@($rows|Where-Object State -eq '建议检查').Count -eq 0){'未发现需要立即处理的本机配置项'}else{"有 $(@($rows|Where-Object State -eq '建议检查').Count) 项建议检查"}
}
function Refresh-SystemConfiguration {
    Invoke-SystemCacheRefresh {
        Read-HostSettings
        Read-ClientSettings
        Initialize-Advanced
        Check-Host
        Refresh-Health
        Update-Overview
    }
}
$script:SearchEntries=@(
    @('WDDM 图形驱动','Wddm',1,'Graphics'),@('GPU 硬件渲染','Gpu',1,'Graphics'),@('H.264 硬件编码','Encode',1,'Graphics'),@('AVC444','Chroma',1,'Graphics'),@('帧率 FPS','Frame',1,'Graphics'),@('压缩策略','Compression',1,'Graphics'),@('传输协议 UDP TCP','Transport',1,'Connection'),@('远程桌面开关','RemoteAccess',1,'Connection'),@('端口','ListenPort',1,'Connection'),@('连接保活','KeepAlive',1,'Connection'),@('会话时限','IdleLimit',1,'Session'),@('NLA 安全','Nla',1,'Security'),@('电源计划 睡眠','PowerPlan',1,'Power'),@('控制端 UDP','ClientUdp',2,'Records'),@('分辨率','Resolution',2,'Display'),@('资源重定向','RedirectClipboard',2,'Resources'),@('网络诊断','NetStart',3,''),@('主题','AppTheme',6,''),@('软件更新','CheckUpdate',6,'')
)
function Locate-Setting($entry){
    if(-not $entry){return}
    $ui.MainTabs.SelectedIndex=[int]$entry[2]
    if($entry[2] -eq 1){Show-HostSection $entry[3]}
    if($entry[2] -eq 2){Show-ClientSection $entry[3]}
    $window.UpdateLayout();$ui[$entry[1]].BringIntoView();$ui[$entry[1]].Focus()|Out-Null
}
function Find-Setting {
    $q=$ui.GlobalSearch.Text.Trim();if(-not $q){return}
     $e=$null;foreach($entry in $script:SearchEntries){if($entry[0].IndexOf($q,[StringComparison]::OrdinalIgnoreCase) -ge 0){$e=$entry;break}}
    if(-not $e){throw '没有匹配设置。可输入帧率、端口、分辨率等关键词。'}
    Locate-Setting $e
}
function Save-SamplesCsv($samples,$filename) {
    if(-not @($samples).Count){throw '没有采样数据。'}
    $d=New-Object Microsoft.Win32.SaveFileDialog;$d.Filter='CSV 文件 (*.csv)|*.csv';$d.FileName=$filename
    if($d.ShowDialog($window)){$samples|Export-Csv -LiteralPath $d.FileName -Encoding UTF8 -NoTypeInformation}
}
$script:UpdateWorker={
    param($repo,$local)
    $ErrorActionPreference='Stop';[Net.ServicePointManager]::SecurityProtocol=[Net.SecurityProtocolType]::Tls12
    $j=Invoke-RestMethod -Uri "https://api.github.com/repos/$repo/contents/RDP-Panel.ps1?ref=main" -Headers @{'User-Agent'='MyRDP';Accept='application/vnd.github+json'} -TimeoutSec 15
    if($j.type -ne 'file' -or $j.path -cne 'RDP-Panel.ps1' -or $j.encoding -ne 'base64' -or $j.sha -notmatch '^[0-9a-fA-F]{40}$' -or $j.size -lt 3 -or $j.size -gt 900000){throw '更新文件信息异常'}
    [byte[]]$bytes=[Convert]::FromBase64String($j.content)
    if($bytes.Length -ne $j.size -or $bytes[0] -ne 239 -or $bytes[1] -ne 187 -or $bytes[2] -ne 191){throw 'Invalid size or encoding'}
    $sha=[Security.Cryptography.SHA1]::Create()
    try{$hash=[BitConverter]::ToString($sha.ComputeHash([byte[]]([Text.Encoding]::ASCII.GetBytes("blob $($bytes.Length)"+[char]0)+$bytes))).Replace('-','')}finally{$sha.Dispose()}
    if($hash -ine $j.sha){throw '更新文件完整性校验失败'}
    $src=[Text.Encoding]::UTF8.GetString($bytes,3,$bytes.Length-3);$m=[regex]::Match($src,'(?m)^\$script:AppVersion\s*=\s*''(\d+\.\d+\.\d+)''\s*$')
    if(-not $m.Success){throw '无法识别更新版本'}
    $tokens=$null;$errors=$null;[void][Management.Automation.Language.Parser]::ParseInput($src,[ref]$tokens,[ref]$errors)
    if($errors.Count){throw '更新脚本语法校验失败'}
    [pscustomobject]@{Version=[version]$m.Groups[1].Value;Bytes=$bytes;BlobSha=$j.sha;Size=$bytes.Length}
}
function Begin-UpdateCheck {
    if($script:Workers.ContainsKey('update')){return}
    $script:Release=$null;$ui.InstallUpdate.IsEnabled=$false;$ui.UpdateReport.Text='正在后台检查更新…'
    Start-SamplerJob 'update' $script:UpdateWorker @($repo,$script:AppVersion)
}
$ui.HealthRefresh.Add_Click({Invoke-Ui '重新检测系统配置' {Refresh-SystemConfiguration}})
$ui.HealthLocate.Add_Click({$r=$ui.HealthGrid.SelectedItem;if($r){$e=$null;foreach($entry in $script:SearchEntries){if($entry[1] -eq $r.Target){$e=$entry;break}};Locate-Setting $e}})
$ui.HealthPreset.Add_Click({$ui.MainTabs.SelectedIndex=1;Show-HostSection 'Graphics'})
$ui.SchemePreview.Add_Click({Invoke-Ui '预览方案' {$item=$ui.SchemeBuiltins.SelectedItem;if($item){Preview-Scheme $item.Label $item.Values}}})
$ui.SchemeSave.Add_Click({Invoke-Ui '保存方案' {Save-Scheme}})
$ui.SchemeLoad.Add_Click({Invoke-Ui '预览自定义方案' {$item=$ui.SchemeList.SelectedItem;if($item){Preview-Scheme $item.Name $item.Values}}})
$ui.SchemeDelete.Add_Click({Invoke-Ui '删除方案' {$item=$ui.SchemeList.SelectedItem;if($item -and (Confirm-Action ('删除方案 '+$item.Name+'？不会修改系统。'))){Write-LocalJson $script:SchemePath @($script:SavedSchemes|Where-Object Name -ne $item.Name);Refresh-Schemes}}})
$ui.SchemeImport.Add_Click({Invoke-Ui '导入方案' {Import-Scheme}})
$ui.SchemeExport.Add_Click({Invoke-Ui '导出方案' {Export-Scheme}})
$ui.SchemeStage.Add_Click({Invoke-Ui '载入方案' {Stage-Scheme}})
$ui.SchemeCompare.Add_Click({Invoke-Ui '比较方案' {$item=$ui.SchemeList.SelectedItem;if(-not $item){throw '请选择方案。'};$saved=Get-SchemeValues $item.Values;$current=Get-EditablePolicyValues;$diff=@('方案与当前编辑值差异：');foreach($key in $saved.Keys){if([string]$saved[$key] -cne [string]$current[$key]){$diff+=($key+': 当前 '+$current[$key]+' → 方案 '+$saved[$key])}};if($diff.Count -eq 1){$diff+='没有差异。'};$ui.SchemeReport.Text=$diff -join $nl}})
function Update-PageHeader {
    $titles=@('概览','被控端设置','控制端设置','网络诊断','会话诊断','配置方案','设置')
    $index=[int]$ui.MainTabs.SelectedIndex
    if($index -ge 0 -and $index -lt $titles.Count){$ui.PageTitle.Text=$titles[$index]}
    if($script:SidebarSettingsButton){$active=$index -eq 6;$script:SidebarSettingsButton.Tag=[bool]$active;$script:SidebarSettingsButton.SetResourceReference([Windows.Controls.Control]::BackgroundProperty,$(if($active){'ThemeHover'}else{'ThemeNavBg'}));$script:SidebarSettingsButton.SetResourceReference([Windows.Controls.Control]::ForegroundProperty,$(if($active){'ThemeText'}else{'ThemeNavText'}))}
    if($ui.SearchPanel){$ui.SearchPanel.Visibility='Collapsed'}
}
$ui.MainTabs.Add_SelectionChanged({
    param($sender,$e)
    if($e.OriginalSource -ne $sender){return}
    Update-PageHeader
})
Update-PageHeader
$ui.SearchToggle.Add_Click({
    if($ui.SearchPanel.Visibility -eq 'Visible'){$ui.SearchPanel.Visibility='Collapsed'}
    else{$ui.SearchPanel.Visibility='Visible';$window.Dispatcher.BeginInvoke([Action]{$ui.GlobalSearch.Focus()})|Out-Null}
})
$ui.WindowMinimize.Add_Click({$window.WindowState=[Windows.WindowState]::Minimized})
$ui.WindowMaximize.Add_Click({
    if($window.WindowState -eq [Windows.WindowState]::Maximized){$window.WindowState=[Windows.WindowState]::Normal}
    else{$window.WindowState=[Windows.WindowState]::Maximized}
})
$window.Add_StateChanged({
    if($window.WindowState -eq [Windows.WindowState]::Maximized){$ui.WindowMaximizeGlyph.Text=[string][char]0xE923;$ui.WindowMaximize.ToolTip='还原'}
    else{$ui.WindowMaximizeGlyph.Text=[string][char]0xE922;$ui.WindowMaximize.ToolTip='最大化'}
})
$ui.WindowClose.Add_Click({$window.Close()})
$ui.GlobalFind.Add_Click({Invoke-Ui '定位设置' {Find-Setting;$ui.SearchPanel.Visibility='Collapsed'}})
$ui.GlobalSearch.Add_PreviewKeyDown({
    if($_.Key -eq [Windows.Input.Key]::Return){$_.Handled=$true;Invoke-Ui '定位设置' {Find-Setting;$ui.SearchPanel.Visibility='Collapsed'}}
    elseif($_.Key -eq [Windows.Input.Key]::Escape){$ui.SearchPanel.Visibility='Collapsed';$_.Handled=$true}
})
$window.Add_PreviewKeyDown({
    if($_.Key -eq [Windows.Input.Key]::K -and ([Windows.Input.Keyboard]::Modifiers -band [Windows.Input.ModifierKeys]::Control)){
        $ui.SearchPanel.Visibility='Visible';$window.Dispatcher.BeginInvoke([Action]{$ui.GlobalSearch.Focus()})|Out-Null;$_.Handled=$true
    }elseif($_.Key -eq [Windows.Input.Key]::Escape -and $ui.SearchPanel.Visibility -eq 'Visible'){$ui.SearchPanel.Visibility='Collapsed';$_.Handled=$true}
})
$ui.SaveOsdOptions.Add_Click($saveOsdClick)
$ui.SaveAppPrefs.Add_Click({Invoke-Ui '保存软件设置' {Save-OsdOptions;Save-Preferences;Apply-Theme $script:Preferences.Theme;$window.FontSize=13*$script:Preferences.Zoom/100}})
$ui.OpenDataDir.Add_Click({if(Test-Path -LiteralPath $script:AppDataDir){Start-Process explorer.exe -ArgumentList ('"'+$script:AppDataDir+'"')}})
$ui.OpenAppLog.Add_Click({$logs=@((Join-Path $env:LOCALAPPDATA 'MyRDP\myrdp.log'),(Join-Path $env:LOCALAPPDATA 'MyRDP\launcher.log'))|Where-Object {Test-Path -LiteralPath $_};if($logs.Count){Start-Process notepad.exe -ArgumentList $logs}else{[void][Windows.MessageBox]::Show('尚无运行日志。')}})
$ui.NetCsv.Add_Click({Invoke-Ui '导出网络采样' {Save-SamplesCsv $script:NetSamples 'MyRDP-Network.csv'}})
$ui.LiveCsv.Add_Click({Invoke-Ui '导出会话采样' {Save-SamplesCsv $script:LiveSamples 'MyRDP-Session.csv'}})

$ui.CheckUpdate.Add_Click({ Invoke-Ui '检查更新' { Begin-UpdateCheck } })
$ui.InstallUpdate.Add_Click({
    Invoke-Ui '安装更新' { Install-Update }
    if ($script:Transfer) { $ui.Status.Text='正在等待新版就绪…' }
})
$ui.Machine.Text = "$env:COMPUTERNAME"
$ui.OverviewSummary.Text = '正在准备本机配置…'
$ui.UpdateReport.Text = '点击“检查更新”获取最新版本。发现更新后，点击“安装更新”即可；不会自动安装。'
$ui.OverviewHealth.Text = '尚未检测'
$ui.HealthTime.Text = '点击“重新检测”分析本机 RDP 状态。'
$ui.HostReport.Text = '尚未执行本机检查。'
$ui.HostNotice.Text = '点击“检查”读取端口、防火墙和显卡状态。'
$ui.ClientReport.Text = '暂无检测结果。请先选择一项网络检测。'
$ui.SessionReport.Text = '进入会话诊断后再启动采样。'
$script:OsdSeparate=$false
$script:OsdLogin=$false
try { Init-OsdOptions } catch { $ui.OsdLoginState.Text=$_.Exception.Message }
try { Init-Preferences } catch { $ui.Status.Text='软件偏好读取失败：'+$_.Exception.Message }
$script:StartupStage=0
$script:StartupReady=$false
$script:StartupScheduled=$false
$script:ProductTimer=New-Object Windows.Threading.DispatcherTimer
$script:ProductTimer.Interval=[timespan]::FromSeconds(1)
$script:ProductTimer.Add_Tick({if($script:StartupReady){try{if($script:BarControl){$ui.BarNotice.Text=[string]$script:BarControl.Status};Sync-OsdSwitch;Update-DirtyBadge}catch{}}})
$window.Add_ContentRendered({
    if($script:StartupScheduled){return}
    $script:StartupScheduled=$true
    $script:StartupTimer=New-Object Windows.Threading.DispatcherTimer
    $script:StartupTimer.Interval=[timespan]::FromMilliseconds(120)
    $script:StartupTimer.Add_Tick({
        $script:StartupTimer.Stop()
        try {
            switch($script:StartupStage){
                0 {
                    Read-HostSettings
                    Read-ClientSettings
                    Initialize-Profile
                    Initialize-ProfileExtras
                    $script:ProfileDefaults=Get-ProfileDefaults
                    $script:ProfileEditBaseline=ConvertTo-Json -InputObject $script:ProfileDefaults -Compress
                    Show-ClientSection 'Records'
                    $script:StartupStage=1
                    $ui.Status.Text='正在读取系统策略…'
                }
                1 {
                    try { Initialize-Advanced; Show-HostSection 'Graphics' } catch { $ui.Status.Text='部分高级策略暂不可用：'+$_.Exception.Message }
                    $script:StartupStage=2
                    $ui.Status.Text='正在读取连接记录…'
                }
                2 {
                    try { Refresh-RdpRecords } catch { $ui.ClientReport.Text='连接记录读取失败：'+$_.Exception.Message }
                    $script:StartupStage=3
                    $ui.Status.Text='正在读取当前配置…'
                }
                3 {
                    try { Update-Overview } catch { $ui.OverviewChecked.Text='读取失败，请手动刷新。';$ui.OverviewSummary.Text=$_.Exception.Message }
                    $ui.OverviewHealth.Text='尚未检测'
                    $ui.HealthTime.Text='点击“重新检测”分析本机 RDP 状态。'
                    $script:StartupStage=4
                    $ui.Status.Text='正在准备方案与搜索…'
                }
                4 {
                    try { $script:DirtyBaseline=Get-EditablePolicyValues } catch { $script:DirtyBaseline=@{} }
                    $ui.SchemeBuiltins.ItemsSource=$script:Builtins
                    if($ui.SchemeBuiltins.Items.Count -gt 1){$ui.SchemeBuiltins.SelectedIndex=1}
                    try { Refresh-Schemes } catch { $ui.SchemeReport.Text='方案列表读取失败：'+$_.Exception.Message }
                    foreach($key in $script:Advanced.Keys){
                        $d=$script:Advanced[$key];$exists=$false
                        foreach($entry in $script:SearchEntries){if($entry[1] -eq $key){$exists=$true;break}}
                        if(-not $exists){$script:SearchEntries+=,@($d.Label,$key,1,$d.Group)}
                    }
                    foreach($entry in $script:SearchEntries){[void]$ui.GlobalSearch.Items.Add($entry[0])}
                    $ui.GlobalSearch.Text=''
                    Save-SystemCache
                    $script:StartupReady=$true
                    $ui.Status.Text='就绪'
                    Complete-PanelTransfer
                    try { Initialize-BarControl } catch { Write-AppLog '顶部控制条' $_.Exception.Message; $ui.BarNotice.Text='快捷键暂不可用，请查看运行日志。' }
                    if ($script:OsdSeparate) {
                        try { Start-OsdWatcher } catch { Write-AppLog '独立 OSD' $_.Exception.Message; $ui.Status.Text='独立 OSD 启动失败，请查看运行日志。' }
                    }
                    $ui.DirtyIndicator.Text='无待应用修改'
                    $script:ProductTimer.Start()
                    if($script:Preferences.AutoCheck -and -not $script:Preferences.Pause -and -not $script:DidAutoCheck){
                        $script:UpdateDelayTimer=New-Object Windows.Threading.DispatcherTimer
                        $script:UpdateDelayTimer.Interval=[timespan]::FromSeconds(8)
                        $script:UpdateDelayTimer.Add_Tick({
                            $script:UpdateDelayTimer.Stop()
                            if($script:Preferences.AutoCheck -and -not $script:Preferences.Pause -and -not $script:DidAutoCheck){$script:DidAutoCheck=$true;try{Begin-UpdateCheck}catch{}}
                        })
                        $script:UpdateDelayTimer.Start()
                    }
                    return
                }
            }
            if($script:StartupStage -le 4){$script:StartupTimer.Interval=[timespan]::FromMilliseconds(90);$script:StartupTimer.Start()}
        } catch {
            if ($script:ResumePanel) { exit 1 }
            $ui.Status.Text='初始化部分功能失败：'+$_.Exception.Message
            $ui.DirtyIndicator.Text='部分功能未完成'
            $script:StartupReady=$true
            try { if(-not $script:DirtyBaseline.Count){$script:DirtyBaseline=Get-EditablePolicyValues} } catch {}
            $script:ProductTimer.Start()
        }
    })
    $script:StartupTimer.Start()
})
$script:PanelFrame = [Windows.Threading.DispatcherFrame]::new()
$script:TrayIcon = $null
function Show-PanelFromTray {
    $window.Show()
    if ($window.WindowState -eq 'Minimized') { $window.WindowState = 'Normal' }
    [void]$window.Activate()
    $script:TrayIcon.Visible = $false
}
function Close-Panel {
    $script:ExitRequested = $true
    try { $window.Close() } finally { $script:ExitRequested = $false }
}
function Initialize-PanelTray {
    Add-Type -AssemblyName System.Windows.Forms
    Add-Type -AssemblyName System.Drawing
    $script:TrayMenu = [System.Windows.Forms.ContextMenuStrip]::new()
    try {
        Initialize-SessionOsd
        [MyRDP.Overlay]::AttachSessionMenu($script:TrayMenu)
    } catch { $ui.Status.Text='托盘会话菜单初始化失败：'+$_.Exception.Message }
    $openItem = $script:TrayMenu.Items.Add('显示主窗口')
    $openItem.Add_Click({ Show-PanelFromTray })
    [void]$script:TrayMenu.Items.Add([System.Windows.Forms.ToolStripSeparator]::new())
    $exitItem = $script:TrayMenu.Items.Add('退出 MyRDP')
    $exitItem.Add_Click({ Show-PanelFromTray; Close-Panel })
    if ('MyRDP.Overlay' -as [type]) { [MyRDP.Overlay]::StyleTray($script:TrayMenu) }
    $script:TrayIcon = [System.Windows.Forms.NotifyIcon]::new()
    $script:TrayIcon.Text = 'MyRDP'
    $script:TrayIcon.ContextMenuStrip = $script:TrayMenu
    $script:TrayIcon.Icon = [System.Drawing.SystemIcons]::Application
    try {
        # Wrap the embedded 64x64 PNG in a single-image ICO directory.
        $png = [Convert]::FromBase64String($script:AppIconPngBase64)
        $header = [byte[]](0,0,1,0,1,0,64,64,0,0,1,0,32,0)
        $ico = $header + [BitConverter]::GetBytes([int]$png.Length) + [BitConverter]::GetBytes([int]22) + $png
        $script:TrayStream = [IO.MemoryStream]::new([byte[]]$ico)
        $script:TrayImage = [System.Drawing.Icon]::new($script:TrayStream)
        $script:TrayIcon.Icon = $script:TrayImage
    } catch {}
    $script:TrayIcon.Add_MouseClick({
        param($sender,$eventArgs)
        if ($eventArgs.Button -eq 'Left') { Show-PanelFromTray }
    })
}
function Test-PanelDirty {
    return ((Get-DirtyCount) -gt 0 -or ($script:ProfileEditBaseline -and (ConvertTo-Json -InputObject (Get-ProfileDefaults) -Compress) -cne $script:ProfileEditBaseline))
}
$window.Add_Closing({
    param($sender,$e)
    if ($script:TransferComplete) { return }
    if ($script:Transfer) { $e.Cancel=$true; return }
    if (-not $script:ExitRequested) {
        $e.Cancel = $true
        try {
            if (-not $script:TrayIcon) { Initialize-PanelTray }
            $script:TrayIcon.Visible = $true
            # Hide only after WPF has finished cancelling the close request.
            [void]$window.Dispatcher.BeginInvoke([Action]{
                if ($script:TrayIcon.Visible) { $window.Hide() }
            })
        } catch {
            $e.Cancel = -not (Confirm-Action '无法创建系统托盘图标，是否直接退出 MyRDP？')
            if ($e.Cancel) { return }
        }
        if ($e.Cancel) { return }
    }
    if($script:StartupReady){
        $dirty=$false
        try { $dirty=Test-PanelDirty } catch {}
        if($dirty -and -not (Confirm-Action '有未应用的策略或未保存的连接配置，仍要关闭？')){$e.Cancel=$true;return}
    }
    try{Save-SystemCache}catch{}
    try{Save-Preferences}catch{}
})
$window.Add_Closed({
    try{$script:ProductTimer.Stop()}catch{}
    try{$script:StartupTimer.Stop()}catch{}
    try{$script:UpdateDelayTimer.Stop()}catch{}
})
# A modal ShowDialog loop would end as soon as the panel is hidden.
$window.Add_Closed({ $script:PanelFrame.Continue = $false })
try {
    if ($script:ResumePanel) {
        $window.Opacity=0
        $window.ShowActivated=$false
        $window.ShowInTaskbar=$false
    }
    $window.Show()
    [Windows.Threading.Dispatcher]::PushFrame($script:PanelFrame)
} finally {
    foreach ($resource in @($script:TrayIcon,$script:TrayMenu,$script:TrayImage,$script:TrayStream)) {
        if ($resource) { try { $resource.Dispose() } catch {} }
    }
    try { $script:PanelMutex.ReleaseMutex() } catch {}
    $script:PanelMutex.Dispose()
}
