no-links =
    .text = Ingen lenker
    .tts = Ingen lenker
    .morse = INGEN LENKER

incoming-text =
    .text = { $source } sier: { $body }
    .tts = { $kind ->
        [node] Node { $source } sier: { $body }
       *[callsign] { $source } sier: { $body }
        }
    .morse = { $source } SIER { $body }

peer-connected-local =
    .text = { $peer } tilkoblet
    .tts = { $peer } tilkoblet
    .morse = { $peer } TILKOBLET

peer-disconnected-local =
    .text = { $peer } frakoblet
    .tts = { $peer } frakoblet
    .morse = { $peer } FRAKOBLET

link-status =
    .text = { $count ->
        [1] LENKE { $peer } { $mode ->
            [transceive] SEND MOTTA
            [monitor] LYTT
           *[local] LOKAL
        }
       *[other] { $count } LENKER { $peer } { $mode ->
            [transceive] SEND MOTTA
            [monitor] LYTT
           *[local] LOKAL
        }
    }
    .tts = { $count ->
        [1] Lenke til { $peer }, { $mode ->
            [transceive] sending og mottak
            [monitor] bare lytting
           *[local] lokal
        }
       *[other] { $count } lenker. { $peer }, { $mode ->
            [transceive] sending og mottak
            [monitor] bare lytting
           *[local] lokal
        }
    }
    .morse = { $count ->
        [1] LENKE { $peer } { $mode ->
            [transceive] SEND MOTTA
            [monitor] LYTT
           *[local] LOKAL
        }
       *[other] { $count } LENKER { $peer } { $mode ->
            [transceive] SEND MOTTA
            [monitor] LYTT
           *[local] LOKAL
        }
    }

last-keyed-none =
    .text = Ingen stasjon har sendt ennå
    .tts = Ingen stasjon har sendt ennå
    .morse = INGEN SENDING

last-keyed =
    .text = Node { $peer } sendte sist
    .tts = Node { $peer } sendte sist
    .morse = SISTE TX { $peer }

peer-connected-third-party =
    .text = { $first } KOBLET TIL { $second }
    .tts = { $first } koblet til { $second }
    .morse = { $first } KOBLET TIL { $second }

peer-disconnected-third-party =
    .text = { $first } KOBLET FRA { $second }
    .tts = { $first } koblet fra { $second }
    .morse = { $first } KOBLET FRA { $second }

day-of-week =
    .text = { $day ->
        [sunday] Søndag
        [monday] Mandag
        [tuesday] Tirsdag
        [wednesday] Onsdag
        [thursday] Torsdag
        [friday] Fredag
        *[saturday] Lørdag
    }
    .tts = { $day ->
        [sunday] Søndag
        [monday] Mandag
        [tuesday] Tirsdag
        [wednesday] Onsdag
        [thursday] Torsdag
        [friday] Fredag
        *[saturday] Lørdag
    }
    .morse = { $day ->
        [sunday] SOENDAG
        [monday] MANDAG
        [tuesday] TIRSDAG
        [wednesday] ONSDAG
        [thursday] TORSDAG
        [friday] FREDAG
        *[saturday] LOERDAG
    }

greeting-morning =
    .text = God morgen
    .tts = God morgen
    .morse = GOD MORGEN

greeting-afternoon =
    .text = God ettermiddag
    .tts = God ettermiddag
    .morse = GOD ETTERMIDDAG

greeting-evening =
    .text = God kveld
    .tts = God kveld
    .morse = GOD KVELD

time-announcement =
    .text = { $greeting_text }. Klokken er { $time }.
    .tts = { $greeting_tts }. Klokken er { $time }.
    .morse = { $time }

# The renderer supplies distinct written and spoken clock components. The join
# argument keeps the locale's component order when the controller assembles PCM.
clock-twelve-hour =
    .text = { $clock }
    .tts = { $hour ->
        [tolv] { $period ->
            [am] { $exact_hour ->
                [yes] midnatt
               *[no] tolv
                }
           *[pm] tolv
            }
       *[other] { $hour }
    }{ $join }{ $exact_hour ->
        [yes] presis
       *[no] { $minute }{ $include_seconds ->
            [yes] { $join }og{ $join }{ $second_number ->
                [0] null sekunder
                [1] ett sekund
                [2] to sekunder
                [3] tre sekunder
                [4] fire sekunder
                [5] fem sekunder
                [6] seks sekunder
                [7] sju sekunder
                [8] åtte sekunder
                [9] ni sekunder
               *[other] { $second }{ $join }sekunder
            }
           *[no] { "" }
        }
    }{ $join }{ $period ->
        [am] { $hour ->
            [tolv] { $exact_hour ->
                [yes] { "" }
               *[no] om natten
                }
            [ett] om natten
            [to] om natten
            [tre] om natten
            [fire] om natten
            [fem] om natten
           *[other] om morgenen
            }
       *[pm] { $hour ->
            [tolv] på dagen
            [ett] om ettermiddagen
            [to] om ettermiddagen
            [tre] om ettermiddagen
            [fire] om ettermiddagen
            [fem] om ettermiddagen
           *[other] om kvelden
            }
    }
    .morse = { $clock }

clock-twenty-four-hour =
    .text = { $clock }
    .tts = { $hour ->
        [null] { $exact_hour ->
            [yes] midnatt
           *[no] null
            }
       *[other] { $hour }
    }{ $join }{ $exact_hour ->
        [yes] presis
       *[no] { $minute }{ $include_seconds ->
            [yes] { $join }og{ $join }{ $second }{ $join }{ $second_number ->
                [1] sekund
               *[other] sekunder
            }
           *[no] { "" }
        }
    }
    .morse = { $clock }

clock-padded =
    .text = { $number }
    .tts = null{ $join }{ $number ->
        [0] null
       *[other] { clock-cardinal.tts }
    }
    .morse = { $number }

clock-cardinal =
    .text = { $number }
    .tts = { $number ->
        [0] null
        [1] ett
        [2] to
        [3] tre
        [4] fire
        [5] fem
        [6] seks
        [7] sju
        [8] åtte
        [9] ni
        [10] ti
        [11] elleve
        [12] tolv
        [13] tretten
        [14] fjorten
        [15] femten
        [16] seksten
        [17] sytten
        [18] atten
        [19] nitten
        [20] tjue
        [21] tjueen
        [22] tjueto
        [23] tjuetre
        [24] tjuefire
        [25] tjuefem
        [26] tjueseks
        [27] tjuesju
        [28] tjueåtte
        [29] tjueni
        [30] tretti
        [31] trettien
        [32] trettito
        [33] trettitre
        [34] trettifire
        [35] trettifem
        [36] trettiseks
        [37] trettisju
        [38] trettiåtte
        [39] trettini
        [40] førti
        [41] førtien
        [42] førtito
        [43] førtitre
        [44] førtifire
        [45] førtifem
        [46] førtiseks
        [47] førtisju
        [48] førtiåtte
        [49] førtini
        [50] femti
        [51] femtien
        [52] femtito
        [53] femtitre
        [54] femtifire
        [55] femtifem
        [56] femtiseks
        [57] femtisju
        [58] femtiåtte
        [59] femtini
       *[other] { $number }
    }
    .morse = { $number }

binding-node =
    .text = { $node }
    .tts = Node, { $digits }
    .morse = { $node }

binding-date =
    .text = { $date }
    .tts = { $date }
    .morse = { $date }

binding-time =
    .text = { $clock }
    .tts = { $clock }
    .morse = { $clock }

site-time =
    .text = { $time }
    .tts = Klokken er { $time }.
    .morse = { $time }

site-temperature =
    .text = Temperatur: { $temperature }
    .tts = Temperaturen er { $temperature }.
    .morse = TEMP { $temperature }

site-link-status =
    .text = { $links }
    .tts = { $links }
    .morse = { $links }

site-value-unavailable =
    .text = { $label } utilgjengelig
    .tts = { $label } er utilgjengelig.
    .morse = { $label } IKKE TILG

site-query-unavailable =
    .text = Forespurt måling er utilgjengelig
    .tts = Den forespurte målingen er utilgjengelig.
    .morse = MAALING IKKE TILG

site-meter-report =
    .text = { $label }: { $value }{ $unit }
    .tts = { $label }: { $value }{ $unit }.
    .morse = { $label } { $value }{ $unit }

site-input-active =
    .text = { $label } aktiv
    .tts = { $label } er aktiv.
    .morse = { $label } AKTIV

site-input-inactive =
    .text = { $label } inaktiv
    .tts = { $label } er inaktiv.
    .morse = { $label } INAKTIV

site-unit-volts =
    .text = volt
    .tts = volt
    .morse = V

site-unit-amps =
    .text = ampere
    .tts = ampere
    .morse = A

site-unit-celsius =
    .text = grader celsius
    .tts = grader celsius
    .morse = C

site-unit-watts =
    .text = watt
    .tts = watt
    .morse = W

site-unit-joules =
    .text = joule
    .tts = joule
    .morse = J

site-unit-rpm =
    .text = omdr./min.
    .tts = omdreininger per minutt
    .morse = omdr./min.

site-unit-percent =
    .text = prosent
    .tts = prosent
    .morse = PROSENT

loop-rejected =
    .text = Lenke til node { $node } avvist: ville danne en sløyfe
    .tts = Tilkobling til { $node } avvist for å unngå en lenkesløyfe.
    .morse = LENKE TIL { $node } AVVIST SLOEYFE

remote-command-unsupported =
    .text = Node { $node } støtter ikke fjernkommandoer
    .tts = { $node } støtter ikke fjernkommandoer.
    .morse = Node { $node } stoetter ikke fjernkommandoer

echo-peer-identity =
    .text = { $mode ->
        [callsign] { $callsign }
        [both] node { $node } { $callsign }
       *[node] node { $node }
    }
    .tts = { $mode ->
        [callsign] { $callsign }
        [both] node { $node } { $callsign }
       *[node] node { $node }
    }
    .morse = { $mode ->
        [callsign] { $callsign }
        [both] NODE { $node } { $callsign }
       *[node] NODE { $node }
    }

priority-group-selected =
    .text = { $group }: node { $peer } tilkoblet
    .tts = { $group }. { $peer } tilkoblet.
    .morse = { $group } NODE { $peer } TILKOBLET

priority-group-unavailable =
    .text = { $group } IKKE TILG
    .tts = { $group } er utilgjengelig.
    .morse = { $group } IKKE TILG

scheduled-link-change =
    .text = { $direction ->
        [connect] Kobler til { $target } om { $time_remaining }
       *[disconnect] Kobler fra { $target } om { $time_remaining }
        }
    .tts = { scheduled-link-change.text }
    .morse = { $direction ->
        [connect] LENKE TIL { $target } OM { $time_remaining }
       *[disconnect] FRA { $target } OM { $time_remaining }
        }

repeater-timed-out =
    .text = Repeaterens sendetid utløp etter { $duration }.
    .tts = Repeaterens sendetid utløp etter { $duration }.
    .morse = SENDETID UTLOEPT ETTER { $duration }

repeater-timeout-cleared =
    .text = Repeateren kan sende igjen.
    .tts = Repeateren kan sende igjen.
    .morse = SENDING OK IGJEN

duration-unit =
    .text = { $unit ->
        [month] { $count ->
            [one] { $count } måned
           *[other] { $count } måneder
            }
        [week] { $count ->
            [one] { $count } uke
           *[other] { $count } uker
            }
        [day] { $count ->
            [one] { $count } dag
           *[other] { $count } dager
            }
        [hour] { $count ->
            [one] { $count } time
           *[other] { $count } timer
            }
        [minute] { $count ->
            [one] { $count } minutt
           *[other] { $count } minutter
            }
       *[second] { $count ->
            [one] { $count } sekund
           *[other] { $count } sekunder
            }
        }
    .tts = { duration-unit.text }
    .morse = { $count }{ $unit ->
        [month] M
        [week] W
        [day] D
        [hour] H
        [minute] M
       *[second] S
        }

duration-join =
    .text = { $position ->
        [last] { $head } og { $tail }
       *[more] { $head }, { $tail }
        }
    .tts = { duration-join.text }
    .morse = { $head } { $tail }

parrot-levels =
    .text = Toppnivå { $peak_dbfs } dBFS. Effektivnivå { $rms_dbfs } dBFS.
    .tts = Toppnivå { $peak_dbfs } dBFS. Effektivnivå { $rms_dbfs } dBFS.
    .morse = TOPP { $peak_dbfs } DBFS RMS { $rms_dbfs } DBFS
pad-test-empty =
    .text = ingen sifre
    .tts = ingen sifre
    .morse = INGEN SIFRE
pad-test-overflow =
    .text = for mange sifre
    .tts = for mange sifre
    .morse = FOR MANGE SIFRE
dtmf-symbol =
    .text = { $symbol }
    .tts = { $kind ->
        [star] stjerne
        [pound] firkant
       *[other] { $symbol }
        }
    .morse = { $kind ->
        [star] STJERNE
        [pound] FIRKANT
       *[other] { $symbol }
        }

# Remote-base results. Selector numbers are stable machine identifiers.
remote-applied =
    .text = { remote-applied.tts }
    .tts = Fjernkommandoen ble utført.
    .morse = FJERN OK
remote-error =
    .text = { remote-error.tts }
    .tts = { $reason ->
        [busy] Fjernradioen er opptatt. Prøv igjen.
        [stopped] Fjernradioen er utilgjengelig.
        [stale_source] Fjernkommandoen ble avbrutt.
       *[rejected] Fjernkommandoen mislyktes. Feil { $code }.
        }
    .morse = FJERN { $reason ->
        [busy] OPPTATT
        [stopped] STOPP
        [stale_source] AVBR
       *[rejected] FEIL { $code }
        }
remote-unit =
    .text = { remote-unit.tts }
    .tts = { $units ->
        [1] hertz
        [2] milliwatt
        [3] D C S
        [4] desibel
        [5] ord per minutt
        [6] forhold
       *[0] { "" }
        }
    .morse = { $units ->
        [1] HZ
        [2] MW
        [3] DCS
        [4] DB
        [5] WPM
        [6] FORH
       *[0] { "" }
        }
remote-setting-name =
    .text = { remote-setting-name.tts }
    .tts = { $selector ->
        [1] Mottaksfrekvens
        [2] Sendefrekvens
        [3] Modus
        [4] Passbåndbredde
        [5] V F O for mottak
        [6] V F O for sending
        [7] Splitt
        [8] Repeaterforskyvning
        [9] Fininnstilling av mottak
        [10] Fininnstilling av sending
        [11] Sendereffekt
        [12] C T C S S for sending
        [13] C T C S S for mottak
        [14] D C S for sending
        [15] D C S for mottak
        [16] C T C S S-koding
        [17] C T C S S-dekoding
        [20] Sendeknapp
        [21] Bærebølgedeteksjon
        [100] Lydforsterkning
        [101] Radiofrekvensforsterkning
        [102] Mikrofonforsterkning
        [103] Støysperre
        [104] Kompresjon
        [105] Automatisk forsterkningsregulering
        [106] Mellomfrekvensforskyvning
        [107] Forforsterker
        [108] Dempeledd
        [109] Støyreduksjon
        [110] Notchfilter
        [111] Nøklingshastighet
        [200] Antenne
        [300] Impulsstøysperre
        [301] Støyreduksjon aktiv
        [302] Automatisk notchfilter
        [303] Manuelt notchfilter
        [304] Kompressor aktiv
        [305] Antennetuner aktiv
        [306] Medlytting
        [307] Fininnstilling mottak aktiv
        [308] Fininnstilling sending aktiv
        [400] Kodingskilde
        [401] Signalkilde for dekoding
        [402] Programmeringskilde for dekoding
        [403] Invertert D C S ved sending
        [404] Invertert D C S ved mottak
       *[other] Innstilling { $selector }
        }
    .morse = INNST { $selector }
remote-value =
    .text = { remote-value.tts }
    .tts = { remote-setting-name.tts }: { $value } { remote-unit.tts }.
    .morse = { remote-setting-name.morse } { $value } { remote-unit.morse }
remote-state =
    .text = { remote-state.tts }
    .tts = { $state ->
        [requested] Forespurte innstillinger.
        [applied] Anvendte innstillinger.
        [observed] Avleste innstillinger.
       *[memory] Minneinnstillinger.
        } { $available ->
        [0] Utilgjengelig.
       *[1] { "" }
        }
    .morse = { $state ->
        [requested] FORESP
        [applied] ANV
        [observed] AVL
       *[memory] MIN
        } { $available ->
        [0] N A
       *[1] { "" }
        }
remote-field-name =
    .text = { remote-field-name.tts }
    .tts = { $field ->
        [rx_hz] Mottaksfrekvens i hertz
        [tx_hz] Sendefrekvens i hertz
        [mode] Modus
        [bandwidth_hz] Passbånd i hertz
        [rx_vfo] V F O for mottak
        [tx_vfo] V F O for sending
        [split] Splitt aktiv
        [offset_hz] Forskyvning i hertz
        [rit_hz] Fininnstilling mottak i hertz
        [rit_enabled] Fininnstilling mottak aktiv
        [xit_hz] Fininnstilling sending i hertz
        [xit_enabled] Fininnstilling sending aktiv
        [power_mw] Effekt i milliwatt
        [channel] Kanal
        [encode_source] Koderkilde
        [encode_control_source] Styringskilde for koder
        [encode_enabled] Koder aktiv
        [encode_ctcss_tenths_hz] C T C S S-kodingsfrekvens i hertz
        [encode_dcs_bits] D C S-kode for koding
        [encode_inverted] Koding invertert
        [decode_source] Dekoderkilde
        [decode_control_source] Styringskilde for dekoder
        [decode_enabled] Dekoder aktiv
        [decode_ctcss_tenths_hz] C T C S S-dekodingsfrekvens i hertz
        [decode_dcs_bits] D C S-kode for dekoding
        [decode_inverted] Dekoding invertert
        [tx_inhibited] Sending sperret
        [receive_permitted] Mottak tillatt
        [serviced_ptt] Anvendt sendeknappstatus
        [running] Skanning pågår
        [paused] Skanning satt på pause
        [list] Skanneliste
        [activity_hold] Skannestopp ved aktivitet
        [direction] Skanneretning
        [priority] Prioritetsminne
        [failed_memory] Minne som feilet
        [last_error] Siste skannefeil
        [deadline_ms] Tid til neste handling i millisekunder
        [skipped] Oppføringer hoppet over
        [dwell_ms] Oppholdstid i millisekunder
        [resume_delay_ms] Ventetid før gjenopptak i millisekunder
       *[memory] Gjeldende minne
        }
    .morse = { $field ->
        [rx_hz] RX HZ
        [tx_hz] TX HZ
        [mode] MODE
        [bandwidth_hz] BW HZ
        [rx_vfo] RX VFO
        [tx_vfo] TX VFO
        [split] SPLIT
        [offset_hz] OFFSET HZ
        [rit_hz] RIT HZ
        [rit_enabled] RIT
        [xit_hz] XIT HZ
        [xit_enabled] XIT
        [power_mw] PWR MW
        [channel] CH
        [encode_source] ENC SRC
        [encode_control_source] ENC CTRL
        [encode_enabled] ENC
        [encode_ctcss_tenths_hz] ENC HZ
        [encode_dcs_bits] ENC DCS
        [encode_inverted] ENC INV
        [decode_source] DEC SRC
        [decode_control_source] DEC CTRL
        [decode_enabled] DEC
        [decode_ctcss_tenths_hz] DEC HZ
        [decode_dcs_bits] DEC DCS
        [decode_inverted] DEC INV
        [tx_inhibited] TX INH
        [receive_permitted] RX OK
        [serviced_ptt] PTT SET
        [running] SCAN
        [paused] PAUSE
        [list] LIST
        [activity_hold] HOLD
        [direction] DIR
        [priority] PRI
        [failed_memory] FAIL MEM
        [last_error] SCAN ERR
        [deadline_ms] NEXT MS
        [skipped] SKIP
        [dwell_ms] DWELL MS
        [resume_delay_ms] RESUME MS
       *[memory] MIN
        }
remote-field-value =
    .text = { remote-field-value.tts }
    .tts = { $field ->
        [mode] { $enum ->
            [1] F M
            [2] A M
            [3] Øvre sidebånd
            [4] Nedre sidebånd
           *[other] { $value }
            }
        [encode_source] { $enum ->
            [1] Kontrollerens D S P
            [2] Ekstern
            [3] Radio
           *[other] { $value }
            }
        [decode_source] { $enum ->
            [1] Kontrollerens D S P
            [2] Ekstern
            [3] Radio
           *[other] { $value }
            }
       *[other] { $value }
        }
    .morse = { $field ->
        [mode] { $enum ->
            [1] FM
            [2] AM
            [3] USB
            [4] LSB
           *[other] { $value }
            }
       *[other] { $value }
        }
remote-field =
    .text = { remote-field.tts }
    .tts = { remote-field-name.tts } { $available ->
        [0] utilgjengelig
       *[1] { remote-field-value.tts }
        }.
    .morse = { remote-field-name.morse } { $available ->
        [0] N A
       *[1] { remote-field-value.morse }
        }
remote-entry =
    .text = { remote-entry.tts }
    .tts = { $catalog ->
        [memories] Minne
       *[scans] Skanneliste
        } { $selector }, { $name }.
    .morse = { $catalog ->
        [memories] MIN
       *[scans] SCAN
        } { $selector } { $name }
remote-capability =
    .text = { remote-capability.tts }
    .tts = { remote-setting-name.tts }, kode { $selector }. Les { $read }, skriv { $write }. { $minimum } til { $maximum } { remote-unit.tts }, { $places } desimaler.
    .morse = SET { $selector } R { $read } W { $write } MIN { $minimum } MAX { $maximum } { remote-unit.morse } DP { $places }
remote-choice =
    .text = { remote-choice.tts }
    .tts = Kode { $selector }, valg { $value }.
    .morse = SET { $selector } VAL { $value }
remote-empty =
    .text = { remote-empty.tts }
    .tts = Ingen flere { $catalog ->
        [capabilities] innstillinger
        [memories] minner
       *[scans] skannelister
        }.
    .morse = SLUTT { $catalog ->
        [capabilities] SET
        [memories] MIN
       *[scans] SCAN
        }

dtmf-macro-stopped =
    .text = Kommandosekvensen stoppet
    .tts = Kommandosekvensen stoppet
    .morse = MAKRO STOPPET

phone-authentication =
    .text = { $state ->
        [login] Tast postkassenummeret etterfulgt av firkant
        [password] Tast PIN-koden, så firkant
        [authenticated] Logget inn i postkassen
        [unavailable] Den forespurte handlingen er utilgjengelig
        [failed] Kommandoen mislyktes
       *[retry] Innlogging mislyktes. Tast postkassenummeret og firkant.
        }
    .tts = { $state ->
        [login] Tast postkassenummeret ditt etterfulgt av firkant
        [password] Tast PIN-koden, så firkant
        [authenticated] Logget inn i postkassen
        [unavailable] Den forespurte handlingen er utilgjengelig
        [failed] Kommandoen mislyktes
       *[retry] Innlogging mislyktes. Tast postkassenummeret og firkant.
        }
    .morse = { $state ->
        [login] POSTKASSE FIRKANT
        [password] PIN KODE FIRKANT
        [authenticated] INNLOGGET
        [unavailable] HANDLING IKKE TILG
        [failed] KOMMANDOFEIL
       *[retry] INNLOGGINGSFEIL POSTKASSE FIRKANT
        }

operation-result =
    .text = { operation-result.tts }
    .tts = { $result ->
        [unavailable] Den forespurte handlingen er utilgjengelig
        [muted] Lyd av
        [unmuted] Lyd på
        [failed] Kommandoen mislyktes
       *[completed] Kommando utført
        }
    .morse = { $result ->
        [unavailable] HANDLING IKKE TILG
        [muted] LYD AV
        [unmuted] LYD PAA
        [failed] KOMMANDOFEIL
       *[completed] KOMMANDO OK
        }

phone-dial-failure =
    .text = { phone-dial-failure.tts }
    .tts = { $reason ->
        [busy] Linjen er opptatt.
        [unanswered] Anropet ble ikke besvart.
        [declined] Anropet ble avvist.
       *[failed] Anropet kunne ikke fullføres.
        }
    .morse = ANROPSFEIL

voice-menu =
    .text = { voice-menu.tts }
    .tts = { $state ->
        [mailbox] Tast postkassenummeret etterfulgt av { $terminator }.
        [pin] Tast PIN-koden, så { $terminator }. { voice-menu-back.tts }
        [retry] Innlogging mislyktes. Tast postkassenummeret og { $terminator }.
        [menu] { $voice ->
                [shown] Meldinger: 1. Legg igjen melding: 2.
               *[hidden] { "" }
            } { $phone ->
                [shown] Telefon til radio: 3.
               *[hidden] { "" }
            } { $announcement ->
                [shown] Kunngjøringer: 4.
               *[hidden] { "" }
            } Avslutt med { $terminator }.
        [folders] Innboks: 1. Lagrede: 2. { voice-menu-back.tts }
        [inbox] Spill av: 1. Hopp over: 2. Lagre: 3. Slett: 4. { voice-menu-back.tts }
        [empty] Ingen flere meldinger. { voice-menu-back.tts }
        [destination] Tast mottakerens postkassenummer og { $terminator }. { voice-menu-back.tts }
        [record-rf] Hold sendeknappen inne for opptak. Slipp for å avslutte. { voice-menu-back.tts }
        [record-phone] Snakk etter tonen. Avslutt med { $terminator }. { voice-menu-back.tts }
        [review] Opptak klart. 1 spill av, 2 ta opp på nytt, 3 { $review_action ->
                [send] send
               *[save] lagre
            }. { voice-menu-back.tts }
        [saved] Lagret.
        [full] Meldingslageret er fullt.
        [interval] Intervall i minutter, etterfulgt av { $terminator }. { voice-menu-back.tts }
        [announcement] Ny kunngjøring: 0. Eksisterende: 1. { voice-menu-back.tts }
       *[unavailable] Den forespurte handlingen er utilgjengelig.
        }
    .morse = { $state ->
        [mailbox] Tast postkassenummeret etterfulgt av { $terminator }.
        [pin] TAST PIN KODE SAA { $terminator } { voice-menu-back.morse }
        [retry] Innlogging mislyktes. Tast postkassenummeret og { $terminator }.
        [menu] { $voice ->
                [shown] Meldinger: 1. Legg igjen melding: 2.
               *[hidden] { "" }
            } { $phone ->
                [shown] Telefon til radio: 3.
               *[hidden] { "" }
            } { $announcement ->
                [shown] Kunngjoeringer: 4.
               *[hidden] { "" }
            } Avslutt med { $terminator }.
        [folders] Innboks: 1. Lagrede: 2. { voice-menu-back.morse }
        [inbox] Spill av: 1. Hopp over: 2. Lagre: 3. Slett: 4. { voice-menu-back.morse }
        [empty] Ingen flere meldinger. { voice-menu-back.morse }
        [destination] Tast mottakerens postkassenummer og { $terminator }. { voice-menu-back.morse }
        [record-rf] Hold sendeknappen inne for opptak. Slipp for aa avslutte. { voice-menu-back.morse }
        [record-phone] Snakk etter tonen. Avslutt med { $terminator }. { voice-menu-back.morse }
        [review] Opptak klart. 1 spill av, 2 ta opp paa nytt, 3 { $review_action ->
                [send] send
               *[save] lagre
            }. { voice-menu-back.morse }
        [saved] Lagret.
        [full] Meldingslageret er fullt.
        [interval] Intervall i minutter, etterfulgt av { $terminator }. { voice-menu-back.morse }
        [announcement] NY KUNNGJOERING: 0. Eksisterende: 1. { voice-menu-back.morse }
       *[unavailable] Den forespurte handlingen er utilgjengelig.
        }

voice-menu-back =
    .text = { voice-menu-back.tts }
    .tts = Tilbake: tast { $back } null etterfulgt av { $terminator }.
    .morse = Tilbake: tast { $back } null etterfulgt av { $terminator }.

voice-unread =
    .text = { voice-unread.tts }
    .tts = { $count ->
        [one] { $callsign } har én ny melding.
       *[other] { $callsign } har { $count } nye meldinger.
        }
    .morse = { $count ->
        [one] { $callsign } har en ny melding.
       *[other] { $callsign } har { $count } nye meldinger.
        }

voice-announcement-choice =
    .text = { voice-announcement-choice.tts }
    .tts = { $name }. Neste: 1. Intervall: 2. Nytt opptak: 3. { voice-menu-back.tts }
    .morse = { $name }. Neste: 1. Intervall: 2. Nytt opptak: 3. { voice-menu-back.morse }
