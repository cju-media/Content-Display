{
    "patcher": {
        "fileversion": 1,
        "appversion": {
            "major": 9,
            "minor": 1,
            "revision": 2,
            "architecture": "x64",
            "modernui": 1
        },
        "classnamespace": "box",
        "rect": [
            35.0,
            258.0,
            335.0,
            141.0
        ],
        "openinpresentation": 1,
        "toolbars_unpinned_last_save": 15,
        "title": "Content Display",
        "boxes": [
            {
                "box": {
                    "id": "obj-94",
                    "maxclass": "newobj",
                    "numinlets": 0,
                    "numoutlets": 1,
                    "outlettype": [
                        ""
                    ],
                    "patcher": {
                        "fileversion": 1,
                        "appversion": {
                            "major": 9,
                            "minor": 1,
                            "revision": 2,
                            "architecture": "x64",
                            "modernui": 1
                        },
                        "classnamespace": "box",
                        "rect": [
                            0.0,
                            0.0,
                            1000.0,
                            759.2
                        ],
                        "boxes": [
                            {
                                "box": {
                                    "id": "obj-81",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        ""
                                    ],
                                    "patching_rect": [
                                        50.0,
                                        257.0,
                                        72.0,
                                        22.0
                                    ],
                                    "text": "prepend set"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-77",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        ""
                                    ],
                                    "patching_rect": [
                                        50.0,
                                        229.0,
                                        123.0,
                                        22.0
                                    ],
                                    "text": "tosymbol @separator"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-76",
                                    "maxclass": "message",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        ""
                                    ],
                                    "patching_rect": [
                                        50.0,
                                        196.0,
                                        168.0,
                                        22.0
                                    ],
                                    "text": "rtmp:// $1 /live/content-display"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-52",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        "bang"
                                    ],
                                    "patching_rect": [
                                        50.0,
                                        100.0,
                                        58.0,
                                        22.0
                                    ],
                                    "text": "loadbang"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-37",
                                    "maxclass": "message",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        ""
                                    ],
                                    "patching_rect": [
                                        50.0,
                                        136.0,
                                        123.0,
                                        22.0
                                    ],
                                    "text": "ipconfig getifaddr en0"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-24",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 2,
                                    "outlettype": [
                                        "",
                                        "bang"
                                    ],
                                    "patching_rect": [
                                        50.0,
                                        166.0,
                                        33.0,
                                        22.0
                                    ],
                                    "saved_object_attributes": {
                                        "shell": "(default)"
                                    },
                                    "text": "shell"
                                }
                            },
                            {
                                "box": {
                                    "comment": "",
                                    "id": "obj-91",
                                    "index": 1,
                                    "maxclass": "outlet",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [
                                        50.0,
                                        339.0,
                                        30.0,
                                        30.0
                                    ]
                                }
                            }
                        ],
                        "lines": [
                            {
                                "patchline": {
                                    "destination": [
                                        "obj-76",
                                        0
                                    ],
                                    "source": [
                                        "obj-24",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "obj-24",
                                        0
                                    ],
                                    "source": [
                                        "obj-37",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "obj-37",
                                        0
                                    ],
                                    "source": [
                                        "obj-52",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "obj-77",
                                        0
                                    ],
                                    "source": [
                                        "obj-76",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "obj-81",
                                        0
                                    ],
                                    "source": [
                                        "obj-77",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "obj-91",
                                        0
                                    ],
                                    "source": [
                                        "obj-81",
                                        0
                                    ]
                                }
                            }
                        ]
                    },
                    "patching_rect": [
                        432.0,
                        632.0,
                        90.0,
                        22.0
                    ],
                    "text": "p currentRTMP"
                }
            },
            {
                "box": {
                    "id": "obj-90",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [
                        362.0,
                        658.0,
                        79.0,
                        20.0
                    ],
                    "presentation": 1,
                    "presentation_rect": [
                        5.5,
                        108.0,
                        79.0,
                        20.0
                    ],
                    "text": "RTMP LINK:"
                }
            },
            {
                "box": {
                    "id": "obj-86",
                    "linecount": 2,
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [
                        432.0,
                        658.0,
                        225.0,
                        33.0
                    ],
                    "presentation": 1,
                    "presentation_rect": [
                        76.0,
                        108.0,
                        246.0,
                        20.0
                    ],
                    "text": "rtmp://192.168.112.244/live/content-display"
                }
            },
            {
                "box": {
                    "id": "obj-33",
                    "linecount": 2,
                    "maxclass": "message",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [
                        ""
                    ],
                    "patching_rect": [
                        1245.0,
                        601.0,
                        129.0,
                        35.0
                    ],
                    "text": "Open Content Display Control"
                }
            },
            {
                "box": {
                    "id": "obj-25",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [
                        1245.0,
                        645.0,
                        161.0,
                        22.0
                    ],
                    "text": "s openContentDisplayServer"
                }
            },
            {
                "box": {
                    "id": "obj-23",
                    "maxclass": "newobj",
                    "numinlets": 0,
                    "numoutlets": 0,
                    "patcher": {
                        "fileversion": 1,
                        "appversion": {
                            "major": 9,
                            "minor": 1,
                            "revision": 2,
                            "architecture": "x64",
                            "modernui": 1
                        },
                        "classnamespace": "box",
                        "rect": [
                            438.0,
                            168.0,
                            567.0,
                            780.0
                        ],
                        "boxes": [
                            {
                                "box": {
                                    "id": "obj-25",
                                    "maxclass": "newobj",
                                    "numinlets": 0,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        ""
                                    ],
                                    "patching_rect": [
                                        17.0,
                                        175.0,
                                        159.0,
                                        22.0
                                    ],
                                    "text": "r openContentDisplayServer"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-28",
                                    "linecount": 2,
                                    "maxclass": "message",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        ""
                                    ],
                                    "patching_rect": [
                                        17.0,
                                        204.0,
                                        223.0,
                                        35.0
                                    ],
                                    "text": ";\rmax launchbrowser http://localhost:1031"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-157",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [
                                        423.0,
                                        346.0,
                                        53.0,
                                        22.0
                                    ],
                                    "text": "s chText"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-156",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        ""
                                    ],
                                    "patching_rect": [
                                        425.0,
                                        302.0,
                                        97.0,
                                        22.0
                                    ],
                                    "text": "changeMessage"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-155",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [
                                        258.0,
                                        331.0,
                                        31.0,
                                        22.0
                                    ],
                                    "text": "s ec"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-151",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        "bang"
                                    ],
                                    "patching_rect": [
                                        427.0,
                                        101.0,
                                        126.0,
                                        22.0
                                    ],
                                    "text": "metro 1000 @active 1"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-150",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        "bang"
                                    ],
                                    "patching_rect": [
                                        258.0,
                                        101.0,
                                        126.0,
                                        22.0
                                    ],
                                    "text": "metro 1000 @active 1"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-149",
                                    "maxclass": "button",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        "bang"
                                    ],
                                    "parameter_enable": 0,
                                    "patching_rect": [
                                        306.0,
                                        330.0,
                                        24.0,
                                        24.0
                                    ]
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-147",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        ""
                                    ],
                                    "patching_rect": [
                                        258.0,
                                        296.0,
                                        97.0,
                                        22.0
                                    ],
                                    "text": "changeMessage"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-145",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        "bang"
                                    ],
                                    "patching_rect": [
                                        258.0,
                                        130.0,
                                        55.0,
                                        22.0
                                    ],
                                    "text": "del 1000"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-144",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        "bang"
                                    ],
                                    "patching_rect": [
                                        427.0,
                                        138.0,
                                        55.0,
                                        22.0
                                    ],
                                    "text": "del 1000"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-135",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        ""
                                    ],
                                    "patching_rect": [
                                        425.0,
                                        275.0,
                                        66.0,
                                        22.0
                                    ],
                                    "text": "string.tolist"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-138",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 2,
                                    "outlettype": [
                                        "",
                                        ""
                                    ],
                                    "patching_rect": [
                                        427.0,
                                        245.0,
                                        102.0,
                                        22.0
                                    ],
                                    "saved_object_attributes": {
                                        "legacy": 0
                                    },
                                    "text": "dict.unpack body:"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-140",
                                    "maxclass": "message",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        ""
                                    ],
                                    "patching_rect": [
                                        427.0,
                                        163.0,
                                        226.0,
                                        22.0
                                    ],
                                    "text": "get http://localhost:1031/max/coffee-hour"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-141",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 2,
                                    "outlettype": [
                                        "dictionary",
                                        ""
                                    ],
                                    "patching_rect": [
                                        427.0,
                                        218.0,
                                        45.0,
                                        22.0
                                    ],
                                    "text": "maxurl"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-132",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        ""
                                    ],
                                    "patching_rect": [
                                        258.0,
                                        271.0,
                                        66.0,
                                        22.0
                                    ],
                                    "text": "string.tolist"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-125",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 2,
                                    "outlettype": [
                                        "",
                                        ""
                                    ],
                                    "patching_rect": [
                                        258.0,
                                        244.0,
                                        102.0,
                                        22.0
                                    ],
                                    "saved_object_attributes": {
                                        "legacy": 0
                                    },
                                    "text": "dict.unpack body:"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-122",
                                    "linecount": 3,
                                    "maxclass": "message",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        ""
                                    ],
                                    "patching_rect": [
                                        258.0,
                                        163.0,
                                        122.0,
                                        49.0
                                    ],
                                    "text": "get http://127.0.0.1:1031/max/erase-color"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-120",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 2,
                                    "outlettype": [
                                        "dictionary",
                                        ""
                                    ],
                                    "patching_rect": [
                                        258.0,
                                        217.0,
                                        45.0,
                                        22.0
                                    ],
                                    "text": "maxurl"
                                }
                            }
                        ],
                        "lines": [
                            {
                                "patchline": {
                                    "destination": [
                                        "obj-125",
                                        0
                                    ],
                                    "source": [
                                        "obj-120",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "obj-120",
                                        0
                                    ],
                                    "source": [
                                        "obj-122",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "obj-132",
                                        0
                                    ],
                                    "source": [
                                        "obj-125",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "obj-147",
                                        0
                                    ],
                                    "source": [
                                        "obj-132",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "obj-156",
                                        0
                                    ],
                                    "source": [
                                        "obj-135",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "obj-135",
                                        0
                                    ],
                                    "source": [
                                        "obj-138",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "obj-141",
                                        0
                                    ],
                                    "source": [
                                        "obj-140",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "obj-138",
                                        0
                                    ],
                                    "source": [
                                        "obj-141",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "obj-140",
                                        0
                                    ],
                                    "source": [
                                        "obj-144",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "obj-122",
                                        0
                                    ],
                                    "source": [
                                        "obj-145",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "obj-149",
                                        0
                                    ],
                                    "order": 0,
                                    "source": [
                                        "obj-147",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "obj-155",
                                        0
                                    ],
                                    "order": 1,
                                    "source": [
                                        "obj-147",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "obj-145",
                                        0
                                    ],
                                    "source": [
                                        "obj-150",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "obj-144",
                                        0
                                    ],
                                    "source": [
                                        "obj-151",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "obj-157",
                                        0
                                    ],
                                    "source": [
                                        "obj-156",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "obj-28",
                                        0
                                    ],
                                    "source": [
                                        "obj-25",
                                        0
                                    ]
                                }
                            }
                        ]
                    },
                    "patching_rect": [
                        1253.0,
                        542.0,
                        99.0,
                        22.0
                    ],
                    "text": "p serverHandling"
                }
            },
            {
                "box": {
                    "id": "obj-173",
                    "maxclass": "message",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [
                        ""
                    ],
                    "patching_rect": [
                        880.0,
                        654.0,
                        331.0,
                        22.0
                    ],
                    "text": "post http://127.0.0.1:1031/api/erase-color r $1 g $2 b $3 a $4"
                }
            },
            {
                "box": {
                    "id": "obj-171",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [
                        "dictionary",
                        ""
                    ],
                    "patching_rect": [
                        880.0,
                        684.0,
                        45.0,
                        22.0
                    ],
                    "text": "maxurl"
                }
            },
            {
                "box": {
                    "id": "obj-168",
                    "maxclass": "newobj",
                    "numinlets": 0,
                    "numoutlets": 1,
                    "outlettype": [
                        ""
                    ],
                    "patcher": {
                        "fileversion": 1,
                        "appversion": {
                            "major": 9,
                            "minor": 1,
                            "revision": 2,
                            "architecture": "x64",
                            "modernui": 1
                        },
                        "classnamespace": "box",
                        "rect": [
                            59.0,
                            111.0,
                            215.0,
                            295.0
                        ],
                        "boxes": [
                            {
                                "box": {
                                    "id": "obj-159",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 2,
                                    "outlettype": [
                                        "",
                                        ""
                                    ],
                                    "patching_rect": [
                                        50.0,
                                        135.21737015247345,
                                        55.0,
                                        22.0
                                    ],
                                    "text": "zl.slice 1"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-158",
                                    "maxclass": "newobj",
                                    "numinlets": 0,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        ""
                                    ],
                                    "patching_rect": [
                                        50.0,
                                        100.0,
                                        29.0,
                                        22.0
                                    ],
                                    "text": "r ec"
                                }
                            },
                            {
                                "box": {
                                    "comment": "",
                                    "id": "obj-167",
                                    "index": 1,
                                    "maxclass": "outlet",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [
                                        49.5,
                                        176.0,
                                        30.0,
                                        30.0
                                    ]
                                }
                            }
                        ],
                        "lines": [
                            {
                                "patchline": {
                                    "destination": [
                                        "obj-159",
                                        0
                                    ],
                                    "source": [
                                        "obj-158",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "obj-167",
                                        0
                                    ],
                                    "source": [
                                        "obj-159",
                                        1
                                    ]
                                }
                            }
                        ]
                    },
                    "patching_rect": [
                        950.4347514510155,
                        522.6086785197258,
                        126.0,
                        22.0
                    ],
                    "text": "p ecServerProcessing"
                }
            },
            {
                "box": {
                    "id": "obj-21",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [
                        "jit_matrix",
                        ""
                    ],
                    "patching_rect": [
                        127.0,
                        391.0,
                        89.0,
                        22.0
                    ],
                    "text": "jit.gl.asyncread"
                }
            },
            {
                "box": {
                    "id": "obj-12",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [
                        ""
                    ],
                    "patching_rect": [
                        247.0,
                        569.0,
                        162.0,
                        22.0
                    ],
                    "text": "jit.ndi.send~ Content-Display"
                }
            },
            {
                "box": {
                    "id": "obj-79",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [
                        ""
                    ],
                    "patching_rect": [
                        189.0,
                        822.0,
                        70.0,
                        22.0
                    ],
                    "text": "loadmess 1"
                }
            },
            {
                "box": {
                    "id": "obj-78",
                    "maxclass": "newobj",
                    "numinlets": 2,
                    "numoutlets": 0,
                    "patching_rect": [
                        189.0,
                        853.0,
                        35.0,
                        22.0
                    ],
                    "text": "dac~"
                }
            },
            {
                "box": {
                    "id": "obj-74",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [
                        "bang"
                    ],
                    "patching_rect": [
                        325.0,
                        475.0,
                        63.0,
                        22.0
                    ],
                    "text": "closebang"
                }
            },
            {
                "box": {
                    "id": "obj-75",
                    "maxclass": "message",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [
                        ""
                    ],
                    "patching_rect": [
                        325.0,
                        511.0,
                        31.0,
                        22.0
                    ],
                    "text": "stop"
                }
            },
            {
                "box": {
                    "id": "obj-72",
                    "maxclass": "newobj",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [
                        "bang"
                    ],
                    "patching_rect": [
                        163.0,
                        444.0,
                        55.0,
                        22.0
                    ],
                    "text": "del 2000"
                }
            },
            {
                "box": {
                    "id": "obj-67",
                    "maxclass": "message",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [
                        ""
                    ],
                    "patching_rect": [
                        163.0,
                        511.0,
                        32.0,
                        22.0
                    ],
                    "text": "start"
                }
            },
            {
                "box": {
                    "id": "obj-68",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [
                        "bang",
                        "bang"
                    ],
                    "patching_rect": [
                        163.0,
                        475.0,
                        53.0,
                        22.0
                    ],
                    "text": "t b b"
                }
            },
            {
                "box": {
                    "id": "obj-70",
                    "linecount": 3,
                    "maxclass": "message",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [
                        ""
                    ],
                    "patching_rect": [
                        197.0,
                        505.0,
                        122.0,
                        49.0
                    ],
                    "text": "url rtmp://127.0.0.1/live/content-display"
                }
            },
            {
                "box": {
                    "id": "obj-65",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [
                        "bang"
                    ],
                    "patching_rect": [
                        163.0,
                        415.0,
                        58.0,
                        22.0
                    ],
                    "text": "loadbang"
                }
            },
            {
                "box": {
                    "id": "obj-63",
                    "maxclass": "newobj",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [
                        ""
                    ],
                    "patching_rect": [
                        150.0,
                        569.0,
                        81.0,
                        22.0
                    ],
                    "text": "jit.rtmp.send~"
                }
            },
            {
                "box": {
                    "id": "obj-62",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [
                        "bang"
                    ],
                    "patching_rect": [
                        247.0,
                        663.0,
                        63.0,
                        22.0
                    ],
                    "text": "closebang"
                }
            },
            {
                "box": {
                    "id": "obj-60",
                    "maxclass": "message",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [
                        ""
                    ],
                    "patching_rect": [
                        247.0,
                        707.0,
                        31.0,
                        22.0
                    ],
                    "text": "stop"
                }
            },
            {
                "box": {
                    "id": "obj-54",
                    "maxclass": "message",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [
                        ""
                    ],
                    "patching_rect": [
                        74.0,
                        672.0,
                        32.0,
                        22.0
                    ],
                    "text": "start"
                }
            },
            {
                "box": {
                    "id": "obj-51",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [
                        "bang"
                    ],
                    "patching_rect": [
                        72.0,
                        610.0,
                        58.0,
                        22.0
                    ],
                    "text": "loadbang"
                }
            },
            {
                "box": {
                    "id": "obj-41",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [
                        "bang",
                        "bang"
                    ],
                    "patching_rect": [
                        74.0,
                        641.0,
                        63.0,
                        22.0
                    ],
                    "text": "t b b"
                }
            },
            {
                "box": {
                    "id": "obj-29",
                    "linecount": 3,
                    "maxclass": "message",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [
                        ""
                    ],
                    "patching_rect": [
                        118.0,
                        672.0,
                        122.0,
                        49.0
                    ],
                    "text": "url rtmp://127.0.0.1/live/content-display"
                }
            },
            {
                "box": {
                    "id": "obj-5",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [
                        ""
                    ],
                    "patching_rect": [
                        74.0,
                        754.0,
                        81.0,
                        22.0
                    ],
                    "text": "jit.rtmp.server"
                }
            },
            {
                "box": {
                    "id": "obj-71",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [
                        "bang"
                    ],
                    "patching_rect": [
                        1133.0,
                        555.0,
                        22.0,
                        22.0
                    ],
                    "text": "t b"
                }
            },
            {
                "box": {
                    "id": "obj-69",
                    "maxclass": "newobj",
                    "numinlets": 0,
                    "numoutlets": 1,
                    "outlettype": [
                        ""
                    ],
                    "patching_rect": [
                        1133.0,
                        529.0,
                        60.0,
                        22.0
                    ],
                    "text": "r fileRead"
                }
            },
            {
                "box": {
                    "id": "obj-49",
                    "maxclass": "message",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [
                        ""
                    ],
                    "patching_rect": [
                        1133.0,
                        582.0,
                        71.0,
                        22.0
                    ],
                    "text": "erase_color"
                }
            },
            {
                "box": {
                    "id": "obj-50",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 4,
                    "outlettype": [
                        "",
                        "",
                        "",
                        ""
                    ],
                    "patching_rect": [
                        1133.0,
                        615.0,
                        67.0,
                        22.0
                    ],
                    "saved_object_attributes": {
                        "embed": 0,
                        "precision": 6
                    },
                    "text": "coll fileTest"
                }
            },
            {
                "box": {
                    "id": "obj-47",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [
                        1004.0,
                        636.0,
                        57.0,
                        22.0
                    ],
                    "text": "s filepath"
                }
            },
            {
                "box": {
                    "id": "obj-43",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [
                        ""
                    ],
                    "patching_rect": [
                        1004.0,
                        610.0,
                        83.0,
                        22.0
                    ],
                    "text": "prepend store"
                }
            },
            {
                "box": {
                    "id": "obj-34",
                    "maxclass": "message",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [
                        ""
                    ],
                    "patching_rect": [
                        909.0,
                        475.0,
                        129.0,
                        22.0
                    ],
                    "presentation": 1,
                    "presentation_rect": [
                        146.0,
                        79.0,
                        129.0,
                        22.0
                    ],
                    "text": "Edit Background Color"
                }
            },
            {
                "box": {
                    "id": "obj-28",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [
                        909.0,
                        610.0,
                        77.0,
                        22.0
                    ],
                    "text": "s eraseColor"
                }
            },
            {
                "box": {
                    "id": "obj-26",
                    "maxclass": "button",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [
                        "bang"
                    ],
                    "parameter_enable": 0,
                    "patching_rect": [
                        909.0,
                        510.0,
                        24.0,
                        24.0
                    ]
                }
            },
            {
                "box": {
                    "id": "obj-17",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [
                        "list",
                        "bang"
                    ],
                    "patching_rect": [
                        909.0,
                        550.0,
                        158.0,
                        22.0
                    ],
                    "text": "colorpicker @compatibility 0"
                }
            },
            {
                "box": {
                    "id": "obj-13",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [
                        ""
                    ],
                    "patching_rect": [
                        909.0,
                        582.0,
                        119.0,
                        22.0
                    ],
                    "text": "prepend erase_color"
                }
            },
            {
                "box": {
                    "id": "obj-134",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patcher": {
                        "fileversion": 1,
                        "appversion": {
                            "major": 9,
                            "minor": 1,
                            "revision": 2,
                            "architecture": "x64",
                            "modernui": 1
                        },
                        "classnamespace": "box",
                        "rect": [
                            59.0,
                            111.0,
                            1000.0,
                            780.0
                        ],
                        "boxes": [
                            {
                                "box": {
                                    "id": "obj-130",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 2,
                                    "outlettype": [
                                        "",
                                        "bang"
                                    ],
                                    "patching_rect": [
                                        50.0,
                                        267.0,
                                        33.0,
                                        22.0
                                    ],
                                    "saved_object_attributes": {
                                        "shell": "(default)"
                                    },
                                    "text": "shell"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-128",
                                    "linecount": 5,
                                    "maxclass": "message",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        ""
                                    ],
                                    "patching_rect": [
                                        50.0,
                                        189.0,
                                        213.0,
                                        76.0
                                    ],
                                    "text": "cp \"/Applications/Content Display.app/Contents/filepath.txt\" /Users/c/Documents/Programming/Content-Display/Content-Display/data/filepath.txt"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-126",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        ""
                                    ],
                                    "patching_rect": [
                                        261.0,
                                        134.0,
                                        55.0,
                                        22.0
                                    ],
                                    "text": "pipe 100"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-121",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        ""
                                    ],
                                    "patching_rect": [
                                        165.0,
                                        162.0,
                                        32.0,
                                        22.0
                                    ],
                                    "text": "gate"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-118",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        "int"
                                    ],
                                    "patching_rect": [
                                        165.0,
                                        130.0,
                                        33.0,
                                        22.0
                                    ],
                                    "text": "== 0"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-116",
                                    "maxclass": "newobj",
                                    "numinlets": 0,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        ""
                                    ],
                                    "patching_rect": [
                                        165.0,
                                        100.0,
                                        91.0,
                                        22.0
                                    ],
                                    "text": "receive runtime"
                                }
                            },
                            {
                                "box": {
                                    "comment": "",
                                    "id": "obj-132",
                                    "index": 1,
                                    "maxclass": "inlet",
                                    "numinlets": 0,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        ""
                                    ],
                                    "patching_rect": [
                                        261.0,
                                        40.0,
                                        30.0,
                                        30.0
                                    ]
                                }
                            }
                        ],
                        "lines": [
                            {
                                "patchline": {
                                    "destination": [
                                        "obj-118",
                                        0
                                    ],
                                    "source": [
                                        "obj-116",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "obj-121",
                                        0
                                    ],
                                    "source": [
                                        "obj-118",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "obj-128",
                                        0
                                    ],
                                    "source": [
                                        "obj-121",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "obj-121",
                                        1
                                    ],
                                    "source": [
                                        "obj-126",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "obj-130",
                                        0
                                    ],
                                    "source": [
                                        "obj-128",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "obj-126",
                                        0
                                    ],
                                    "source": [
                                        "obj-132",
                                        0
                                    ]
                                }
                            }
                        ]
                    },
                    "patching_rect": [
                        680.0,
                        158.0,
                        63.0,
                        22.0
                    ],
                    "text": "p writeFile"
                }
            },
            {
                "box": {
                    "id": "obj-110",
                    "maxclass": "newobj",
                    "numinlets": 0,
                    "numoutlets": 1,
                    "outlettype": [
                        ""
                    ],
                    "patching_rect": [
                        1200.0,
                        375.0,
                        63.0,
                        22.0
                    ],
                    "text": "r textState"
                }
            },
            {
                "box": {
                    "id": "obj-109",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [
                        1273.0,
                        409.0,
                        150.0,
                        20.0
                    ],
                    "presentation": 1,
                    "presentation_rect": [
                        113.0,
                        27.0,
                        150.0,
                        20.0
                    ],
                    "text": "CH Text OFF"
                }
            },
            {
                "box": {
                    "id": "obj-107",
                    "maxclass": "message",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [
                        ""
                    ],
                    "patching_rect": [
                        1360.0,
                        319.0,
                        81.0,
                        22.0
                    ],
                    "text": "\"CH Text ON\""
                }
            },
            {
                "box": {
                    "id": "obj-106",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [
                        ""
                    ],
                    "patching_rect": [
                        1273.0,
                        346.0,
                        72.0,
                        22.0
                    ],
                    "text": "prepend set"
                }
            },
            {
                "box": {
                    "id": "obj-105",
                    "maxclass": "message",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [
                        ""
                    ],
                    "patching_rect": [
                        1273.0,
                        319.0,
                        87.0,
                        22.0
                    ],
                    "text": "\"CH Text OFF\""
                }
            },
            {
                "box": {
                    "id": "obj-100",
                    "maxclass": "newobj",
                    "numinlets": 3,
                    "numoutlets": 3,
                    "outlettype": [
                        "bang",
                        "bang",
                        ""
                    ],
                    "patching_rect": [
                        1273.0,
                        288.0,
                        191.0,
                        22.0
                    ],
                    "text": "sel 0 1"
                }
            },
            {
                "box": {
                    "id": "obj-99",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [
                        762.5,
                        272.0,
                        75.0,
                        20.0
                    ],
                    "presentation": 1,
                    "presentation_rect": [
                        36.0,
                        53.0,
                        75.0,
                        20.0
                    ],
                    "text": "Edit CH Text"
                }
            },
            {
                "box": {
                    "id": "obj-96",
                    "maxclass": "newobj",
                    "numinlets": 0,
                    "numoutlets": 1,
                    "outlettype": [
                        ""
                    ],
                    "patching_rect": [
                        735.5,
                        243.0,
                        66.0,
                        22.0
                    ],
                    "text": "r textClose"
                }
            },
            {
                "box": {
                    "id": "obj-95",
                    "maxclass": "toggle",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [
                        "int"
                    ],
                    "parameter_enable": 0,
                    "patching_rect": [
                        735.5,
                        269.0,
                        24.0,
                        24.0
                    ],
                    "presentation": 1,
                    "presentation_rect": [
                        9.0,
                        50.0,
                        24.0,
                        24.0
                    ]
                }
            },
            {
                "box": {
                    "id": "obj-93",
                    "maxclass": "newobj",
                    "numinlets": 0,
                    "numoutlets": 2,
                    "outlettype": [
                        "",
                        ""
                    ],
                    "patcher": {
                        "fileversion": 1,
                        "appversion": {
                            "major": 9,
                            "minor": 1,
                            "revision": 2,
                            "architecture": "x64",
                            "modernui": 1
                        },
                        "classnamespace": "box",
                        "rect": [
                            31.0,
                            445.0,
                            374.0,
                            372.0
                        ],
                        "openinpresentation": 1,
                        "toolbars_unpinned_last_save": 15,
                        "title": "Coffee Hour Control",
                        "boxes": [
                            {
                                "box": {
                                    "id": "obj-7",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        ""
                                    ],
                                    "patching_rect": [
                                        146.5,
                                        403.0,
                                        95.0,
                                        22.0
                                    ],
                                    "text": "prepend encode"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-6",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        ""
                                    ],
                                    "patching_rect": [
                                        147.0,
                                        427.0,
                                        85.0,
                                        22.0
                                    ],
                                    "saved_object_attributes": {
                                        "filename": "urlencode.js",
                                        "parameter_enable": 0
                                    },
                                    "text": "js urlencode.js"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-3",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 2,
                                    "outlettype": [
                                        "dictionary",
                                        ""
                                    ],
                                    "patching_rect": [
                                        4.0,
                                        606.0,
                                        45.0,
                                        22.0
                                    ],
                                    "text": "maxurl"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-2",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 2,
                                    "outlettype": [
                                        "bang",
                                        ""
                                    ],
                                    "patching_rect": [
                                        114.0,
                                        309.0,
                                        29.5,
                                        22.0
                                    ],
                                    "text": "t b l"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-5",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        "bang"
                                    ],
                                    "patching_rect": [
                                        442.0,
                                        855.0,
                                        58.0,
                                        22.0
                                    ],
                                    "text": "loadbang"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-4",
                                    "linecount": 2,
                                    "maxclass": "message",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        ""
                                    ],
                                    "patching_rect": [
                                        442.0,
                                        879.5,
                                        83.0,
                                        35.0
                                    ],
                                    "text": "title \"Coffee Hour Control\""
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-173",
                                    "maxclass": "message",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        ""
                                    ],
                                    "patching_rect": [
                                        0.0,
                                        577.0,
                                        267.0,
                                        22.0
                                    ],
                                    "text": "post http://127.0.0.1:1031/api/coffee-hour text $1"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-1",
                                    "maxclass": "newobj",
                                    "numinlets": 0,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        ""
                                    ],
                                    "patching_rect": [
                                        116.0,
                                        252.0,
                                        51.0,
                                        22.0
                                    ],
                                    "text": "r chText"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-161",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [
                                        986.0,
                                        408.0,
                                        33.0,
                                        20.0
                                    ],
                                    "presentation": 1,
                                    "presentation_rect": [
                                        21.0,
                                        114.0,
                                        33.0,
                                        20.0
                                    ],
                                    "text": "Font"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-159",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        ""
                                    ],
                                    "patching_rect": [
                                        892.5,
                                        521.0,
                                        83.0,
                                        22.0
                                    ],
                                    "text": "prepend store"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-158",
                                    "maxclass": "message",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        ""
                                    ],
                                    "patching_rect": [
                                        884.0,
                                        374.0,
                                        63.0,
                                        22.0
                                    ],
                                    "text": "symbol $1"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-156",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 4,
                                    "outlettype": [
                                        "",
                                        "",
                                        "",
                                        ""
                                    ],
                                    "patching_rect": [
                                        884.0,
                                        347.0,
                                        67.0,
                                        22.0
                                    ],
                                    "saved_object_attributes": {
                                        "embed": 0,
                                        "precision": 6
                                    },
                                    "text": "coll fileTest"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-155",
                                    "maxclass": "message",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        ""
                                    ],
                                    "patching_rect": [
                                        884.0,
                                        321.0,
                                        59.0,
                                        22.0
                                    ],
                                    "text": "fontname"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-153",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        "bang"
                                    ],
                                    "patching_rect": [
                                        957.0,
                                        326.0,
                                        58.0,
                                        22.0
                                    ],
                                    "text": "loadbang"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-152",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        ""
                                    ],
                                    "patching_rect": [
                                        892.5,
                                        495.0,
                                        106.0,
                                        22.0
                                    ],
                                    "text": "prepend fontname"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-151",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        ""
                                    ],
                                    "patching_rect": [
                                        892.5,
                                        468.0,
                                        57.0,
                                        22.0
                                    ],
                                    "text": "tosymbol"
                                }
                            },
                            {
                                "box": {
                                    "fontname": "Helvetica",
                                    "id": "obj-150",
                                    "items": [
                                        "Ableton Sans",
                                        ",",
                                        "Ableton Sans Regular Italic",
                                        ",",
                                        "Ableton Sans ExtraLight",
                                        ",",
                                        "Ableton Sans ExtraLight Italic",
                                        ",",
                                        "Ableton Sans Light",
                                        ",",
                                        "Ableton Sans Light Italic",
                                        ",",
                                        "Ableton Sans Medium",
                                        ",",
                                        "Ableton Sans Medium Italic",
                                        ",",
                                        "Ableton Sans Bold",
                                        ",",
                                        "Ableton Sans Bold Italic",
                                        ",",
                                        "Ableton Sans Bold Bold",
                                        ",",
                                        "Ableton Sans Bold",
                                        ",",
                                        "Ableton Sans Light Light",
                                        ",",
                                        "Ableton Sans Light",
                                        ",",
                                        "Ableton Sans Medium Medium",
                                        ",",
                                        "Ableton Sans Medium",
                                        ",",
                                        "Ableton Sans Small",
                                        ",",
                                        "Ableton Sans Small Regular Italic",
                                        ",",
                                        "Ableton Sans Small Bold",
                                        ",",
                                        "Ableton Sans Small Bold Italic",
                                        ",",
                                        "Academico",
                                        ",",
                                        "Academico Italic",
                                        ",",
                                        "Academico Bold",
                                        ",",
                                        "Academico Bold Italic",
                                        ",",
                                        "Academy Engraved LET Plain",
                                        ",",
                                        "Al Bayan Plain",
                                        ",",
                                        "Al Bayan Bold",
                                        ",",
                                        "Al Nile",
                                        ",",
                                        "Al Nile Bold",
                                        ",",
                                        "Al Tarikh",
                                        ",",
                                        "American Typewriter",
                                        ",",
                                        "American Typewriter Light",
                                        ",",
                                        "American Typewriter Semibold",
                                        ",",
                                        "American Typewriter Bold",
                                        ",",
                                        "American Typewriter Condensed",
                                        ",",
                                        "American Typewriter Condensed Light",
                                        ",",
                                        "American Typewriter Condensed Bold",
                                        ",",
                                        "Andale Mono",
                                        ",",
                                        "Apple Braille Outline 6 Dot",
                                        ",",
                                        "Apple Braille Outline 8 Dot",
                                        ",",
                                        "Apple Braille Pinpoint 6 Dot",
                                        ",",
                                        "Apple Braille Pinpoint 8 Dot",
                                        ",",
                                        "Apple Braille",
                                        ",",
                                        "Apple Chancery Chancery",
                                        ",",
                                        "Apple Color Emoji",
                                        ",",
                                        "Apple SD Gothic Neo",
                                        ",",
                                        "Apple SD Gothic Neo Thin",
                                        ",",
                                        "Apple SD Gothic Neo UltraLight",
                                        ",",
                                        "Apple SD Gothic Neo Light",
                                        ",",
                                        "Apple SD Gothic Neo Medium",
                                        ",",
                                        "Apple SD Gothic Neo SemiBold",
                                        ",",
                                        "Apple SD Gothic Neo Bold",
                                        ",",
                                        "Apple SD Gothic Neo ExtraBold",
                                        ",",
                                        "Apple SD Gothic Neo Heavy",
                                        ",",
                                        "Apple Symbols",
                                        ",",
                                        "AppleGothic",
                                        ",",
                                        "AppleMyungjo",
                                        ",",
                                        "Arial",
                                        ",",
                                        "Arial Italic",
                                        ",",
                                        "Arial Bold",
                                        ",",
                                        "Arial Bold Italic",
                                        ",",
                                        "Arial Black",
                                        ",",
                                        "Arial Hebrew",
                                        ",",
                                        "Arial Hebrew Light",
                                        ",",
                                        "Arial Hebrew Bold",
                                        ",",
                                        "Arial Hebrew Scholar",
                                        ",",
                                        "Arial Hebrew Scholar Light",
                                        ",",
                                        "Arial Hebrew Scholar Bold",
                                        ",",
                                        "Arial Narrow",
                                        ",",
                                        "Arial Narrow Italic",
                                        ",",
                                        "Arial Narrow Bold",
                                        ",",
                                        "Arial Narrow Bold Italic",
                                        ",",
                                        "Arial Rounded MT Bold",
                                        ",",
                                        "Arial Unicode MS",
                                        ",",
                                        "Avenir Book",
                                        ",",
                                        "Avenir Roman",
                                        ",",
                                        "Avenir Book Oblique",
                                        ",",
                                        "Avenir Oblique",
                                        ",",
                                        "Avenir Light",
                                        ",",
                                        "Avenir Light Oblique",
                                        ",",
                                        "Avenir Medium",
                                        ",",
                                        "Avenir Medium Oblique",
                                        ",",
                                        "Avenir Heavy",
                                        ",",
                                        "Avenir Heavy Oblique",
                                        ",",
                                        "Avenir Black",
                                        ",",
                                        "Avenir Black Oblique",
                                        ",",
                                        "Avenir Next",
                                        ",",
                                        "Avenir Next Italic",
                                        ",",
                                        "Avenir Next Ultra Light",
                                        ",",
                                        "Avenir Next Ultra Light Italic",
                                        ",",
                                        "Avenir Next Medium",
                                        ",",
                                        "Avenir Next Medium Italic",
                                        ",",
                                        "Avenir Next Demi Bold",
                                        ",",
                                        "Avenir Next Demi Bold Italic",
                                        ",",
                                        "Avenir Next Bold",
                                        ",",
                                        "Avenir Next Bold Italic",
                                        ",",
                                        "Avenir Next Heavy",
                                        ",",
                                        "Avenir Next Heavy Italic",
                                        ",",
                                        "Avenir Next Condensed",
                                        ",",
                                        "Avenir Next Condensed Italic",
                                        ",",
                                        "Avenir Next Condensed Ultra Light",
                                        ",",
                                        "Avenir Next Condensed Ultra Light Italic",
                                        ",",
                                        "Avenir Next Condensed Medium",
                                        ",",
                                        "Avenir Next Condensed Medium Italic",
                                        ",",
                                        "Avenir Next Condensed Demi Bold",
                                        ",",
                                        "Avenir Next Condensed Demi Bold Italic",
                                        ",",
                                        "Avenir Next Condensed Bold",
                                        ",",
                                        "Avenir Next Condensed Bold Italic",
                                        ",",
                                        "Avenir Next Condensed Heavy",
                                        ",",
                                        "Avenir Next Condensed Heavy Italic",
                                        ",",
                                        "Ayuthaya",
                                        ",",
                                        "Baghdad",
                                        ",",
                                        "Bangla MN",
                                        ",",
                                        "Bangla MN Bold",
                                        ",",
                                        "Bangla Sangam MN",
                                        ",",
                                        "Bangla Sangam MN Bold",
                                        ",",
                                        "Baskerville",
                                        ",",
                                        "Baskerville Italic",
                                        ",",
                                        "Baskerville SemiBold",
                                        ",",
                                        "Baskerville SemiBold Italic",
                                        ",",
                                        "Baskerville Bold",
                                        ",",
                                        "Baskerville Bold Italic",
                                        ",",
                                        "Beirut",
                                        ",",
                                        "Big Caslon Medium",
                                        ",",
                                        "Bodoni 72 Book",
                                        ",",
                                        "Bodoni 72 Book Italic",
                                        ",",
                                        "Bodoni 72 Bold",
                                        ",",
                                        "Bodoni 72 Oldstyle Book",
                                        ",",
                                        "Bodoni 72 Oldstyle Book Italic",
                                        ",",
                                        "Bodoni 72 Oldstyle Bold",
                                        ",",
                                        "Bodoni 72 Smallcaps Book",
                                        ",",
                                        "Bodoni Ornaments",
                                        ",",
                                        "Bradley Hand Bold",
                                        ",",
                                        "Bravura",
                                        ",",
                                        "Bravura Text",
                                        ",",
                                        "Brush Script MT Italic",
                                        ",",
                                        "Chalkboard",
                                        ",",
                                        "Chalkboard Bold",
                                        ",",
                                        "Chalkboard SE",
                                        ",",
                                        "Chalkboard SE Light",
                                        ",",
                                        "Chalkboard SE Bold",
                                        ",",
                                        "Chalkduster",
                                        ",",
                                        "Charter Roman",
                                        ",",
                                        "Charter Italic",
                                        ",",
                                        "Charter Bold",
                                        ",",
                                        "Charter Bold Italic",
                                        ",",
                                        "Charter Black",
                                        ",",
                                        "Charter Black Italic",
                                        ",",
                                        "CNN",
                                        ",",
                                        "Cochin",
                                        ",",
                                        "Cochin Italic",
                                        ",",
                                        "Cochin Bold",
                                        ",",
                                        "Cochin Bold Italic",
                                        ",",
                                        "Comic Sans MS",
                                        ",",
                                        "Comic Sans MS Bold",
                                        ",",
                                        "Copperplate",
                                        ",",
                                        "Copperplate Light",
                                        ",",
                                        "Copperplate Bold",
                                        ",",
                                        "Corsiva Hebrew",
                                        ",",
                                        "Corsiva Hebrew Bold",
                                        ",",
                                        "Courier New",
                                        ",",
                                        "Courier New Italic",
                                        ",",
                                        "Courier New Bold",
                                        ",",
                                        "Courier New Bold Italic",
                                        ",",
                                        "Crimson Roman",
                                        ",",
                                        "Crimson Italic",
                                        ",",
                                        "Crimson Semibold",
                                        ",",
                                        "Crimson SemiboldItalic",
                                        ",",
                                        "Crimson Bold",
                                        ",",
                                        "Crimson BoldItalic",
                                        ",",
                                        "Damascus",
                                        ",",
                                        "Damascus Light",
                                        ",",
                                        "Damascus Medium",
                                        ",",
                                        "Damascus Semi Bold",
                                        ",",
                                        "Damascus Bold",
                                        ",",
                                        "DecoType Naskh",
                                        ",",
                                        "Devanagari MT",
                                        ",",
                                        "Devanagari MT Bold",
                                        ",",
                                        "Devanagari Sangam MN",
                                        ",",
                                        "Devanagari Sangam MN Bold",
                                        ",",
                                        "Didot",
                                        ",",
                                        "Didot Italic",
                                        ",",
                                        "Didot Bold",
                                        ",",
                                        "DIN Alternate Bold",
                                        ",",
                                        "DIN Condensed Bold",
                                        ",",
                                        "Diwan Kufi",
                                        ",",
                                        "Diwan Thuluth",
                                        ",",
                                        "Euphemia UCAS",
                                        ",",
                                        "Euphemia UCAS Italic",
                                        ",",
                                        "Euphemia UCAS Bold",
                                        ",",
                                        "Farah",
                                        ",",
                                        "Farisi",
                                        ",",
                                        "Finale Ash",
                                        ",",
                                        "Finale Ash Text",
                                        ",",
                                        "Finale Broadway",
                                        ",",
                                        "Finale Broadway Text",
                                        ",",
                                        "Finale Jazz",
                                        ",",
                                        "Finale Jazz Text",
                                        ",",
                                        "Finale Jazz Text Lowercase",
                                        ",",
                                        "Finale Maestro",
                                        ",",
                                        "Finale Maestro Text",
                                        ",",
                                        "Finale Maestro Text Italic",
                                        ",",
                                        "Finale Maestro Text Bold",
                                        ",",
                                        "Finale Maestro Text Bold Italic",
                                        ",",
                                        "Futura Medium",
                                        ",",
                                        "Futura Medium Italic",
                                        ",",
                                        "Futura Bold",
                                        ",",
                                        "Futura Condensed Medium",
                                        ",",
                                        "Futura Condensed ExtraBold",
                                        ",",
                                        "Galvji",
                                        ",",
                                        "Galvji Oblique",
                                        ",",
                                        "Galvji Bold",
                                        ",",
                                        "Galvji Bold Oblique",
                                        ",",
                                        "GB18030 Bitmap",
                                        ",",
                                        "Geeza Pro",
                                        ",",
                                        "Geeza Pro Bold",
                                        ",",
                                        "Geneva",
                                        ",",
                                        "Georgia",
                                        ",",
                                        "Georgia Italic",
                                        ",",
                                        "Georgia Bold",
                                        ",",
                                        "Georgia Bold Italic",
                                        ",",
                                        "Gill Sans",
                                        ",",
                                        "Gill Sans Italic",
                                        ",",
                                        "Gill Sans Light",
                                        ",",
                                        "Gill Sans Light Italic",
                                        ",",
                                        "Gill Sans SemiBold",
                                        ",",
                                        "Gill Sans SemiBold Italic",
                                        ",",
                                        "Gill Sans Bold",
                                        ",",
                                        "Gill Sans Bold Italic",
                                        ",",
                                        "Gill Sans UltraBold",
                                        ",",
                                        "Golden Age",
                                        ",",
                                        "Gotham Bold",
                                        ",",
                                        "Gotham",
                                        ",",
                                        "Gotham Thin",
                                        ",",
                                        "Gotham Thin Italic",
                                        ",",
                                        "Gotham Extra Light",
                                        ",",
                                        "Gotham Extra Light Italic",
                                        ",",
                                        "Gotham Light",
                                        ",",
                                        "Gotham Book",
                                        ",",
                                        "Gotham Medium",
                                        ",",
                                        "Gotham Black",
                                        ",",
                                        "Gotham Ultra",
                                        ",",
                                        "Gotham Bold Italic",
                                        ",",
                                        "Gotham Italic",
                                        ",",
                                        "Gotham ItalicBold",
                                        ",",
                                        "Grantha Sangam MN",
                                        ",",
                                        "Grantha Sangam MN Bold",
                                        ",",
                                        "Gujarati MT",
                                        ",",
                                        "Gujarati MT Bold",
                                        ",",
                                        "Gujarati Sangam MN",
                                        ",",
                                        "Gujarati Sangam MN Bold",
                                        ",",
                                        "Gurmukhi MN",
                                        ",",
                                        "Gurmukhi MN Bold",
                                        ",",
                                        "Gurmukhi MT",
                                        ",",
                                        "Gurmukhi Sangam MN",
                                        ",",
                                        "Gurmukhi Sangam MN Bold",
                                        ",",
                                        "Heiti SC Light",
                                        ",",
                                        "Heiti SC Medium",
                                        ",",
                                        "Heiti TC Light",
                                        ",",
                                        "Heiti TC Medium",
                                        ",",
                                        "Helvetica",
                                        ",",
                                        "Helvetica Oblique",
                                        ",",
                                        "Helvetica Light",
                                        ",",
                                        "Helvetica Light Oblique",
                                        ",",
                                        "Helvetica Bold",
                                        ",",
                                        "Helvetica Bold Oblique",
                                        ",",
                                        "Helvetica Neue",
                                        ",",
                                        "Helvetica Neue Italic",
                                        ",",
                                        "Helvetica Neue UltraLight",
                                        ",",
                                        "Helvetica Neue UltraLight Italic",
                                        ",",
                                        "Helvetica Neue Thin",
                                        ",",
                                        "Helvetica Neue Thin Italic",
                                        ",",
                                        "Helvetica Neue Light",
                                        ",",
                                        "Helvetica Neue Light Italic",
                                        ",",
                                        "Helvetica Neue Medium",
                                        ",",
                                        "Helvetica Neue Medium Italic",
                                        ",",
                                        "Helvetica Neue Bold",
                                        ",",
                                        "Helvetica Neue Bold Italic",
                                        ",",
                                        "Helvetica Neue Condensed Bold",
                                        ",",
                                        "Helvetica Neue Condensed Black",
                                        ",",
                                        "Herculanum",
                                        ",",
                                        "Hiragino Maru Gothic ProN W4",
                                        ",",
                                        "Hiragino Mincho ProN W3",
                                        ",",
                                        "Hiragino Mincho ProN W6",
                                        ",",
                                        "Hiragino Sans W0",
                                        ",",
                                        "Hiragino Sans W1",
                                        ",",
                                        "Hiragino Sans W2",
                                        ",",
                                        "Hiragino Sans W3",
                                        ",",
                                        "Hiragino Sans W4",
                                        ",",
                                        "Hiragino Sans W5",
                                        ",",
                                        "Hiragino Sans W6",
                                        ",",
                                        "Hiragino Sans W7",
                                        ",",
                                        "Hiragino Sans W8",
                                        ",",
                                        "Hiragino Sans W9",
                                        ",",
                                        "Hiragino Sans GB W3",
                                        ",",
                                        "Hiragino Sans GB W6",
                                        ",",
                                        "Hoefler Text",
                                        ",",
                                        "Hoefler Text Ornaments",
                                        ",",
                                        "Hoefler Text Italic",
                                        ",",
                                        "Hoefler Text Black",
                                        ",",
                                        "Hoefler Text Black Italic",
                                        ",",
                                        "Impact",
                                        ",",
                                        "InaiMathi",
                                        ",",
                                        "InaiMathi Bold",
                                        ",",
                                        "ITF Devanagari Book",
                                        ",",
                                        "ITF Devanagari Light",
                                        ",",
                                        "ITF Devanagari Medium",
                                        ",",
                                        "ITF Devanagari Demi",
                                        ",",
                                        "ITF Devanagari Bold",
                                        ",",
                                        "ITF Devanagari Marathi Book",
                                        ",",
                                        "ITF Devanagari Marathi Light",
                                        ",",
                                        "ITF Devanagari Marathi Medium",
                                        ",",
                                        "ITF Devanagari Marathi Demi",
                                        ",",
                                        "ITF Devanagari Marathi Bold",
                                        ",",
                                        "Kailasa",
                                        ",",
                                        "Kailasa Bold",
                                        ",",
                                        "Kannada MN",
                                        ",",
                                        "Kannada MN Bold",
                                        ",",
                                        "Kannada Sangam MN",
                                        ",",
                                        "Kannada Sangam MN Bold",
                                        ",",
                                        "Kefa III",
                                        ",",
                                        "Kefa III Light",
                                        ",",
                                        "Kefa III Bold",
                                        ",",
                                        "Kefa III ExtraBold",
                                        ",",
                                        "Khmer MN",
                                        ",",
                                        "Khmer MN Bold",
                                        ",",
                                        "Khmer Sangam MN",
                                        ",",
                                        "Kohinoor Bangla",
                                        ",",
                                        "Kohinoor Bangla Light",
                                        ",",
                                        "Kohinoor Bangla Medium",
                                        ",",
                                        "Kohinoor Bangla Semibold",
                                        ",",
                                        "Kohinoor Bangla Bold",
                                        ",",
                                        "Kohinoor Devanagari",
                                        ",",
                                        "Kohinoor Devanagari Light",
                                        ",",
                                        "Kohinoor Devanagari Medium",
                                        ",",
                                        "Kohinoor Devanagari Semibold",
                                        ",",
                                        "Kohinoor Devanagari Bold",
                                        ",",
                                        "Kohinoor Gujarati",
                                        ",",
                                        "Kohinoor Gujarati Light",
                                        ",",
                                        "Kohinoor Gujarati Medium",
                                        ",",
                                        "Kohinoor Gujarati Semibold",
                                        ",",
                                        "Kohinoor Gujarati Bold",
                                        ",",
                                        "Kohinoor Telugu",
                                        ",",
                                        "Kohinoor Telugu Light",
                                        ",",
                                        "Kohinoor Telugu Medium",
                                        ",",
                                        "Kohinoor Telugu Semibold",
                                        ",",
                                        "Kohinoor Telugu Bold",
                                        ",",
                                        "Kokonor",
                                        ",",
                                        "Krungthep",
                                        ",",
                                        "KufiStandardGK",
                                        ",",
                                        "Lao MN",
                                        ",",
                                        "Lao MN Bold",
                                        ",",
                                        "Lao Sangam MN",
                                        ",",
                                        "Lato",
                                        ",",
                                        "Lato",
                                        ",",
                                        "Lato Italic",
                                        ",",
                                        "Lato Italic",
                                        ",",
                                        "Lato Hairline",
                                        ",",
                                        "Lato Hairline Italic",
                                        ",",
                                        "Lato Thin",
                                        ",",
                                        "Lato Thin Italic",
                                        ",",
                                        "Lato Hairline",
                                        ",",
                                        "Lato Hairline Italic",
                                        ",",
                                        "Lato Thin",
                                        ",",
                                        "Lato Thin Italic",
                                        ",",
                                        "Lato Light",
                                        ",",
                                        "Lato Light",
                                        ",",
                                        "Lato Light Italic",
                                        ",",
                                        "Lato Light Italic",
                                        ",",
                                        "Lato Medium",
                                        ",",
                                        "Lato Medium",
                                        ",",
                                        "Lato Medium Italic",
                                        ",",
                                        "Lato Medium Italic",
                                        ",",
                                        "Lato Semibold",
                                        ",",
                                        "Lato Semibold",
                                        ",",
                                        "Lato Semibold Italic",
                                        ",",
                                        "Lato Semibold Italic",
                                        ",",
                                        "Lato Bold",
                                        ",",
                                        "Lato Bold",
                                        ",",
                                        "Lato Bold Italic",
                                        ",",
                                        "Lato Bold Italic",
                                        ",",
                                        "Lato Heavy",
                                        ",",
                                        "Lato Heavy",
                                        ",",
                                        "Lato Heavy Italic",
                                        ",",
                                        "Lato Heavy Italic",
                                        ",",
                                        "Lato Black",
                                        ",",
                                        "Lato Black",
                                        ",",
                                        "Lato Black Italic",
                                        ",",
                                        "Lato Black Italic",
                                        ",",
                                        "Leipzig",
                                        ",",
                                        "Leland",
                                        ",",
                                        "Leland Text",
                                        ",",
                                        "Libre Bodoni",
                                        ",",
                                        "Libre Bodoni Italic",
                                        ",",
                                        "Libre Bodoni Bold",
                                        ",",
                                        "Libre Bodoni Bold Italic",
                                        ",",
                                        "Lucida Grande",
                                        ",",
                                        "Lucida Grande Bold",
                                        ",",
                                        "Luminari",
                                        ",",
                                        "Malayalam MN",
                                        ",",
                                        "Malayalam MN Bold",
                                        ",",
                                        "Malayalam Sangam MN",
                                        ",",
                                        "Malayalam Sangam MN Bold",
                                        ",",
                                        "Marker Felt Thin",
                                        ",",
                                        "Marker Felt Wide",
                                        ",",
                                        "Menlo",
                                        ",",
                                        "Menlo Italic",
                                        ",",
                                        "Menlo Bold",
                                        ",",
                                        "Menlo Bold Italic",
                                        ",",
                                        "Microsoft Sans Serif",
                                        ",",
                                        "Mishafi",
                                        ",",
                                        "Mishafi Gold",
                                        ",",
                                        "Monaco",
                                        ",",
                                        "Mshtakan",
                                        ",",
                                        "Mshtakan Oblique",
                                        ",",
                                        "Mshtakan Bold",
                                        ",",
                                        "Mshtakan BoldOblique",
                                        ",",
                                        "Mukta Mahee",
                                        ",",
                                        "Mukta Mahee ExtraLight",
                                        ",",
                                        "Mukta Mahee Light",
                                        ",",
                                        "Mukta Mahee Medium",
                                        ",",
                                        "Mukta Mahee SemiBold",
                                        ",",
                                        "Mukta Mahee Bold",
                                        ",",
                                        "Mukta Mahee ExtraBold",
                                        ",",
                                        "Muna",
                                        ",",
                                        "Muna Bold",
                                        ",",
                                        "Muna Black",
                                        ",",
                                        "Myanmar MN",
                                        ",",
                                        "Myanmar MN Bold",
                                        ",",
                                        "Myanmar Sangam MN",
                                        ",",
                                        "Myanmar Sangam MN Bold",
                                        ",",
                                        "Nadeem",
                                        ",",
                                        "Nepomuk",
                                        ",",
                                        "Nepomuk SC",
                                        ",",
                                        "Nepomuk Italic",
                                        ",",
                                        "Nepomuk Bold",
                                        ",",
                                        "Nepomuk Bold SC",
                                        ",",
                                        "Nepomuk Bold Italic",
                                        ",",
                                        "New Peninim MT",
                                        ",",
                                        "New Peninim MT Inclined",
                                        ",",
                                        "New Peninim MT Bold",
                                        ",",
                                        "New Peninim MT Bold Inclined",
                                        ",",
                                        "Noteworthy Light",
                                        ",",
                                        "Noteworthy Bold",
                                        ",",
                                        "Noto Nastaliq Urdu",
                                        ",",
                                        "Noto Nastaliq Urdu Bold",
                                        ",",
                                        "Noto Sans Batak",
                                        ",",
                                        "Noto Sans JP",
                                        ",",
                                        "Noto Sans JP Thin",
                                        ",",
                                        "Noto Sans JP Light",
                                        ",",
                                        "Noto Sans JP DemiLight",
                                        ",",
                                        "Noto Sans JP Medium",
                                        ",",
                                        "Noto Sans JP Bold",
                                        ",",
                                        "Noto Sans JP Black",
                                        ",",
                                        "Noto Sans Kannada",
                                        ",",
                                        "Noto Sans Kannada ExtraLight",
                                        ",",
                                        "Noto Sans Kannada Thin",
                                        ",",
                                        "Noto Sans Kannada Light",
                                        ",",
                                        "Noto Sans Kannada Medium",
                                        ",",
                                        "Noto Sans Kannada SemiBold",
                                        ",",
                                        "Noto Sans Kannada Bold",
                                        ",",
                                        "Noto Sans Kannada ExtraBold",
                                        ",",
                                        "Noto Sans Kannada Black",
                                        ",",
                                        "Noto Sans Myanmar",
                                        ",",
                                        "Noto Sans Myanmar ExtraLight",
                                        ",",
                                        "Noto Sans Myanmar Thin",
                                        ",",
                                        "Noto Sans Myanmar Light",
                                        ",",
                                        "Noto Sans Myanmar Medium",
                                        ",",
                                        "Noto Sans Myanmar SemiBold",
                                        ",",
                                        "Noto Sans Myanmar Bold",
                                        ",",
                                        "Noto Sans Myanmar ExtraBold",
                                        ",",
                                        "Noto Sans Myanmar Black",
                                        ",",
                                        "Noto Sans NKo",
                                        ",",
                                        "Noto Sans Oriya",
                                        ",",
                                        "Noto Sans Oriya Bold",
                                        ",",
                                        "Noto Sans Syriac",
                                        ",",
                                        "Noto Sans Syriac Thin",
                                        ",",
                                        "Noto Sans Syriac ExtraLight",
                                        ",",
                                        "Noto Sans Syriac Light",
                                        ",",
                                        "Noto Sans Syriac Medium",
                                        ",",
                                        "Noto Sans Syriac SemiBold",
                                        ",",
                                        "Noto Sans Syriac Bold",
                                        ",",
                                        "Noto Sans Syriac ExtraBold",
                                        ",",
                                        "Noto Sans Syriac Black",
                                        ",",
                                        "Noto Sans Tagalog",
                                        ",",
                                        "Noto Serif Myanmar",
                                        ",",
                                        "Noto Serif Myanmar ExtraLight",
                                        ",",
                                        "Noto Serif Myanmar Thin",
                                        ",",
                                        "Noto Serif Myanmar Light",
                                        ",",
                                        "Noto Serif Myanmar Medium",
                                        ",",
                                        "Noto Serif Myanmar SemiBold",
                                        ",",
                                        "Noto Serif Myanmar Bold",
                                        ",",
                                        "Noto Serif Myanmar ExtraBold",
                                        ",",
                                        "Noto Serif Myanmar Black",
                                        ",",
                                        "November for bach",
                                        ",",
                                        "Optima",
                                        ",",
                                        "Optima Italic",
                                        ",",
                                        "Optima Bold",
                                        ",",
                                        "Optima Bold Italic",
                                        ",",
                                        "Optima ExtraBlack",
                                        ",",
                                        "Oriya MN",
                                        ",",
                                        "Oriya MN Bold",
                                        ",",
                                        "Oriya Sangam MN",
                                        ",",
                                        "Oriya Sangam MN Bold",
                                        ",",
                                        "Palatino",
                                        ",",
                                        "Palatino Italic",
                                        ",",
                                        "Palatino Bold",
                                        ",",
                                        "Palatino Bold Italic",
                                        ",",
                                        "Papyrus",
                                        ",",
                                        "Papyrus Condensed",
                                        ",",
                                        "Party LET Plain",
                                        ",",
                                        "Petaluma",
                                        ",",
                                        "Petaluma Script",
                                        ",",
                                        "Petaluma Text",
                                        ",",
                                        "Phosphate Inline",
                                        ",",
                                        "Phosphate Solid",
                                        ",",
                                        "PingFang HK",
                                        ",",
                                        "PingFang HK Ultralight",
                                        ",",
                                        "PingFang HK Thin",
                                        ",",
                                        "PingFang HK Light",
                                        ",",
                                        "PingFang HK Medium",
                                        ",",
                                        "PingFang HK Semibold",
                                        ",",
                                        "PingFang MO",
                                        ",",
                                        "PingFang MO Ultralight",
                                        ",",
                                        "PingFang MO Thin",
                                        ",",
                                        "PingFang MO Light",
                                        ",",
                                        "PingFang MO Medium",
                                        ",",
                                        "PingFang MO Semibold",
                                        ",",
                                        "PingFang SC",
                                        ",",
                                        "PingFang SC Ultralight",
                                        ",",
                                        "PingFang SC Thin",
                                        ",",
                                        "PingFang SC Light",
                                        ",",
                                        "PingFang SC Medium",
                                        ",",
                                        "PingFang SC Semibold",
                                        ",",
                                        "PingFang TC",
                                        ",",
                                        "PingFang TC Ultralight",
                                        ",",
                                        "PingFang TC Thin",
                                        ",",
                                        "PingFang TC Light",
                                        ",",
                                        "PingFang TC Medium",
                                        ",",
                                        "PingFang TC Semibold",
                                        ",",
                                        "Plantagenet Cherokee",
                                        ",",
                                        "PT Mono",
                                        ",",
                                        "PT Mono Bold",
                                        ",",
                                        "PT Sans",
                                        ",",
                                        "PT Sans Italic",
                                        ",",
                                        "PT Sans Bold",
                                        ",",
                                        "PT Sans Bold Italic",
                                        ",",
                                        "PT Sans Caption",
                                        ",",
                                        "PT Sans Caption Bold",
                                        ",",
                                        "PT Sans Narrow",
                                        ",",
                                        "PT Sans Narrow Bold",
                                        ",",
                                        "PT Serif",
                                        ",",
                                        "PT Serif Italic",
                                        ",",
                                        "PT Serif Bold",
                                        ",",
                                        "PT Serif Bold Italic",
                                        ",",
                                        "PT Serif Caption",
                                        ",",
                                        "PT Serif Caption Italic",
                                        ",",
                                        "Raanana",
                                        ",",
                                        "Raanana Bold",
                                        ",",
                                        "Rockwell",
                                        ",",
                                        "Rockwell Italic",
                                        ",",
                                        "Rockwell Bold",
                                        ",",
                                        "Rockwell Bold Italic",
                                        ",",
                                        "RODE Noto Sans CJK SC B Bold",
                                        ",",
                                        "RODE Noto Sans CJK SC R",
                                        ",",
                                        "RODE Noto Sans Hindi B Bold",
                                        ",",
                                        "RODE Noto Sans Hindi R",
                                        ",",
                                        "Sana",
                                        ",",
                                        "Sathu",
                                        ",",
                                        "Savoye LET Plain",
                                        ",",
                                        "Sebastian",
                                        ",",
                                        "Sebastian Text",
                                        ",",
                                        "Shree Devanagari 714",
                                        ",",
                                        "Shree Devanagari 714 Italic",
                                        ",",
                                        "Shree Devanagari 714 Bold",
                                        ",",
                                        "Shree Devanagari 714 Bold Italic",
                                        ",",
                                        "SignPainter HouseScript",
                                        ",",
                                        "SignPainter HouseScript Semibold",
                                        ",",
                                        "Silom",
                                        ",",
                                        "Sinhala MN",
                                        ",",
                                        "Sinhala MN Bold",
                                        ",",
                                        "Sinhala Sangam MN",
                                        ",",
                                        "Sinhala Sangam MN Bold",
                                        ",",
                                        "Skia",
                                        ",",
                                        "Skia Light",
                                        ",",
                                        "Skia Bold",
                                        ",",
                                        "Skia Black",
                                        ",",
                                        "Skia Extended",
                                        ",",
                                        "Skia Light Extended",
                                        ",",
                                        "Skia Black Extended",
                                        ",",
                                        "Skia Condensed",
                                        ",",
                                        "Skia Light Condensed",
                                        ",",
                                        "Skia Black Condensed",
                                        ",",
                                        "Snell Roundhand",
                                        ",",
                                        "Snell Roundhand Bold",
                                        ",",
                                        "Snell Roundhand Black",
                                        ",",
                                        "Songti SC",
                                        ",",
                                        "Songti SC Light",
                                        ",",
                                        "Songti SC Bold",
                                        ",",
                                        "Songti SC Black",
                                        ",",
                                        "Songti TC",
                                        ",",
                                        "Songti TC Light",
                                        ",",
                                        "Songti TC Bold",
                                        ",",
                                        "STIX Two Math",
                                        ",",
                                        "STIX Two Text",
                                        ",",
                                        "STIX Two Text Italic",
                                        ",",
                                        "STIX Two Text Medium",
                                        ",",
                                        "STIX Two Text Medium Italic",
                                        ",",
                                        "STIX Two Text SemiBold",
                                        ",",
                                        "STIX Two Text SemiBold Italic",
                                        ",",
                                        "STIX Two Text Bold",
                                        ",",
                                        "STIX Two Text Bold Italic",
                                        ",",
                                        "STSong",
                                        ",",
                                        "Sukhumvit Set Text",
                                        ",",
                                        "Sukhumvit Set Light",
                                        ",",
                                        "Sukhumvit Set Medium",
                                        ",",
                                        "Sukhumvit Set Semi Bold",
                                        ",",
                                        "Sukhumvit Set Bold",
                                        ",",
                                        "Sukhumvit Set Thin",
                                        ",",
                                        "Symbol",
                                        ",",
                                        "Tahoma",
                                        ",",
                                        "Tahoma Bold",
                                        ",",
                                        "Tamil MN",
                                        ",",
                                        "Tamil MN Bold",
                                        ",",
                                        "Tamil Sangam MN",
                                        ",",
                                        "Tamil Sangam MN Bold",
                                        ",",
                                        "Telugu MN",
                                        ",",
                                        "Telugu MN Bold",
                                        ",",
                                        "Telugu Sangam MN",
                                        ",",
                                        "Telugu Sangam MN Bold",
                                        ",",
                                        "Thonburi",
                                        ",",
                                        "Thonburi Light",
                                        ",",
                                        "Thonburi Bold",
                                        ",",
                                        "Times New Roman",
                                        ",",
                                        "Times New Roman Italic",
                                        ",",
                                        "Times New Roman Bold",
                                        ",",
                                        "Times New Roman Bold Italic",
                                        ",",
                                        "Trattatello",
                                        ",",
                                        "Trebuchet MS",
                                        ",",
                                        "Trebuchet MS Italic",
                                        ",",
                                        "Trebuchet MS Bold",
                                        ",",
                                        "Trebuchet MS Bold Italic",
                                        ",",
                                        "Verdana",
                                        ",",
                                        "Verdana Italic",
                                        ",",
                                        "Verdana Bold",
                                        ",",
                                        "Verdana Bold Italic",
                                        ",",
                                        "Waseem",
                                        ",",
                                        "Waseem Light",
                                        ",",
                                        "Webdings",
                                        ",",
                                        "Wingdings",
                                        ",",
                                        "Wingdings 2",
                                        ",",
                                        "Wingdings 3",
                                        ",",
                                        "Zapf Dingbats",
                                        ",",
                                        "Zapfino"
                                    ],
                                    "maxclass": "umenu",
                                    "numinlets": 1,
                                    "numoutlets": 3,
                                    "outlettype": [
                                        "int",
                                        "",
                                        ""
                                    ],
                                    "parameter_enable": 0,
                                    "patching_rect": [
                                        884.0,
                                        407.0,
                                        100.0,
                                        20.0
                                    ],
                                    "presentation": 1,
                                    "presentation_rect": [
                                        56.0,
                                        114.0,
                                        100.0,
                                        20.0
                                    ]
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-147",
                                    "maxclass": "button",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        "bang"
                                    ],
                                    "parameter_enable": 0,
                                    "patching_rect": [
                                        957.0,
                                        350.0,
                                        24.0,
                                        24.0
                                    ]
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-145",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        ""
                                    ],
                                    "patching_rect": [
                                        961.0,
                                        374.0,
                                        43.0,
                                        22.0
                                    ],
                                    "text": "fontlist"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-142",
                                    "maxclass": "newobj",
                                    "numinlets": 0,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        ""
                                    ],
                                    "patching_rect": [
                                        198.0,
                                        461.0,
                                        66.0,
                                        22.0
                                    ],
                                    "text": "r textClose"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-141",
                                    "maxclass": "newobj",
                                    "numinlets": 0,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        ""
                                    ],
                                    "patching_rect": [
                                        127.0,
                                        461.0,
                                        63.0,
                                        22.0
                                    ],
                                    "text": "r textState"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-139",
                                    "linecount": 2,
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        ""
                                    ],
                                    "patching_rect": [
                                        726.0,
                                        219.0,
                                        105.0,
                                        35.0
                                    ],
                                    "text": "vexpr $f1 * 255. @scalarmode 1"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-138",
                                    "maxclass": "message",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        ""
                                    ],
                                    "patching_rect": [
                                        771.0,
                                        263.0,
                                        61.0,
                                        22.0
                                    ],
                                    "presentation": 1,
                                    "presentation_rect": [
                                        84.0,
                                        65.0,
                                        61.0,
                                        22.0
                                    ],
                                    "text": "Edit Color"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-134",
                                    "linecount": 2,
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        ""
                                    ],
                                    "patching_rect": [
                                        745.0,
                                        314.5,
                                        95.0,
                                        35.0
                                    ],
                                    "text": "vexpr $i1 / 255. @scalarmode 1"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-132",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        ""
                                    ],
                                    "patching_rect": [
                                        692.0,
                                        521.0,
                                        83.0,
                                        22.0
                                    ],
                                    "text": "prepend store"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-133",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        ""
                                    ],
                                    "patching_rect": [
                                        692.0,
                                        493.0,
                                        98.0,
                                        22.0
                                    ],
                                    "text": "prepend gl_color"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-130",
                                    "maxclass": "newobj",
                                    "numinlets": 3,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        ""
                                    ],
                                    "patching_rect": [
                                        692.0,
                                        447.0,
                                        123.0,
                                        22.0
                                    ],
                                    "text": "pak f f f"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-129",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [
                                        761.0,
                                        355.0,
                                        63.0,
                                        20.0
                                    ],
                                    "presentation": 1,
                                    "presentation_rect": [
                                        19.0,
                                        65.0,
                                        63.0,
                                        20.0
                                    ],
                                    "text": "Text Color"
                                }
                            },
                            {
                                "box": {
                                    "format": 6,
                                    "id": "obj-127",
                                    "maxclass": "flonum",
                                    "numinlets": 1,
                                    "numoutlets": 2,
                                    "outlettype": [
                                        "",
                                        "bang"
                                    ],
                                    "parameter_enable": 0,
                                    "patching_rect": [
                                        796.0,
                                        420.0,
                                        50.0,
                                        22.0
                                    ],
                                    "presentation": 1,
                                    "presentation_rect": [
                                        125.0,
                                        87.0,
                                        50.0,
                                        22.0
                                    ]
                                }
                            },
                            {
                                "box": {
                                    "format": 6,
                                    "id": "obj-125",
                                    "maxclass": "flonum",
                                    "numinlets": 1,
                                    "numoutlets": 2,
                                    "outlettype": [
                                        "",
                                        "bang"
                                    ],
                                    "parameter_enable": 0,
                                    "patching_rect": [
                                        744.0,
                                        420.0,
                                        50.0,
                                        22.0
                                    ],
                                    "presentation": 1,
                                    "presentation_rect": [
                                        73.0,
                                        87.0,
                                        50.0,
                                        22.0
                                    ]
                                }
                            },
                            {
                                "box": {
                                    "format": 6,
                                    "id": "obj-123",
                                    "maxclass": "flonum",
                                    "numinlets": 1,
                                    "numoutlets": 2,
                                    "outlettype": [
                                        "",
                                        "bang"
                                    ],
                                    "parameter_enable": 0,
                                    "patching_rect": [
                                        692.0,
                                        419.0,
                                        50.0,
                                        22.0
                                    ],
                                    "presentation": 1,
                                    "presentation_rect": [
                                        19.0,
                                        87.0,
                                        50.0,
                                        22.0
                                    ]
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-121",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 3,
                                    "outlettype": [
                                        "float",
                                        "float",
                                        "float"
                                    ],
                                    "patching_rect": [
                                        692.0,
                                        382.0,
                                        123.0,
                                        22.0
                                    ],
                                    "text": "unpack f f f"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-120",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 4,
                                    "outlettype": [
                                        "",
                                        "",
                                        "",
                                        ""
                                    ],
                                    "patching_rect": [
                                        692.0,
                                        347.0,
                                        67.0,
                                        22.0
                                    ],
                                    "saved_object_attributes": {
                                        "embed": 0,
                                        "precision": 6
                                    },
                                    "text": "coll fileTest"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-119",
                                    "maxclass": "message",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        ""
                                    ],
                                    "patching_rect": [
                                        692.0,
                                        321.0,
                                        51.0,
                                        22.0
                                    ],
                                    "text": "gl_color"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-117",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [
                                        516.0,
                                        966.0,
                                        65.0,
                                        22.0
                                    ],
                                    "text": "s textState"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-114",
                                    "maxclass": "button",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        "bang"
                                    ],
                                    "parameter_enable": 0,
                                    "patching_rect": [
                                        745.0,
                                        262.0,
                                        24.0,
                                        24.0
                                    ]
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-112",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 2,
                                    "outlettype": [
                                        "list",
                                        "bang"
                                    ],
                                    "patching_rect": [
                                        745.0,
                                        290.0,
                                        67.0,
                                        22.0
                                    ],
                                    "text": "colorpicker"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-111",
                                    "maxclass": "message",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        ""
                                    ],
                                    "patching_rect": [
                                        701.0,
                                        881.0,
                                        29.5,
                                        22.0
                                    ],
                                    "text": "0"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-109",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [
                                        701.0,
                                        908.0,
                                        68.0,
                                        22.0
                                    ],
                                    "text": "s textClose"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-108",
                                    "maxclass": "message",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        ""
                                    ],
                                    "patching_rect": [
                                        668.0,
                                        881.0,
                                        29.5,
                                        22.0
                                    ],
                                    "text": "1"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-105",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        "bang"
                                    ],
                                    "patching_rect": [
                                        668.0,
                                        852.0,
                                        63.0,
                                        22.0
                                    ],
                                    "text": "closebang"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-49",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [
                                        30.0,
                                        537.0,
                                        57.0,
                                        22.0
                                    ],
                                    "text": "s filepath"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-41",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        ""
                                    ],
                                    "patching_rect": [
                                        30.0,
                                        454.0,
                                        57.0,
                                        22.0
                                    ],
                                    "text": "tosymbol"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-100",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        ""
                                    ],
                                    "patching_rect": [
                                        30.0,
                                        506.0,
                                        83.0,
                                        22.0
                                    ],
                                    "text": "prepend store"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-101",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        ""
                                    ],
                                    "patching_rect": [
                                        30.0,
                                        479.0,
                                        73.0,
                                        22.0
                                    ],
                                    "text": "prepend CH"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-102",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 2,
                                    "outlettype": [
                                        "",
                                        ""
                                    ],
                                    "patching_rect": [
                                        30.0,
                                        429.0,
                                        66.0,
                                        22.0
                                    ],
                                    "text": "zl.filter text"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-80",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        ""
                                    ],
                                    "patching_rect": [
                                        116.0,
                                        290.0,
                                        72.0,
                                        22.0
                                    ],
                                    "text": "prepend set"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-96",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 2,
                                    "outlettype": [
                                        "bang",
                                        ""
                                    ],
                                    "patching_rect": [
                                        85.0,
                                        290.0,
                                        29.5,
                                        22.0
                                    ],
                                    "text": "t b l"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-97",
                                    "maxclass": "message",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        ""
                                    ],
                                    "patching_rect": [
                                        16.0,
                                        219.0,
                                        29.5,
                                        22.0
                                    ],
                                    "text": "CH"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-68",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        "int"
                                    ],
                                    "patching_rect": [
                                        18.0,
                                        194.0,
                                        22.0,
                                        22.0
                                    ],
                                    "text": "t 0"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-98",
                                    "maxclass": "newobj",
                                    "numinlets": 0,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        ""
                                    ],
                                    "patching_rect": [
                                        18.0,
                                        165.0,
                                        60.0,
                                        22.0
                                    ],
                                    "text": "r fileRead"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-99",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 2,
                                    "outlettype": [
                                        "",
                                        ""
                                    ],
                                    "patching_rect": [
                                        16.0,
                                        269.0,
                                        85.0,
                                        22.0
                                    ],
                                    "text": "zl.filter symbol"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-12",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 4,
                                    "outlettype": [
                                        "",
                                        "",
                                        "",
                                        ""
                                    ],
                                    "patching_rect": [
                                        16.0,
                                        240.0,
                                        67.0,
                                        22.0
                                    ],
                                    "saved_object_attributes": {
                                        "embed": 0,
                                        "precision": 6
                                    },
                                    "text": "coll fileTest"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-62",
                                    "maxclass": "message",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        ""
                                    ],
                                    "patching_rect": [
                                        8.0,
                                        333.0,
                                        101.0,
                                        22.0
                                    ],
                                    "presentation": 1,
                                    "presentation_rect": [
                                        251.0,
                                        74.0,
                                        101.0,
                                        22.0
                                    ],
                                    "text": "Coffee Hour Text:"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-63",
                                    "keymode": 1,
                                    "maxclass": "textedit",
                                    "numinlets": 1,
                                    "numoutlets": 4,
                                    "outlettype": [
                                        "",
                                        "int",
                                        "",
                                        ""
                                    ],
                                    "parameter_enable": 0,
                                    "patching_rect": [
                                        109.0,
                                        333.0,
                                        100.0,
                                        59.23653030395508
                                    ],
                                    "presentation": 1,
                                    "presentation_rect": [
                                        206.0,
                                        98.0,
                                        146.0,
                                        36.0
                                    ],
                                    "tabmode": 0
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-95",
                                    "maxclass": "message",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        ""
                                    ],
                                    "patching_rect": [
                                        127.0,
                                        493.0,
                                        61.0,
                                        22.0
                                    ],
                                    "text": "enable $1"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-93",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        "int"
                                    ],
                                    "patching_rect": [
                                        553.0,
                                        815.0,
                                        33.0,
                                        22.0
                                    ],
                                    "text": "== 0"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-92",
                                    "maxclass": "jit.pwindow",
                                    "numinlets": 1,
                                    "numoutlets": 2,
                                    "outlettype": [
                                        "jit_matrix",
                                        ""
                                    ],
                                    "patching_rect": [
                                        27.0,
                                        685.0,
                                        334.0,
                                        218.0
                                    ],
                                    "presentation": 1,
                                    "presentation_rect": [
                                        20.0,
                                        140.0,
                                        334.0,
                                        218.0
                                    ],
                                    "sync": 1
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-88",
                                    "maxclass": "newobj",
                                    "numinlets": 0,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        ""
                                    ],
                                    "patching_rect": [
                                        27.0,
                                        645.0,
                                        51.0,
                                        22.0
                                    ],
                                    "text": "r video2"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-87",
                                    "maxclass": "message",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        ""
                                    ],
                                    "patching_rect": [
                                        536.0,
                                        886.0,
                                        45.0,
                                        22.0
                                    ],
                                    "text": "wclose"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-85",
                                    "maxclass": "message",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        ""
                                    ],
                                    "patching_rect": [
                                        583.0,
                                        886.0,
                                        33.0,
                                        22.0
                                    ],
                                    "text": "front"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-79",
                                    "maxclass": "newobj",
                                    "numinlets": 3,
                                    "numoutlets": 3,
                                    "outlettype": [
                                        "bang",
                                        "bang",
                                        ""
                                    ],
                                    "patching_rect": [
                                        540.0,
                                        855.0,
                                        74.0,
                                        22.0
                                    ],
                                    "text": "sel 0 1"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-78",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 2,
                                    "outlettype": [
                                        "",
                                        ""
                                    ],
                                    "patching_rect": [
                                        536.0,
                                        923.0,
                                        67.0,
                                        22.0
                                    ],
                                    "save": [
                                        "#N",
                                        "thispatcher",
                                        ";",
                                        "#Q",
                                        "end",
                                        ";"
                                    ],
                                    "text": "thispatcher"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-77",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [
                                        276.0,
                                        554.0,
                                        57.0,
                                        22.0
                                    ],
                                    "text": "s filepath"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-71",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        "bang"
                                    ],
                                    "patching_rect": [
                                        276.0,
                                        273.0,
                                        22.0,
                                        22.0
                                    ],
                                    "text": "t b"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-69",
                                    "maxclass": "newobj",
                                    "numinlets": 0,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        ""
                                    ],
                                    "patching_rect": [
                                        276.0,
                                        246.0,
                                        60.0,
                                        22.0
                                    ],
                                    "text": "r fileRead"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-66",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [
                                        584.0,
                                        397.0,
                                        54.0,
                                        20.0
                                    ],
                                    "presentation": 1,
                                    "presentation_rect": [
                                        164.0,
                                        43.0,
                                        54.0,
                                        20.0
                                    ],
                                    "text": "Fontsize"
                                }
                            },
                            {
                                "box": {
                                    "format": 6,
                                    "id": "obj-61",
                                    "maxclass": "flonum",
                                    "numinlets": 1,
                                    "numoutlets": 2,
                                    "outlettype": [
                                        "",
                                        "bang"
                                    ],
                                    "parameter_enable": 0,
                                    "patching_rect": [
                                        571.0,
                                        419.0,
                                        50.0,
                                        22.0
                                    ],
                                    "presentation": 1,
                                    "presentation_rect": [
                                        112.0,
                                        42.0,
                                        50.0,
                                        22.0
                                    ]
                                }
                            },
                            {
                                "box": {
                                    "format": 6,
                                    "id": "obj-59",
                                    "maxclass": "flonum",
                                    "numinlets": 1,
                                    "numoutlets": 2,
                                    "outlettype": [
                                        "",
                                        "bang"
                                    ],
                                    "parameter_enable": 0,
                                    "patching_rect": [
                                        439.0,
                                        419.0,
                                        50.0,
                                        22.0
                                    ],
                                    "presentation": 1,
                                    "presentation_rect": [
                                        112.0,
                                        18.0,
                                        50.0,
                                        22.0
                                    ]
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-57",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [
                                        453.0,
                                        397.0,
                                        71.0,
                                        20.0
                                    ],
                                    "presentation": 1,
                                    "presentation_rect": [
                                        164.0,
                                        19.0,
                                        71.0,
                                        20.0
                                    ],
                                    "text": "Line Length"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-55",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [
                                        342.0,
                                        420.0,
                                        37.0,
                                        20.0
                                    ],
                                    "presentation": 1,
                                    "presentation_rect": [
                                        19.0,
                                        43.0,
                                        37.0,
                                        20.0
                                    ],
                                    "text": "YPos"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-54",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [
                                        237.0,
                                        420.0,
                                        37.0,
                                        20.0
                                    ],
                                    "presentation": 1,
                                    "presentation_rect": [
                                        19.0,
                                        19.0,
                                        37.0,
                                        20.0
                                    ],
                                    "text": "XPos"
                                }
                            },
                            {
                                "box": {
                                    "format": 6,
                                    "id": "obj-48",
                                    "maxclass": "flonum",
                                    "numinlets": 1,
                                    "numoutlets": 2,
                                    "outlettype": [
                                        "",
                                        "bang"
                                    ],
                                    "parameter_enable": 0,
                                    "patching_rect": [
                                        381.0,
                                        419.0,
                                        50.0,
                                        22.0
                                    ],
                                    "presentation": 1,
                                    "presentation_rect": [
                                        58.0,
                                        42.0,
                                        50.0,
                                        22.0
                                    ]
                                }
                            },
                            {
                                "box": {
                                    "format": 6,
                                    "id": "obj-45",
                                    "maxclass": "flonum",
                                    "numinlets": 1,
                                    "numoutlets": 2,
                                    "outlettype": [
                                        "",
                                        "bang"
                                    ],
                                    "parameter_enable": 0,
                                    "patching_rect": [
                                        276.0,
                                        419.0,
                                        50.0,
                                        22.0
                                    ],
                                    "presentation": 1,
                                    "presentation_rect": [
                                        58.0,
                                        18.0,
                                        50.0,
                                        22.0
                                    ]
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-40",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 2,
                                    "outlettype": [
                                        "float",
                                        "float"
                                    ],
                                    "patching_rect": [
                                        276.0,
                                        382.0,
                                        124.0,
                                        22.0
                                    ],
                                    "text": "unpack f f"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-33",
                                    "maxclass": "message",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        ""
                                    ],
                                    "patching_rect": [
                                        571.0,
                                        321.0,
                                        50.0,
                                        22.0
                                    ],
                                    "text": "fontsize"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-35",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 4,
                                    "outlettype": [
                                        "",
                                        "",
                                        "",
                                        ""
                                    ],
                                    "patching_rect": [
                                        571.0,
                                        354.0,
                                        67.0,
                                        22.0
                                    ],
                                    "saved_object_attributes": {
                                        "embed": 0,
                                        "precision": 6
                                    },
                                    "text": "coll fileTest"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-31",
                                    "maxclass": "message",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        ""
                                    ],
                                    "patching_rect": [
                                        439.0,
                                        321.0,
                                        67.0,
                                        22.0
                                    ],
                                    "text": "line_length"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-32",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 4,
                                    "outlettype": [
                                        "",
                                        "",
                                        "",
                                        ""
                                    ],
                                    "patching_rect": [
                                        439.0,
                                        354.0,
                                        67.0,
                                        22.0
                                    ],
                                    "saved_object_attributes": {
                                        "embed": 0,
                                        "precision": 6
                                    },
                                    "text": "coll fileTest"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-27",
                                    "maxclass": "message",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        ""
                                    ],
                                    "patching_rect": [
                                        276.0,
                                        314.0,
                                        50.0,
                                        22.0
                                    ],
                                    "text": "position"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-23",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 4,
                                    "outlettype": [
                                        "",
                                        "",
                                        "",
                                        ""
                                    ],
                                    "patching_rect": [
                                        276.0,
                                        347.0,
                                        67.0,
                                        22.0
                                    ],
                                    "saved_object_attributes": {
                                        "embed": 0,
                                        "precision": 6
                                    },
                                    "text": "coll fileTest"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-22",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        ""
                                    ],
                                    "patching_rect": [
                                        276.0,
                                        460.0,
                                        124.0,
                                        22.0
                                    ],
                                    "text": "pak f f"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-20",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        ""
                                    ],
                                    "patching_rect": [
                                        571.0,
                                        521.0,
                                        83.0,
                                        22.0
                                    ],
                                    "text": "prepend store"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-21",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        ""
                                    ],
                                    "patching_rect": [
                                        571.0,
                                        493.0,
                                        97.0,
                                        22.0
                                    ],
                                    "text": "prepend fontsize"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-19",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        ""
                                    ],
                                    "patching_rect": [
                                        439.0,
                                        521.0,
                                        83.0,
                                        22.0
                                    ],
                                    "text": "prepend store"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-18",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        ""
                                    ],
                                    "patching_rect": [
                                        439.0,
                                        493.0,
                                        114.0,
                                        22.0
                                    ],
                                    "text": "prepend line_length"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-37",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        ""
                                    ],
                                    "patching_rect": [
                                        276.0,
                                        520.0,
                                        83.0,
                                        22.0
                                    ],
                                    "text": "prepend store"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-34",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        ""
                                    ],
                                    "patching_rect": [
                                        276.0,
                                        493.0,
                                        97.0,
                                        22.0
                                    ],
                                    "text": "prepend position"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-89",
                                    "maxclass": "newobj",
                                    "numinlets": 0,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        ""
                                    ],
                                    "patching_rect": [
                                        516.0,
                                        779.0,
                                        57.0,
                                        22.0
                                    ],
                                    "text": "r editText"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-51",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        ""
                                    ],
                                    "patching_rect": [
                                        575.0,
                                        779.0,
                                        70.0,
                                        22.0
                                    ],
                                    "text": "loadmess 1"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-50",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        ""
                                    ],
                                    "patching_rect": [
                                        634.0,
                                        852.0,
                                        32.0,
                                        22.0
                                    ],
                                    "text": "gate"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-75",
                                    "linecount": 2,
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        ""
                                    ],
                                    "patching_rect": [
                                        725.0,
                                        758.0,
                                        134.0,
                                        35.0
                                    ],
                                    "text": "if $i1 >=12 && $i1 < 14 then 1 else 0"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-74",
                                    "linecount": 2,
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        ""
                                    ],
                                    "patching_rect": [
                                        647.0,
                                        808.0,
                                        140.0,
                                        35.0
                                    ],
                                    "text": "if $i1 && $i2 == 1 then 1 else 0"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-72",
                                    "maxclass": "message",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        ""
                                    ],
                                    "patching_rect": [
                                        685.0,
                                        725.0,
                                        29.5,
                                        22.0
                                    ],
                                    "text": "0"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-70",
                                    "maxclass": "message",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        ""
                                    ],
                                    "patching_rect": [
                                        647.0,
                                        725.0,
                                        29.5,
                                        22.0
                                    ],
                                    "text": "1"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-67",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 2,
                                    "outlettype": [
                                        "bang",
                                        ""
                                    ],
                                    "patching_rect": [
                                        647.0,
                                        692.0,
                                        68.0,
                                        22.0
                                    ],
                                    "text": "sel Sunday"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-65",
                                    "maxclass": "message",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        ""
                                    ],
                                    "patching_rect": [
                                        725.0,
                                        725.0,
                                        29.5,
                                        22.0
                                    ],
                                    "text": "$1"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-60",
                                    "linecount": 2,
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        ""
                                    ],
                                    "patching_rect": [
                                        725.0,
                                        685.0,
                                        78.0,
                                        35.0
                                    ],
                                    "text": "fromsymbol @separator :"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-47",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 2,
                                    "outlettype": [
                                        "",
                                        ""
                                    ],
                                    "patching_rect": [
                                        647.0,
                                        659.0,
                                        66.0,
                                        22.0
                                    ],
                                    "text": "unpack s s"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-43",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        "bang"
                                    ],
                                    "patching_rect": [
                                        647.0,
                                        570.0,
                                        126.0,
                                        22.0
                                    ],
                                    "text": "metro 1000 @active 1"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-29",
                                    "maxclass": "message",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        ""
                                    ],
                                    "patching_rect": [
                                        647.0,
                                        600.0,
                                        90.0,
                                        22.0
                                    ],
                                    "text": "date \"+%A %T\""
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-26",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 2,
                                    "outlettype": [
                                        "",
                                        "bang"
                                    ],
                                    "patching_rect": [
                                        647.0,
                                        627.0,
                                        33.0,
                                        22.0
                                    ],
                                    "saved_object_attributes": {
                                        "shell": "(default)"
                                    },
                                    "text": "shell"
                                }
                            },
                            {
                                "box": {
                                    "comment": "",
                                    "id": "obj-90",
                                    "index": 2,
                                    "maxclass": "outlet",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [
                                        634.0,
                                        958.0,
                                        30.0,
                                        30.0
                                    ]
                                }
                            },
                            {
                                "box": {
                                    "comment": "",
                                    "id": "obj-91",
                                    "index": 1,
                                    "maxclass": "outlet",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [
                                        179.0,
                                        533.0,
                                        30.0,
                                        30.0
                                    ]
                                }
                            }
                        ],
                        "lines": [
                            {
                                "patchline": {
                                    "destination": [
                                        "obj-80",
                                        0
                                    ],
                                    "source": [
                                        "obj-1",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "obj-49",
                                        0
                                    ],
                                    "source": [
                                        "obj-100",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "obj-100",
                                        0
                                    ],
                                    "source": [
                                        "obj-101",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "obj-41",
                                        0
                                    ],
                                    "order": 1,
                                    "source": [
                                        "obj-102",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "obj-7",
                                        0
                                    ],
                                    "order": 0,
                                    "source": [
                                        "obj-102",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "obj-108",
                                        0
                                    ],
                                    "order": 1,
                                    "source": [
                                        "obj-105",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "obj-111",
                                        0
                                    ],
                                    "order": 0,
                                    "source": [
                                        "obj-105",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "obj-50",
                                        0
                                    ],
                                    "source": [
                                        "obj-108",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "obj-109",
                                        0
                                    ],
                                    "source": [
                                        "obj-111",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "obj-134",
                                        0
                                    ],
                                    "source": [
                                        "obj-112",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "obj-112",
                                        0
                                    ],
                                    "source": [
                                        "obj-114",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "obj-120",
                                        0
                                    ],
                                    "source": [
                                        "obj-119",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "obj-99",
                                        0
                                    ],
                                    "source": [
                                        "obj-12",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "obj-121",
                                        0
                                    ],
                                    "order": 1,
                                    "source": [
                                        "obj-120",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "obj-139",
                                        0
                                    ],
                                    "order": 0,
                                    "source": [
                                        "obj-120",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "obj-123",
                                        0
                                    ],
                                    "source": [
                                        "obj-121",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "obj-125",
                                        0
                                    ],
                                    "source": [
                                        "obj-121",
                                        1
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "obj-127",
                                        0
                                    ],
                                    "source": [
                                        "obj-121",
                                        2
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "obj-130",
                                        0
                                    ],
                                    "source": [
                                        "obj-123",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "obj-130",
                                        1
                                    ],
                                    "source": [
                                        "obj-125",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "obj-130",
                                        2
                                    ],
                                    "source": [
                                        "obj-127",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "obj-133",
                                        0
                                    ],
                                    "source": [
                                        "obj-130",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "obj-77",
                                        0
                                    ],
                                    "source": [
                                        "obj-132",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "obj-132",
                                        0
                                    ],
                                    "order": 0,
                                    "source": [
                                        "obj-133",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "obj-91",
                                        0
                                    ],
                                    "midpoints": [
                                        701.5,
                                        524.0,
                                        188.5,
                                        524.0
                                    ],
                                    "order": 1,
                                    "source": [
                                        "obj-133",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "obj-121",
                                        0
                                    ],
                                    "source": [
                                        "obj-134",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "obj-114",
                                        0
                                    ],
                                    "source": [
                                        "obj-138",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "obj-112",
                                        0
                                    ],
                                    "source": [
                                        "obj-139",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "obj-95",
                                        0
                                    ],
                                    "source": [
                                        "obj-141",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "obj-95",
                                        0
                                    ],
                                    "source": [
                                        "obj-142",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "obj-150",
                                        0
                                    ],
                                    "source": [
                                        "obj-145",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "obj-145",
                                        0
                                    ],
                                    "source": [
                                        "obj-147",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "obj-151",
                                        0
                                    ],
                                    "source": [
                                        "obj-150",
                                        1
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "obj-152",
                                        0
                                    ],
                                    "source": [
                                        "obj-151",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "obj-150",
                                        0
                                    ],
                                    "midpoints": [
                                        902.0,
                                        527.0,
                                        875.9609375,
                                        527.0,
                                        875.9609375,
                                        397.0,
                                        893.5,
                                        397.0
                                    ],
                                    "order": 1,
                                    "source": [
                                        "obj-152",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "obj-159",
                                        0
                                    ],
                                    "order": 0,
                                    "source": [
                                        "obj-152",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "obj-91",
                                        0
                                    ],
                                    "midpoints": [
                                        902.0,
                                        525.0,
                                        188.5,
                                        525.0
                                    ],
                                    "order": 2,
                                    "source": [
                                        "obj-152",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "obj-147",
                                        0
                                    ],
                                    "source": [
                                        "obj-153",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "obj-156",
                                        0
                                    ],
                                    "source": [
                                        "obj-155",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "obj-158",
                                        0
                                    ],
                                    "source": [
                                        "obj-156",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "obj-150",
                                        0
                                    ],
                                    "source": [
                                        "obj-158",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "obj-77",
                                        0
                                    ],
                                    "midpoints": [
                                        902.0,
                                        548.5,
                                        285.5,
                                        548.5
                                    ],
                                    "source": [
                                        "obj-159",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "obj-3",
                                        0
                                    ],
                                    "source": [
                                        "obj-173",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "obj-19",
                                        0
                                    ],
                                    "order": 0,
                                    "source": [
                                        "obj-18",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "obj-91",
                                        0
                                    ],
                                    "midpoints": [
                                        448.5,
                                        524.15625,
                                        188.5,
                                        524.15625
                                    ],
                                    "order": 1,
                                    "source": [
                                        "obj-18",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "obj-77",
                                        0
                                    ],
                                    "source": [
                                        "obj-19",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "obj-63",
                                        0
                                    ],
                                    "source": [
                                        "obj-2",
                                        1
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "obj-63",
                                        0
                                    ],
                                    "source": [
                                        "obj-2",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "obj-77",
                                        0
                                    ],
                                    "source": [
                                        "obj-20",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "obj-20",
                                        0
                                    ],
                                    "order": 0,
                                    "source": [
                                        "obj-21",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "obj-91",
                                        0
                                    ],
                                    "midpoints": [
                                        580.5,
                                        522.4375,
                                        188.5,
                                        522.4375
                                    ],
                                    "order": 1,
                                    "source": [
                                        "obj-21",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "obj-34",
                                        0
                                    ],
                                    "source": [
                                        "obj-22",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "obj-40",
                                        0
                                    ],
                                    "source": [
                                        "obj-23",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "obj-47",
                                        0
                                    ],
                                    "source": [
                                        "obj-26",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "obj-23",
                                        0
                                    ],
                                    "source": [
                                        "obj-27",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "obj-26",
                                        0
                                    ],
                                    "source": [
                                        "obj-29",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "obj-32",
                                        0
                                    ],
                                    "source": [
                                        "obj-31",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "obj-59",
                                        0
                                    ],
                                    "source": [
                                        "obj-32",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "obj-35",
                                        0
                                    ],
                                    "source": [
                                        "obj-33",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "obj-37",
                                        0
                                    ],
                                    "order": 0,
                                    "source": [
                                        "obj-34",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "obj-91",
                                        0
                                    ],
                                    "midpoints": [
                                        285.5,
                                        521.96484375,
                                        188.5,
                                        521.96484375
                                    ],
                                    "order": 1,
                                    "source": [
                                        "obj-34",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "obj-61",
                                        0
                                    ],
                                    "source": [
                                        "obj-35",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "obj-77",
                                        0
                                    ],
                                    "source": [
                                        "obj-37",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "obj-78",
                                        0
                                    ],
                                    "source": [
                                        "obj-4",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "obj-45",
                                        0
                                    ],
                                    "source": [
                                        "obj-40",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "obj-48",
                                        0
                                    ],
                                    "source": [
                                        "obj-40",
                                        1
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "obj-101",
                                        0
                                    ],
                                    "source": [
                                        "obj-41",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "obj-29",
                                        0
                                    ],
                                    "source": [
                                        "obj-43",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "obj-22",
                                        0
                                    ],
                                    "source": [
                                        "obj-45",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "obj-60",
                                        0
                                    ],
                                    "source": [
                                        "obj-47",
                                        1
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "obj-67",
                                        0
                                    ],
                                    "source": [
                                        "obj-47",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "obj-22",
                                        1
                                    ],
                                    "source": [
                                        "obj-48",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "obj-4",
                                        0
                                    ],
                                    "source": [
                                        "obj-5",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "obj-90",
                                        0
                                    ],
                                    "source": [
                                        "obj-50",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "obj-50",
                                        0
                                    ],
                                    "source": [
                                        "obj-51",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "obj-18",
                                        0
                                    ],
                                    "source": [
                                        "obj-59",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "obj-173",
                                        0
                                    ],
                                    "midpoints": [
                                        156.5,
                                        453.6015625,
                                        9.5,
                                        453.6015625
                                    ],
                                    "source": [
                                        "obj-6",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "obj-65",
                                        0
                                    ],
                                    "source": [
                                        "obj-60",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "obj-21",
                                        0
                                    ],
                                    "source": [
                                        "obj-61",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "obj-102",
                                        0
                                    ],
                                    "order": 1,
                                    "source": [
                                        "obj-63",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "obj-91",
                                        0
                                    ],
                                    "midpoints": [
                                        118.5,
                                        523.3995151519775,
                                        188.5,
                                        523.3995151519775
                                    ],
                                    "order": 0,
                                    "source": [
                                        "obj-63",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "obj-75",
                                        0
                                    ],
                                    "source": [
                                        "obj-65",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "obj-70",
                                        0
                                    ],
                                    "source": [
                                        "obj-67",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "obj-72",
                                        0
                                    ],
                                    "source": [
                                        "obj-67",
                                        1
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "obj-97",
                                        0
                                    ],
                                    "source": [
                                        "obj-68",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "obj-71",
                                        0
                                    ],
                                    "source": [
                                        "obj-69",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "obj-6",
                                        0
                                    ],
                                    "source": [
                                        "obj-7",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "obj-74",
                                        0
                                    ],
                                    "source": [
                                        "obj-70",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "obj-119",
                                        0
                                    ],
                                    "order": 1,
                                    "source": [
                                        "obj-71",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "obj-155",
                                        0
                                    ],
                                    "order": 0,
                                    "source": [
                                        "obj-71",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "obj-27",
                                        0
                                    ],
                                    "order": 4,
                                    "source": [
                                        "obj-71",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "obj-31",
                                        0
                                    ],
                                    "order": 3,
                                    "source": [
                                        "obj-71",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "obj-33",
                                        0
                                    ],
                                    "order": 2,
                                    "source": [
                                        "obj-71",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "obj-74",
                                        0
                                    ],
                                    "source": [
                                        "obj-72",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "obj-50",
                                        1
                                    ],
                                    "source": [
                                        "obj-74",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "obj-74",
                                        1
                                    ],
                                    "source": [
                                        "obj-75",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "obj-85",
                                        0
                                    ],
                                    "source": [
                                        "obj-79",
                                        1
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "obj-87",
                                        0
                                    ],
                                    "source": [
                                        "obj-79",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "obj-2",
                                        0
                                    ],
                                    "source": [
                                        "obj-80",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "obj-78",
                                        0
                                    ],
                                    "source": [
                                        "obj-85",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "obj-78",
                                        0
                                    ],
                                    "source": [
                                        "obj-87",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "obj-92",
                                        0
                                    ],
                                    "source": [
                                        "obj-88",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "obj-117",
                                        0
                                    ],
                                    "order": 2,
                                    "source": [
                                        "obj-89",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "obj-79",
                                        0
                                    ],
                                    "order": 1,
                                    "source": [
                                        "obj-89",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "obj-93",
                                        0
                                    ],
                                    "order": 0,
                                    "source": [
                                        "obj-89",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "obj-50",
                                        0
                                    ],
                                    "source": [
                                        "obj-93",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "obj-91",
                                        0
                                    ],
                                    "source": [
                                        "obj-95",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "obj-63",
                                        0
                                    ],
                                    "source": [
                                        "obj-96",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "obj-80",
                                        0
                                    ],
                                    "source": [
                                        "obj-96",
                                        1
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "obj-12",
                                        0
                                    ],
                                    "source": [
                                        "obj-97",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "obj-68",
                                        0
                                    ],
                                    "source": [
                                        "obj-98",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "obj-96",
                                        0
                                    ],
                                    "source": [
                                        "obj-99",
                                        0
                                    ]
                                }
                            }
                        ]
                    },
                    "patching_rect": [
                        1112.0,
                        293.0,
                        77.0,
                        22.0
                    ],
                    "text": "p textControl"
                }
            },
            {
                "box": {
                    "id": "obj-88",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [
                        735.5,
                        300.0,
                        59.0,
                        22.0
                    ],
                    "text": "s editText"
                }
            },
            {
                "box": {
                    "id": "obj-87",
                    "maxclass": "newobj",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [
                        ""
                    ],
                    "patching_rect": [
                        874.0,
                        300.0,
                        32.0,
                        22.0
                    ],
                    "text": "gate"
                }
            },
            {
                "box": {
                    "id": "obj-84",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [
                        "bang"
                    ],
                    "patching_rect": [
                        872.0,
                        123.0,
                        58.0,
                        22.0
                    ],
                    "text": "loadbang"
                }
            },
            {
                "box": {
                    "id": "obj-82",
                    "linecount": 2,
                    "maxclass": "message",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [
                        ""
                    ],
                    "patching_rect": [
                        872.0,
                        152.0,
                        135.0,
                        35.0
                    ],
                    "text": ";\rmax getruntime runtime"
                }
            },
            {
                "box": {
                    "id": "obj-83",
                    "maxclass": "newobj",
                    "numinlets": 0,
                    "numoutlets": 1,
                    "outlettype": [
                        ""
                    ],
                    "patching_rect": [
                        874.0,
                        238.0,
                        91.0,
                        22.0
                    ],
                    "text": "receive runtime"
                }
            },
            {
                "box": {
                    "id": "obj-22",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [
                        "bang"
                    ],
                    "patching_rect": [
                        887.0,
                        271.0,
                        63.0,
                        22.0
                    ],
                    "text": "closebang"
                }
            },
            {
                "box": {
                    "id": "obj-11",
                    "linecount": 2,
                    "maxclass": "message",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [
                        ""
                    ],
                    "patching_rect": [
                        874.0,
                        329.0,
                        54.0,
                        35.0
                    ],
                    "text": ";\rmax quit"
                }
            },
            {
                "box": {
                    "id": "obj-10",
                    "maxclass": "message",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [
                        ""
                    ],
                    "patching_rect": [
                        680.0,
                        104.0,
                        63.0,
                        22.0
                    ],
                    "text": "writeagain"
                }
            },
            {
                "box": {
                    "id": "obj-4",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [
                        "bang",
                        ""
                    ],
                    "patching_rect": [
                        680.0,
                        73.0,
                        72.0,
                        22.0
                    ],
                    "text": "t b l"
                }
            },
            {
                "box": {
                    "id": "obj-3",
                    "maxclass": "newobj",
                    "numinlets": 0,
                    "numoutlets": 1,
                    "outlettype": [
                        ""
                    ],
                    "patching_rect": [
                        680.0,
                        47.0,
                        55.0,
                        22.0
                    ],
                    "text": "r filepath"
                }
            },
            {
                "box": {
                    "id": "obj-6",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [
                        ""
                    ],
                    "patching_rect": [
                        766.5,
                        73.0,
                        57.0,
                        22.0
                    ],
                    "text": "tosymbol"
                }
            },
            {
                "box": {
                    "id": "obj-61",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [
                        ""
                    ],
                    "patching_rect": [
                        766.5,
                        104.0,
                        80.0,
                        22.0
                    ],
                    "text": "prepend read"
                }
            },
            {
                "box": {
                    "id": "obj-7",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [
                        "bang"
                    ],
                    "patching_rect": [
                        511.0,
                        49.0,
                        58.0,
                        22.0
                    ],
                    "text": "loadbang"
                }
            },
            {
                "box": {
                    "id": "obj-55",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [
                        ""
                    ],
                    "patching_rect": [
                        766.5,
                        45.0,
                        278.0,
                        22.0
                    ],
                    "text": "sprintf %sContent Display.app/Contents/filepath.txt"
                }
            },
            {
                "box": {
                    "id": "obj-8",
                    "maxclass": "newobj",
                    "numinlets": 0,
                    "numoutlets": 1,
                    "outlettype": [
                        ""
                    ],
                    "patching_rect": [
                        766.5,
                        14.0,
                        66.0,
                        22.0
                    ],
                    "text": "r app_path"
                }
            },
            {
                "box": {
                    "id": "obj-9",
                    "linecount": 2,
                    "maxclass": "message",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [
                        ""
                    ],
                    "patching_rect": [
                        511.0,
                        79.0,
                        157.0,
                        35.0
                    ],
                    "text": ";\rmax sendapppath app_path"
                }
            },
            {
                "box": {
                    "id": "obj-102",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [
                        130.0,
                        17.0,
                        85.0,
                        22.0
                    ],
                    "text": "s openFolders"
                }
            },
            {
                "box": {
                    "id": "obj-98",
                    "maxclass": "message",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [
                        ""
                    ],
                    "patching_rect": [
                        130.0,
                        -11.0,
                        75.0,
                        22.0
                    ],
                    "presentation": 1,
                    "presentation_rect": [
                        94.0,
                        2.0,
                        75.0,
                        22.0
                    ],
                    "text": "Open Folder"
                }
            },
            {
                "box": {
                    "id": "obj-92",
                    "maxclass": "newobj",
                    "numinlets": 0,
                    "numoutlets": 0,
                    "patcher": {
                        "fileversion": 1,
                        "appversion": {
                            "major": 9,
                            "minor": 1,
                            "revision": 2,
                            "architecture": "x64",
                            "modernui": 1
                        },
                        "classnamespace": "box",
                        "rect": [
                            16.0,
                            431.0,
                            656.0,
                            275.0
                        ],
                        "openinpresentation": 1,
                        "toolbars_unpinned_last_save": 15,
                        "title": "Video Folders",
                        "boxes": [
                            {
                                "box": {
                                    "id": "obj-15",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        ""
                                    ],
                                    "patching_rect": [
                                        683.6734628677368,
                                        644.0,
                                        75.0,
                                        22.0
                                    ],
                                    "text": "prepend title"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-2",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        ""
                                    ],
                                    "patching_rect": [
                                        683.6734628677368,
                                        614.4081635475159,
                                        146.0,
                                        22.0
                                    ],
                                    "text": "loadmess \"Video Folders\""
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-17",
                                    "maxclass": "newobj",
                                    "numinlets": 0,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        ""
                                    ],
                                    "patching_rect": [
                                        763.0,
                                        644.0,
                                        83.0,
                                        22.0
                                    ],
                                    "text": "r openFolders"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-14",
                                    "maxclass": "message",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        ""
                                    ],
                                    "patching_rect": [
                                        763.0,
                                        672.0,
                                        33.0,
                                        22.0
                                    ],
                                    "text": "front"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-1",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 2,
                                    "outlettype": [
                                        "",
                                        ""
                                    ],
                                    "patching_rect": [
                                        763.0,
                                        699.0,
                                        67.0,
                                        22.0
                                    ],
                                    "save": [
                                        "#N",
                                        "thispatcher",
                                        ";",
                                        "#Q",
                                        "end",
                                        ";"
                                    ],
                                    "text": "thispatcher"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-11",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        ""
                                    ],
                                    "patching_rect": [
                                        567.0,
                                        498.0,
                                        55.0,
                                        22.0
                                    ],
                                    "text": "pipe 300"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-12",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        ""
                                    ],
                                    "patching_rect": [
                                        566.0,
                                        524.0,
                                        72.0,
                                        22.0
                                    ],
                                    "text": "prepend set"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-13",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        ""
                                    ],
                                    "patching_rect": [
                                        554.0,
                                        458.0,
                                        79.0,
                                        22.0
                                    ],
                                    "text": "loadmess set"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-28",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [
                                        554.0,
                                        559.0,
                                        79.0,
                                        20.0
                                    ],
                                    "presentation": 1,
                                    "presentation_rect": [
                                        426.0,
                                        155.0,
                                        192.0,
                                        20.0
                                    ]
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-33",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        ""
                                    ],
                                    "patcher": {
                                        "fileversion": 1,
                                        "appversion": {
                                            "major": 9,
                                            "minor": 1,
                                            "revision": 2,
                                            "architecture": "x64",
                                            "modernui": 1
                                        },
                                        "classnamespace": "box",
                                        "rect": [
                                            84.0,
                                            168.0,
                                            1000.0,
                                            780.0
                                        ],
                                        "boxes": [
                                            {
                                                "box": {
                                                    "id": "obj-8",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 2,
                                                    "outlettype": [
                                                        "bang",
                                                        ""
                                                    ],
                                                    "patching_rect": [
                                                        182.0,
                                                        225.0,
                                                        29.5,
                                                        22.0
                                                    ],
                                                    "text": "t b l"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-2",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 1,
                                                    "outlettype": [
                                                        "bang"
                                                    ],
                                                    "patching_rect": [
                                                        182.0,
                                                        252.0,
                                                        55.0,
                                                        22.0
                                                    ],
                                                    "text": "filewatch"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-14",
                                                    "maxclass": "message",
                                                    "numinlets": 2,
                                                    "numoutlets": 1,
                                                    "outlettype": [
                                                        ""
                                                    ],
                                                    "patching_rect": [
                                                        29.0,
                                                        64.0,
                                                        29.5,
                                                        22.0
                                                    ],
                                                    "text": "3"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-9",
                                                    "maxclass": "newobj",
                                                    "numinlets": 0,
                                                    "numoutlets": 1,
                                                    "outlettype": [
                                                        ""
                                                    ],
                                                    "patching_rect": [
                                                        29.0,
                                                        40.0,
                                                        60.0,
                                                        22.0
                                                    ],
                                                    "text": "r fileRead"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-21",
                                                    "maxclass": "button",
                                                    "numinlets": 1,
                                                    "numoutlets": 1,
                                                    "outlettype": [
                                                        "bang"
                                                    ],
                                                    "parameter_enable": 0,
                                                    "patching_rect": [
                                                        232.0,
                                                        359.0,
                                                        24.0,
                                                        24.0
                                                    ]
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-10",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 1,
                                                    "outlettype": [
                                                        ""
                                                    ],
                                                    "patching_rect": [
                                                        90.0,
                                                        356.0,
                                                        63.0,
                                                        22.0
                                                    ],
                                                    "text": "prepend 3"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-1",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 0,
                                                    "patching_rect": [
                                                        90.0,
                                                        388.0,
                                                        57.0,
                                                        22.0
                                                    ],
                                                    "text": "s filepath"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-18",
                                                    "maxclass": "newobj",
                                                    "numinlets": 2,
                                                    "numoutlets": 2,
                                                    "outlettype": [
                                                        "",
                                                        ""
                                                    ],
                                                    "patching_rect": [
                                                        29.0,
                                                        122.0,
                                                        85.0,
                                                        22.0
                                                    ],
                                                    "text": "zl.filter symbol"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-12",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 4,
                                                    "outlettype": [
                                                        "",
                                                        "",
                                                        "",
                                                        ""
                                                    ],
                                                    "patching_rect": [
                                                        29.0,
                                                        93.0,
                                                        67.0,
                                                        22.0
                                                    ],
                                                    "saved_object_attributes": {
                                                        "embed": 0,
                                                        "precision": 6
                                                    },
                                                    "text": "coll fileTest"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-7",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 2,
                                                    "outlettype": [
                                                        "bang",
                                                        ""
                                                    ],
                                                    "patching_rect": [
                                                        173.0,
                                                        351.0,
                                                        29.5,
                                                        22.0
                                                    ],
                                                    "text": "t b l"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-6",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 1,
                                                    "outlettype": [
                                                        "bang"
                                                    ],
                                                    "patching_rect": [
                                                        173.0,
                                                        391.0,
                                                        55.0,
                                                        22.0
                                                    ],
                                                    "text": "filewatch"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-5",
                                                    "maxclass": "message",
                                                    "numinlets": 2,
                                                    "numoutlets": 1,
                                                    "outlettype": [
                                                        ""
                                                    ],
                                                    "patching_rect": [
                                                        273.0,
                                                        229.0,
                                                        42.0,
                                                        22.0
                                                    ],
                                                    "text": "open ."
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-3",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 2,
                                                    "outlettype": [
                                                        "bang",
                                                        ""
                                                    ],
                                                    "patching_rect": [
                                                        325.0,
                                                        196.0,
                                                        29.5,
                                                        22.0
                                                    ],
                                                    "text": "t b l"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-11",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 0,
                                                    "patching_rect": [
                                                        335.5,
                                                        329.0,
                                                        32.0,
                                                        22.0
                                                    ],
                                                    "text": "print"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-205",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 1,
                                                    "outlettype": [
                                                        ""
                                                    ],
                                                    "patching_rect": [
                                                        325.0,
                                                        158.0,
                                                        71.0,
                                                        22.0
                                                    ],
                                                    "text": "prepend wd"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-204",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 2,
                                                    "outlettype": [
                                                        "",
                                                        "bang"
                                                    ],
                                                    "patching_rect": [
                                                        335.5,
                                                        293.0,
                                                        33.0,
                                                        22.0
                                                    ],
                                                    "saved_object_attributes": {
                                                        "shell": "(default)",
                                                        "wd": "~/Library/Mobile Documents/com~apple~CloudDocs/FCCLA/Service Midrolls/Winter Pre-Roll/"
                                                    },
                                                    "text": "shell"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-201",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 2,
                                                    "outlettype": [
                                                        "bang",
                                                        ""
                                                    ],
                                                    "patching_rect": [
                                                        119.58813533186913,
                                                        152.2832087278366,
                                                        29.5,
                                                        22.0
                                                    ],
                                                    "text": "t b l"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-198",
                                                    "maxclass": "message",
                                                    "numinlets": 2,
                                                    "numoutlets": 1,
                                                    "outlettype": [
                                                        ""
                                                    ],
                                                    "patching_rect": [
                                                        329.0,
                                                        107.60235694050789,
                                                        629.0,
                                                        22.0
                                                    ],
                                                    "text": "\"Macintosh HD:/Users/c/Library/Mobile Documents/com~apple~CloudDocs/FCCLA/Stream Videos/Saints Day/\""
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-195",
                                                    "linecount": 9,
                                                    "maxclass": "message",
                                                    "numinlets": 2,
                                                    "numoutlets": 1,
                                                    "outlettype": [
                                                        ""
                                                    ],
                                                    "patching_rect": [
                                                        50.0,
                                                        196.0,
                                                        93.1914913058281,
                                                        129.0
                                                    ],
                                                    "text": "\"Macintosh HD:/Users/c/Library/Mobile Documents/com~apple~CloudDocs/FCCLA/Stream Videos/Saints Day/\""
                                                }
                                            },
                                            {
                                                "box": {
                                                    "comment": "",
                                                    "id": "obj-210",
                                                    "index": 1,
                                                    "maxclass": "inlet",
                                                    "numinlets": 0,
                                                    "numoutlets": 1,
                                                    "outlettype": [
                                                        ""
                                                    ],
                                                    "patching_rect": [
                                                        119.58812782168388,
                                                        39.99999974902344,
                                                        30.0,
                                                        30.0
                                                    ]
                                                }
                                            },
                                            {
                                                "box": {
                                                    "comment": "",
                                                    "id": "obj-211",
                                                    "index": 2,
                                                    "maxclass": "inlet",
                                                    "numinlets": 0,
                                                    "numoutlets": 1,
                                                    "outlettype": [
                                                        "bang"
                                                    ],
                                                    "patching_rect": [
                                                        328.52428482168386,
                                                        39.99999974902344,
                                                        30.0,
                                                        30.0
                                                    ]
                                                }
                                            },
                                            {
                                                "box": {
                                                    "comment": "",
                                                    "id": "obj-212",
                                                    "index": 1,
                                                    "maxclass": "outlet",
                                                    "numinlets": 1,
                                                    "numoutlets": 0,
                                                    "patching_rect": [
                                                        50.0,
                                                        352.0,
                                                        30.0,
                                                        30.0
                                                    ]
                                                }
                                            }
                                        ],
                                        "lines": [
                                            {
                                                "patchline": {
                                                    "destination": [
                                                        "obj-1",
                                                        0
                                                    ],
                                                    "source": [
                                                        "obj-10",
                                                        0
                                                    ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [
                                                        "obj-18",
                                                        0
                                                    ],
                                                    "source": [
                                                        "obj-12",
                                                        0
                                                    ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [
                                                        "obj-12",
                                                        0
                                                    ],
                                                    "source": [
                                                        "obj-14",
                                                        0
                                                    ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [
                                                        "obj-201",
                                                        0
                                                    ],
                                                    "source": [
                                                        "obj-18",
                                                        0
                                                    ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [
                                                        "obj-10",
                                                        0
                                                    ],
                                                    "order": 3,
                                                    "source": [
                                                        "obj-195",
                                                        0
                                                    ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [
                                                        "obj-198",
                                                        1
                                                    ],
                                                    "order": 0,
                                                    "source": [
                                                        "obj-195",
                                                        0
                                                    ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [
                                                        "obj-212",
                                                        0
                                                    ],
                                                    "order": 4,
                                                    "source": [
                                                        "obj-195",
                                                        0
                                                    ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [
                                                        "obj-7",
                                                        0
                                                    ],
                                                    "order": 2,
                                                    "source": [
                                                        "obj-195",
                                                        0
                                                    ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [
                                                        "obj-8",
                                                        0
                                                    ],
                                                    "order": 1,
                                                    "source": [
                                                        "obj-195",
                                                        0
                                                    ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [
                                                        "obj-205",
                                                        0
                                                    ],
                                                    "source": [
                                                        "obj-198",
                                                        0
                                                    ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [
                                                        "obj-195",
                                                        0
                                                    ],
                                                    "source": [
                                                        "obj-2",
                                                        0
                                                    ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [
                                                        "obj-195",
                                                        1
                                                    ],
                                                    "source": [
                                                        "obj-201",
                                                        1
                                                    ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [
                                                        "obj-195",
                                                        0
                                                    ],
                                                    "source": [
                                                        "obj-201",
                                                        0
                                                    ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [
                                                        "obj-11",
                                                        0
                                                    ],
                                                    "source": [
                                                        "obj-204",
                                                        0
                                                    ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [
                                                        "obj-3",
                                                        0
                                                    ],
                                                    "source": [
                                                        "obj-205",
                                                        0
                                                    ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [
                                                        "obj-201",
                                                        0
                                                    ],
                                                    "source": [
                                                        "obj-210",
                                                        0
                                                    ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [
                                                        "obj-198",
                                                        0
                                                    ],
                                                    "source": [
                                                        "obj-211",
                                                        0
                                                    ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [
                                                        "obj-204",
                                                        0
                                                    ],
                                                    "source": [
                                                        "obj-3",
                                                        1
                                                    ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [
                                                        "obj-5",
                                                        0
                                                    ],
                                                    "source": [
                                                        "obj-3",
                                                        0
                                                    ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [
                                                        "obj-204",
                                                        0
                                                    ],
                                                    "source": [
                                                        "obj-5",
                                                        0
                                                    ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [
                                                        "obj-195",
                                                        0
                                                    ],
                                                    "source": [
                                                        "obj-6",
                                                        0
                                                    ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [
                                                        "obj-6",
                                                        0
                                                    ],
                                                    "source": [
                                                        "obj-7",
                                                        1
                                                    ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [
                                                        "obj-6",
                                                        0
                                                    ],
                                                    "source": [
                                                        "obj-7",
                                                        0
                                                    ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [
                                                        "obj-2",
                                                        0
                                                    ],
                                                    "source": [
                                                        "obj-8",
                                                        1
                                                    ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [
                                                        "obj-2",
                                                        0
                                                    ],
                                                    "source": [
                                                        "obj-8",
                                                        0
                                                    ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [
                                                        "obj-14",
                                                        0
                                                    ],
                                                    "source": [
                                                        "obj-9",
                                                        0
                                                    ]
                                                }
                                            }
                                        ]
                                    },
                                    "patching_rect": [
                                        410.0,
                                        468.0,
                                        108.0,
                                        22.0
                                    ],
                                    "text": "p folderProcessing",
                                    "varname": "folderProcessing[3]"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-37",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [
                                        570.0,
                                        387.0,
                                        75.0,
                                        20.0
                                    ],
                                    "presentation": 1,
                                    "presentation_rect": [
                                        328.0,
                                        204.0,
                                        75.0,
                                        20.0
                                    ],
                                    "text": "Open Folder"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-49",
                                    "maxclass": "button",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        "bang"
                                    ],
                                    "parameter_enable": 0,
                                    "patching_rect": [
                                        544.0,
                                        384.0,
                                        24.0,
                                        24.0
                                    ],
                                    "presentation": 1,
                                    "presentation_rect": [
                                        302.0,
                                        201.0,
                                        24.0,
                                        24.0
                                    ]
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-50",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [
                                        420.0,
                                        424.0,
                                        101.0,
                                        20.0
                                    ],
                                    "presentation": 1,
                                    "presentation_rect": [
                                        312.0,
                                        165.0,
                                        101.0,
                                        20.0
                                    ],
                                    "text": "Drop Folder Here"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-51",
                                    "maxclass": "dropfile",
                                    "numinlets": 1,
                                    "numoutlets": 2,
                                    "outlettype": [
                                        "",
                                        ""
                                    ],
                                    "patching_rect": [
                                        410.0,
                                        414.0,
                                        122.55319404602051,
                                        42.12766045331955
                                    ],
                                    "presentation": 1,
                                    "presentation_rect": [
                                        302.0,
                                        155.0,
                                        122.55319404602051,
                                        42.12766045331955
                                    ]
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-56",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [
                                        635.0,
                                        559.0,
                                        83.0,
                                        20.0
                                    ],
                                    "presentation": 1,
                                    "presentation_rect": [
                                        302.0,
                                        133.0,
                                        99.0,
                                        20.0
                                    ],
                                    "text": "Events Folder"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-25",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        ""
                                    ],
                                    "patching_rect": [
                                        731.0,
                                        160.0,
                                        55.0,
                                        22.0
                                    ],
                                    "text": "pipe 300"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-123",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        ""
                                    ],
                                    "patching_rect": [
                                        730.0,
                                        187.0,
                                        72.0,
                                        22.0
                                    ],
                                    "text": "prepend set"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-124",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        ""
                                    ],
                                    "patching_rect": [
                                        719.0,
                                        120.0,
                                        79.0,
                                        22.0
                                    ],
                                    "text": "loadmess set"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-125",
                                    "linecount": 10,
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [
                                        719.0,
                                        219.0,
                                        79.0,
                                        141.0
                                    ],
                                    "presentation": 1,
                                    "presentation_linecount": 6,
                                    "presentation_rect": [
                                        152.0,
                                        159.12766045331955,
                                        140.0,
                                        87.0
                                    ],
                                    "text": "Macintosh HD:/Users/c/Library/Mobile Documents/com~apple~CloudDocs/FCCLA/Stream Videos/Saints Day/"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-79",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        ""
                                    ],
                                    "patching_rect": [
                                        233.0,
                                        498.0,
                                        55.0,
                                        22.0
                                    ],
                                    "text": "pipe 300"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-80",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        ""
                                    ],
                                    "patching_rect": [
                                        232.0,
                                        524.0,
                                        72.0,
                                        22.0
                                    ],
                                    "text": "prepend set"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-81",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        ""
                                    ],
                                    "patching_rect": [
                                        220.0,
                                        458.0,
                                        79.0,
                                        22.0
                                    ],
                                    "text": "loadmess set"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-82",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [
                                        220.0,
                                        559.0,
                                        79.0,
                                        20.0
                                    ],
                                    "presentation": 1,
                                    "presentation_rect": [
                                        426.0,
                                        50.563830226659775,
                                        192.0,
                                        20.0
                                    ]
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-83",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        ""
                                    ],
                                    "patcher": {
                                        "fileversion": 1,
                                        "appversion": {
                                            "major": 9,
                                            "minor": 1,
                                            "revision": 2,
                                            "architecture": "x64",
                                            "modernui": 1
                                        },
                                        "classnamespace": "box",
                                        "rect": [
                                            58.0,
                                            168.0,
                                            1000.0,
                                            780.0
                                        ],
                                        "boxes": [
                                            {
                                                "box": {
                                                    "id": "obj-4",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 2,
                                                    "outlettype": [
                                                        "bang",
                                                        ""
                                                    ],
                                                    "patching_rect": [
                                                        182.0,
                                                        225.0,
                                                        29.5,
                                                        22.0
                                                    ],
                                                    "text": "t b l"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-9",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 1,
                                                    "outlettype": [
                                                        "bang"
                                                    ],
                                                    "patching_rect": [
                                                        182.0,
                                                        252.0,
                                                        55.0,
                                                        22.0
                                                    ],
                                                    "text": "filewatch"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-8",
                                                    "maxclass": "message",
                                                    "numinlets": 2,
                                                    "numoutlets": 1,
                                                    "outlettype": [
                                                        ""
                                                    ],
                                                    "patching_rect": [
                                                        27.0,
                                                        61.0,
                                                        29.5,
                                                        22.0
                                                    ],
                                                    "text": "2"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-2",
                                                    "maxclass": "newobj",
                                                    "numinlets": 0,
                                                    "numoutlets": 1,
                                                    "outlettype": [
                                                        ""
                                                    ],
                                                    "patching_rect": [
                                                        29.0,
                                                        28.0,
                                                        60.0,
                                                        22.0
                                                    ],
                                                    "text": "r fileRead"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-10",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 1,
                                                    "outlettype": [
                                                        ""
                                                    ],
                                                    "patching_rect": [
                                                        90.0,
                                                        356.0,
                                                        63.0,
                                                        22.0
                                                    ],
                                                    "text": "prepend 2"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-1",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 0,
                                                    "patching_rect": [
                                                        90.0,
                                                        388.0,
                                                        57.0,
                                                        22.0
                                                    ],
                                                    "text": "s filepath"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-18",
                                                    "maxclass": "newobj",
                                                    "numinlets": 2,
                                                    "numoutlets": 2,
                                                    "outlettype": [
                                                        "",
                                                        ""
                                                    ],
                                                    "patching_rect": [
                                                        29.0,
                                                        122.0,
                                                        85.0,
                                                        22.0
                                                    ],
                                                    "text": "zl.filter symbol"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-12",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 4,
                                                    "outlettype": [
                                                        "",
                                                        "",
                                                        "",
                                                        ""
                                                    ],
                                                    "patching_rect": [
                                                        29.0,
                                                        93.0,
                                                        67.0,
                                                        22.0
                                                    ],
                                                    "saved_object_attributes": {
                                                        "embed": 0,
                                                        "precision": 6
                                                    },
                                                    "text": "coll fileTest"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-7",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 2,
                                                    "outlettype": [
                                                        "bang",
                                                        ""
                                                    ],
                                                    "patching_rect": [
                                                        173.0,
                                                        351.0,
                                                        29.5,
                                                        22.0
                                                    ],
                                                    "text": "t b l"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-6",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 1,
                                                    "outlettype": [
                                                        "bang"
                                                    ],
                                                    "patching_rect": [
                                                        173.0,
                                                        391.0,
                                                        55.0,
                                                        22.0
                                                    ],
                                                    "text": "filewatch"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-5",
                                                    "maxclass": "message",
                                                    "numinlets": 2,
                                                    "numoutlets": 1,
                                                    "outlettype": [
                                                        ""
                                                    ],
                                                    "patching_rect": [
                                                        273.0,
                                                        229.0,
                                                        42.0,
                                                        22.0
                                                    ],
                                                    "text": "open ."
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-3",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 2,
                                                    "outlettype": [
                                                        "bang",
                                                        ""
                                                    ],
                                                    "patching_rect": [
                                                        325.0,
                                                        196.0,
                                                        29.5,
                                                        22.0
                                                    ],
                                                    "text": "t b l"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-11",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 0,
                                                    "patching_rect": [
                                                        335.5,
                                                        329.0,
                                                        32.0,
                                                        22.0
                                                    ],
                                                    "text": "print"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-205",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 1,
                                                    "outlettype": [
                                                        ""
                                                    ],
                                                    "patching_rect": [
                                                        325.0,
                                                        158.0,
                                                        71.0,
                                                        22.0
                                                    ],
                                                    "text": "prepend wd"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-204",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 2,
                                                    "outlettype": [
                                                        "",
                                                        "bang"
                                                    ],
                                                    "patching_rect": [
                                                        335.5,
                                                        293.0,
                                                        33.0,
                                                        22.0
                                                    ],
                                                    "saved_object_attributes": {
                                                        "shell": "(default)",
                                                        "wd": "~/Library/Mobile Documents/com~apple~CloudDocs/FCCLA/Service Midrolls/Winter Pre-Roll/"
                                                    },
                                                    "text": "shell"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-201",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 2,
                                                    "outlettype": [
                                                        "bang",
                                                        ""
                                                    ],
                                                    "patching_rect": [
                                                        119.58813533186913,
                                                        152.2832087278366,
                                                        29.5,
                                                        22.0
                                                    ],
                                                    "text": "t b l"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-198",
                                                    "maxclass": "message",
                                                    "numinlets": 2,
                                                    "numoutlets": 1,
                                                    "outlettype": [
                                                        ""
                                                    ],
                                                    "patching_rect": [
                                                        329.0,
                                                        107.60235694050789,
                                                        629.0,
                                                        22.0
                                                    ],
                                                    "text": "\"Macintosh HD:/Users/c/Downloads/give today!-3/\""
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-195",
                                                    "linecount": 4,
                                                    "maxclass": "message",
                                                    "numinlets": 2,
                                                    "numoutlets": 1,
                                                    "outlettype": [
                                                        ""
                                                    ],
                                                    "patching_rect": [
                                                        50.0,
                                                        196.0,
                                                        93.1914913058281,
                                                        129.0
                                                    ],
                                                    "text": "\"Macintosh HD:/Users/c/Downloads/give today!-3/\""
                                                }
                                            },
                                            {
                                                "box": {
                                                    "comment": "",
                                                    "id": "obj-210",
                                                    "index": 1,
                                                    "maxclass": "inlet",
                                                    "numinlets": 0,
                                                    "numoutlets": 1,
                                                    "outlettype": [
                                                        ""
                                                    ],
                                                    "patching_rect": [
                                                        119.58812782168388,
                                                        39.99999974902344,
                                                        30.0,
                                                        30.0
                                                    ]
                                                }
                                            },
                                            {
                                                "box": {
                                                    "comment": "",
                                                    "id": "obj-211",
                                                    "index": 2,
                                                    "maxclass": "inlet",
                                                    "numinlets": 0,
                                                    "numoutlets": 1,
                                                    "outlettype": [
                                                        "bang"
                                                    ],
                                                    "patching_rect": [
                                                        328.52428482168386,
                                                        39.99999974902344,
                                                        30.0,
                                                        30.0
                                                    ]
                                                }
                                            },
                                            {
                                                "box": {
                                                    "comment": "",
                                                    "id": "obj-212",
                                                    "index": 1,
                                                    "maxclass": "outlet",
                                                    "numinlets": 1,
                                                    "numoutlets": 0,
                                                    "patching_rect": [
                                                        50.0,
                                                        352.0,
                                                        30.0,
                                                        30.0
                                                    ]
                                                }
                                            }
                                        ],
                                        "lines": [
                                            {
                                                "patchline": {
                                                    "destination": [
                                                        "obj-1",
                                                        0
                                                    ],
                                                    "source": [
                                                        "obj-10",
                                                        0
                                                    ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [
                                                        "obj-18",
                                                        0
                                                    ],
                                                    "source": [
                                                        "obj-12",
                                                        0
                                                    ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [
                                                        "obj-201",
                                                        0
                                                    ],
                                                    "source": [
                                                        "obj-18",
                                                        0
                                                    ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [
                                                        "obj-10",
                                                        0
                                                    ],
                                                    "order": 3,
                                                    "source": [
                                                        "obj-195",
                                                        0
                                                    ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [
                                                        "obj-198",
                                                        1
                                                    ],
                                                    "order": 0,
                                                    "source": [
                                                        "obj-195",
                                                        0
                                                    ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [
                                                        "obj-212",
                                                        0
                                                    ],
                                                    "order": 4,
                                                    "source": [
                                                        "obj-195",
                                                        0
                                                    ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [
                                                        "obj-4",
                                                        0
                                                    ],
                                                    "order": 1,
                                                    "source": [
                                                        "obj-195",
                                                        0
                                                    ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [
                                                        "obj-7",
                                                        0
                                                    ],
                                                    "order": 2,
                                                    "source": [
                                                        "obj-195",
                                                        0
                                                    ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [
                                                        "obj-205",
                                                        0
                                                    ],
                                                    "source": [
                                                        "obj-198",
                                                        0
                                                    ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [
                                                        "obj-8",
                                                        0
                                                    ],
                                                    "source": [
                                                        "obj-2",
                                                        0
                                                    ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [
                                                        "obj-195",
                                                        1
                                                    ],
                                                    "source": [
                                                        "obj-201",
                                                        1
                                                    ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [
                                                        "obj-195",
                                                        0
                                                    ],
                                                    "source": [
                                                        "obj-201",
                                                        0
                                                    ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [
                                                        "obj-11",
                                                        0
                                                    ],
                                                    "source": [
                                                        "obj-204",
                                                        0
                                                    ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [
                                                        "obj-3",
                                                        0
                                                    ],
                                                    "source": [
                                                        "obj-205",
                                                        0
                                                    ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [
                                                        "obj-201",
                                                        0
                                                    ],
                                                    "source": [
                                                        "obj-210",
                                                        0
                                                    ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [
                                                        "obj-198",
                                                        0
                                                    ],
                                                    "source": [
                                                        "obj-211",
                                                        0
                                                    ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [
                                                        "obj-204",
                                                        0
                                                    ],
                                                    "source": [
                                                        "obj-3",
                                                        1
                                                    ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [
                                                        "obj-5",
                                                        0
                                                    ],
                                                    "source": [
                                                        "obj-3",
                                                        0
                                                    ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [
                                                        "obj-9",
                                                        0
                                                    ],
                                                    "source": [
                                                        "obj-4",
                                                        1
                                                    ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [
                                                        "obj-9",
                                                        0
                                                    ],
                                                    "source": [
                                                        "obj-4",
                                                        0
                                                    ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [
                                                        "obj-204",
                                                        0
                                                    ],
                                                    "source": [
                                                        "obj-5",
                                                        0
                                                    ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [
                                                        "obj-195",
                                                        0
                                                    ],
                                                    "source": [
                                                        "obj-6",
                                                        0
                                                    ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [
                                                        "obj-6",
                                                        0
                                                    ],
                                                    "source": [
                                                        "obj-7",
                                                        1
                                                    ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [
                                                        "obj-6",
                                                        0
                                                    ],
                                                    "source": [
                                                        "obj-7",
                                                        0
                                                    ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [
                                                        "obj-12",
                                                        0
                                                    ],
                                                    "source": [
                                                        "obj-8",
                                                        0
                                                    ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [
                                                        "obj-195",
                                                        0
                                                    ],
                                                    "source": [
                                                        "obj-9",
                                                        0
                                                    ]
                                                }
                                            }
                                        ]
                                    },
                                    "patching_rect": [
                                        76.0,
                                        468.0,
                                        108.0,
                                        22.0
                                    ],
                                    "text": "p folderProcessing",
                                    "varname": "folderProcessing[2]"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-84",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [
                                        236.0,
                                        387.0,
                                        75.0,
                                        20.0
                                    ],
                                    "presentation": 1,
                                    "presentation_rect": [
                                        329.0,
                                        103.0,
                                        75.0,
                                        20.0
                                    ],
                                    "text": "Open Folder"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-86",
                                    "maxclass": "button",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        "bang"
                                    ],
                                    "parameter_enable": 0,
                                    "patching_rect": [
                                        210.0,
                                        384.0,
                                        24.0,
                                        24.0
                                    ],
                                    "presentation": 1,
                                    "presentation_rect": [
                                        302.0,
                                        100.0,
                                        24.0,
                                        24.0
                                    ]
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-88",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [
                                        86.0,
                                        424.0,
                                        101.0,
                                        20.0
                                    ],
                                    "presentation": 1,
                                    "presentation_rect": [
                                        311.0,
                                        62.563830226659775,
                                        101.0,
                                        20.0
                                    ],
                                    "text": "Drop Folder Here"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-93",
                                    "maxclass": "dropfile",
                                    "numinlets": 1,
                                    "numoutlets": 2,
                                    "outlettype": [
                                        "",
                                        ""
                                    ],
                                    "patching_rect": [
                                        76.0,
                                        414.0,
                                        122.55319404602051,
                                        42.12766045331955
                                    ],
                                    "presentation": 1,
                                    "presentation_rect": [
                                        300.0,
                                        52.563830226659775,
                                        122.55319404602051,
                                        42.12766045331955
                                    ]
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-94",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [
                                        301.0,
                                        559.0,
                                        93.0,
                                        20.0
                                    ],
                                    "presentation": 1,
                                    "presentation_rect": [
                                        300.0,
                                        30.563830226659775,
                                        99.0,
                                        20.0
                                    ],
                                    "text": "Wedding Folder"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-3",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        ""
                                    ],
                                    "patching_rect": [
                                        135.5,
                                        137.0,
                                        55.0,
                                        22.0
                                    ],
                                    "text": "pipe 300"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-99",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        ""
                                    ],
                                    "patching_rect": [
                                        127.0,
                                        168.0,
                                        72.0,
                                        22.0
                                    ],
                                    "text": "prepend set"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-97",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        ""
                                    ],
                                    "patching_rect": [
                                        113.0,
                                        100.0,
                                        79.0,
                                        22.0
                                    ],
                                    "text": "loadmess set"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-96",
                                    "linecount": 10,
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [
                                        113.0,
                                        217.0,
                                        79.0,
                                        141.0
                                    ],
                                    "presentation": 1,
                                    "presentation_linecount": 7,
                                    "presentation_rect": [
                                        152.0,
                                        50.563830226659775,
                                        140.0,
                                        100.0
                                    ],
                                    "text": "Macintosh HD:/Users/c/Library/Mobile Documents/com~apple~CloudDocs/FCCLA/Stream Videos/Outside Videos/"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-4",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        ""
                                    ],
                                    "patcher": {
                                        "fileversion": 1,
                                        "appversion": {
                                            "major": 9,
                                            "minor": 1,
                                            "revision": 2,
                                            "architecture": "x64",
                                            "modernui": 1
                                        },
                                        "classnamespace": "box",
                                        "rect": [
                                            66.0,
                                            168.0,
                                            1000.0,
                                            780.0
                                        ],
                                        "boxes": [
                                            {
                                                "box": {
                                                    "id": "obj-8",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 2,
                                                    "outlettype": [
                                                        "bang",
                                                        ""
                                                    ],
                                                    "patching_rect": [
                                                        182.0,
                                                        225.0,
                                                        29.5,
                                                        22.0
                                                    ],
                                                    "text": "t b l"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-2",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 1,
                                                    "outlettype": [
                                                        "bang"
                                                    ],
                                                    "patching_rect": [
                                                        182.0,
                                                        252.0,
                                                        55.0,
                                                        22.0
                                                    ],
                                                    "text": "filewatch"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-4",
                                                    "maxclass": "message",
                                                    "numinlets": 2,
                                                    "numoutlets": 1,
                                                    "outlettype": [
                                                        ""
                                                    ],
                                                    "patching_rect": [
                                                        28.0,
                                                        64.0,
                                                        29.5,
                                                        22.0
                                                    ],
                                                    "text": "1"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-139",
                                                    "maxclass": "newobj",
                                                    "numinlets": 0,
                                                    "numoutlets": 1,
                                                    "outlettype": [
                                                        ""
                                                    ],
                                                    "patching_rect": [
                                                        29.0,
                                                        36.0,
                                                        60.0,
                                                        22.0
                                                    ],
                                                    "text": "r fileRead"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-10",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 1,
                                                    "outlettype": [
                                                        ""
                                                    ],
                                                    "patching_rect": [
                                                        90.0,
                                                        356.0,
                                                        63.0,
                                                        22.0
                                                    ],
                                                    "text": "prepend 1"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-1",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 0,
                                                    "patching_rect": [
                                                        90.0,
                                                        419.0,
                                                        57.0,
                                                        22.0
                                                    ],
                                                    "text": "s filepath"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-18",
                                                    "maxclass": "newobj",
                                                    "numinlets": 2,
                                                    "numoutlets": 2,
                                                    "outlettype": [
                                                        "",
                                                        ""
                                                    ],
                                                    "patching_rect": [
                                                        29.0,
                                                        122.0,
                                                        85.0,
                                                        22.0
                                                    ],
                                                    "text": "zl.filter symbol"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-12",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 4,
                                                    "outlettype": [
                                                        "",
                                                        "",
                                                        "",
                                                        ""
                                                    ],
                                                    "patching_rect": [
                                                        28.0,
                                                        93.0,
                                                        67.0,
                                                        22.0
                                                    ],
                                                    "saved_object_attributes": {
                                                        "embed": 0,
                                                        "precision": 6
                                                    },
                                                    "text": "coll fileTest"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-7",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 2,
                                                    "outlettype": [
                                                        "bang",
                                                        ""
                                                    ],
                                                    "patching_rect": [
                                                        173.0,
                                                        351.0,
                                                        29.5,
                                                        22.0
                                                    ],
                                                    "text": "t b l"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-6",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 1,
                                                    "outlettype": [
                                                        "bang"
                                                    ],
                                                    "patching_rect": [
                                                        173.0,
                                                        391.0,
                                                        55.0,
                                                        22.0
                                                    ],
                                                    "text": "filewatch"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-5",
                                                    "maxclass": "message",
                                                    "numinlets": 2,
                                                    "numoutlets": 1,
                                                    "outlettype": [
                                                        ""
                                                    ],
                                                    "patching_rect": [
                                                        273.0,
                                                        229.0,
                                                        42.0,
                                                        22.0
                                                    ],
                                                    "text": "open ."
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-3",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 2,
                                                    "outlettype": [
                                                        "bang",
                                                        ""
                                                    ],
                                                    "patching_rect": [
                                                        325.0,
                                                        196.0,
                                                        29.5,
                                                        22.0
                                                    ],
                                                    "text": "t b l"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-11",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 0,
                                                    "patching_rect": [
                                                        335.5,
                                                        329.0,
                                                        32.0,
                                                        22.0
                                                    ],
                                                    "text": "print"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-205",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 1,
                                                    "outlettype": [
                                                        ""
                                                    ],
                                                    "patching_rect": [
                                                        325.0,
                                                        158.0,
                                                        71.0,
                                                        22.0
                                                    ],
                                                    "text": "prepend wd"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-204",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 2,
                                                    "outlettype": [
                                                        "",
                                                        "bang"
                                                    ],
                                                    "patching_rect": [
                                                        335.5,
                                                        293.0,
                                                        33.0,
                                                        22.0
                                                    ],
                                                    "saved_object_attributes": {
                                                        "shell": "(default)",
                                                        "wd": "~/Library/Mobile Documents/com~apple~CloudDocs/FCCLA/Service Midrolls/Fall Midroll/"
                                                    },
                                                    "text": "shell"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-201",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 2,
                                                    "outlettype": [
                                                        "bang",
                                                        ""
                                                    ],
                                                    "patching_rect": [
                                                        119.58813533186913,
                                                        152.2832087278366,
                                                        29.5,
                                                        22.0
                                                    ],
                                                    "text": "t b l"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-198",
                                                    "maxclass": "message",
                                                    "numinlets": 2,
                                                    "numoutlets": 1,
                                                    "outlettype": [
                                                        ""
                                                    ],
                                                    "patching_rect": [
                                                        329.0,
                                                        107.60235694050789,
                                                        627.0,
                                                        22.0
                                                    ],
                                                    "text": "\"Macintosh HD:/Users/c/Library/Mobile Documents/com~apple~CloudDocs/FCCLA/Stream Videos/Saints Day/\""
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-195",
                                                    "linecount": 9,
                                                    "maxclass": "message",
                                                    "numinlets": 2,
                                                    "numoutlets": 1,
                                                    "outlettype": [
                                                        ""
                                                    ],
                                                    "patching_rect": [
                                                        50.0,
                                                        196.0,
                                                        93.1914913058281,
                                                        129.0
                                                    ],
                                                    "text": "\"Macintosh HD:/Users/c/Library/Mobile Documents/com~apple~CloudDocs/FCCLA/Stream Videos/Saints Day/\""
                                                }
                                            },
                                            {
                                                "box": {
                                                    "comment": "",
                                                    "id": "obj-210",
                                                    "index": 1,
                                                    "maxclass": "inlet",
                                                    "numinlets": 0,
                                                    "numoutlets": 1,
                                                    "outlettype": [
                                                        ""
                                                    ],
                                                    "patching_rect": [
                                                        119.58812782168388,
                                                        39.99999974902344,
                                                        30.0,
                                                        30.0
                                                    ]
                                                }
                                            },
                                            {
                                                "box": {
                                                    "comment": "",
                                                    "id": "obj-211",
                                                    "index": 2,
                                                    "maxclass": "inlet",
                                                    "numinlets": 0,
                                                    "numoutlets": 1,
                                                    "outlettype": [
                                                        "bang"
                                                    ],
                                                    "patching_rect": [
                                                        328.52428482168386,
                                                        39.99999974902344,
                                                        30.0,
                                                        30.0
                                                    ]
                                                }
                                            },
                                            {
                                                "box": {
                                                    "comment": "",
                                                    "id": "obj-212",
                                                    "index": 1,
                                                    "maxclass": "outlet",
                                                    "numinlets": 1,
                                                    "numoutlets": 0,
                                                    "patching_rect": [
                                                        50.0,
                                                        352.0,
                                                        30.0,
                                                        30.0
                                                    ]
                                                }
                                            }
                                        ],
                                        "lines": [
                                            {
                                                "patchline": {
                                                    "destination": [
                                                        "obj-1",
                                                        0
                                                    ],
                                                    "source": [
                                                        "obj-10",
                                                        0
                                                    ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [
                                                        "obj-18",
                                                        0
                                                    ],
                                                    "source": [
                                                        "obj-12",
                                                        0
                                                    ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [
                                                        "obj-4",
                                                        0
                                                    ],
                                                    "source": [
                                                        "obj-139",
                                                        0
                                                    ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [
                                                        "obj-201",
                                                        0
                                                    ],
                                                    "source": [
                                                        "obj-18",
                                                        0
                                                    ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [
                                                        "obj-10",
                                                        0
                                                    ],
                                                    "order": 3,
                                                    "source": [
                                                        "obj-195",
                                                        0
                                                    ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [
                                                        "obj-198",
                                                        1
                                                    ],
                                                    "order": 0,
                                                    "source": [
                                                        "obj-195",
                                                        0
                                                    ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [
                                                        "obj-212",
                                                        0
                                                    ],
                                                    "order": 4,
                                                    "source": [
                                                        "obj-195",
                                                        0
                                                    ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [
                                                        "obj-7",
                                                        0
                                                    ],
                                                    "order": 2,
                                                    "source": [
                                                        "obj-195",
                                                        0
                                                    ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [
                                                        "obj-8",
                                                        0
                                                    ],
                                                    "order": 1,
                                                    "source": [
                                                        "obj-195",
                                                        0
                                                    ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [
                                                        "obj-205",
                                                        0
                                                    ],
                                                    "source": [
                                                        "obj-198",
                                                        0
                                                    ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [
                                                        "obj-195",
                                                        0
                                                    ],
                                                    "source": [
                                                        "obj-2",
                                                        0
                                                    ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [
                                                        "obj-195",
                                                        1
                                                    ],
                                                    "source": [
                                                        "obj-201",
                                                        1
                                                    ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [
                                                        "obj-195",
                                                        0
                                                    ],
                                                    "source": [
                                                        "obj-201",
                                                        0
                                                    ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [
                                                        "obj-11",
                                                        0
                                                    ],
                                                    "source": [
                                                        "obj-204",
                                                        0
                                                    ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [
                                                        "obj-3",
                                                        0
                                                    ],
                                                    "source": [
                                                        "obj-205",
                                                        0
                                                    ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [
                                                        "obj-201",
                                                        0
                                                    ],
                                                    "source": [
                                                        "obj-210",
                                                        0
                                                    ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [
                                                        "obj-198",
                                                        0
                                                    ],
                                                    "source": [
                                                        "obj-211",
                                                        0
                                                    ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [
                                                        "obj-204",
                                                        0
                                                    ],
                                                    "source": [
                                                        "obj-3",
                                                        1
                                                    ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [
                                                        "obj-5",
                                                        0
                                                    ],
                                                    "source": [
                                                        "obj-3",
                                                        0
                                                    ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [
                                                        "obj-12",
                                                        0
                                                    ],
                                                    "source": [
                                                        "obj-4",
                                                        0
                                                    ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [
                                                        "obj-204",
                                                        0
                                                    ],
                                                    "source": [
                                                        "obj-5",
                                                        0
                                                    ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [
                                                        "obj-195",
                                                        0
                                                    ],
                                                    "source": [
                                                        "obj-6",
                                                        0
                                                    ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [
                                                        "obj-6",
                                                        0
                                                    ],
                                                    "source": [
                                                        "obj-7",
                                                        1
                                                    ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [
                                                        "obj-6",
                                                        0
                                                    ],
                                                    "source": [
                                                        "obj-7",
                                                        0
                                                    ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [
                                                        "obj-2",
                                                        0
                                                    ],
                                                    "source": [
                                                        "obj-8",
                                                        1
                                                    ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [
                                                        "obj-2",
                                                        0
                                                    ],
                                                    "source": [
                                                        "obj-8",
                                                        0
                                                    ]
                                                }
                                            }
                                        ]
                                    },
                                    "patching_rect": [
                                        484.0,
                                        219.0,
                                        108.0,
                                        22.0
                                    ],
                                    "text": "p folderProcessing",
                                    "varname": "folderProcessing[1]"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-5",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [
                                        634.0,
                                        137.0,
                                        75.0,
                                        20.0
                                    ],
                                    "presentation": 1,
                                    "presentation_rect": [
                                        52.0,
                                        213.0,
                                        75.0,
                                        20.0
                                    ],
                                    "text": "Open Folder"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-6",
                                    "maxclass": "button",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        "bang"
                                    ],
                                    "parameter_enable": 0,
                                    "patching_rect": [
                                        608.0,
                                        134.0,
                                        24.0,
                                        24.0
                                    ],
                                    "presentation": 1,
                                    "presentation_rect": [
                                        26.0,
                                        210.0,
                                        24.0,
                                        24.0
                                    ]
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-7",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [
                                        495.0,
                                        175.0,
                                        101.0,
                                        20.0
                                    ],
                                    "presentation": 1,
                                    "presentation_rect": [
                                        37.0,
                                        175.0,
                                        101.0,
                                        20.0
                                    ],
                                    "text": "Drop Folder Here"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-8",
                                    "maxclass": "dropfile",
                                    "numinlets": 1,
                                    "numoutlets": 2,
                                    "outlettype": [
                                        "",
                                        ""
                                    ],
                                    "patching_rect": [
                                        484.0,
                                        164.0,
                                        122.55319404602051,
                                        42.12766045331955
                                    ],
                                    "presentation": 1,
                                    "presentation_rect": [
                                        26.0,
                                        164.0,
                                        122.55319404602051,
                                        42.12766045331955
                                    ]
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-9",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [
                                        794.0,
                                        221.0,
                                        78.0,
                                        20.0
                                    ],
                                    "presentation": 1,
                                    "presentation_rect": [
                                        25.0,
                                        137.0,
                                        78.0,
                                        20.0
                                    ],
                                    "text": "Sizzle Folder"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-213",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        ""
                                    ],
                                    "patcher": {
                                        "fileversion": 1,
                                        "appversion": {
                                            "major": 9,
                                            "minor": 1,
                                            "revision": 2,
                                            "architecture": "x64",
                                            "modernui": 1
                                        },
                                        "classnamespace": "box",
                                        "rect": [
                                            478.0,
                                            168.0,
                                            1000.0,
                                            780.0
                                        ],
                                        "boxes": [
                                            {
                                                "box": {
                                                    "id": "obj-8",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 2,
                                                    "outlettype": [
                                                        "bang",
                                                        ""
                                                    ],
                                                    "patching_rect": [
                                                        182.0,
                                                        225.0,
                                                        29.5,
                                                        22.0
                                                    ],
                                                    "text": "t b l"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-7",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 1,
                                                    "outlettype": [
                                                        "bang"
                                                    ],
                                                    "patching_rect": [
                                                        182.0,
                                                        252.0,
                                                        55.0,
                                                        22.0
                                                    ],
                                                    "text": "filewatch"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-2",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 1,
                                                    "outlettype": [
                                                        "int"
                                                    ],
                                                    "patching_rect": [
                                                        159.0,
                                                        52.0,
                                                        22.0,
                                                        22.0
                                                    ],
                                                    "text": "t 0"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-139",
                                                    "maxclass": "newobj",
                                                    "numinlets": 0,
                                                    "numoutlets": 1,
                                                    "outlettype": [
                                                        ""
                                                    ],
                                                    "patching_rect": [
                                                        159.0,
                                                        23.0,
                                                        60.0,
                                                        22.0
                                                    ],
                                                    "text": "r fileRead"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-18",
                                                    "maxclass": "newobj",
                                                    "numinlets": 2,
                                                    "numoutlets": 2,
                                                    "outlettype": [
                                                        "",
                                                        ""
                                                    ],
                                                    "patching_rect": [
                                                        159.0,
                                                        114.0,
                                                        85.0,
                                                        22.0
                                                    ],
                                                    "text": "zl.filter symbol"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-12",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 4,
                                                    "outlettype": [
                                                        "",
                                                        "",
                                                        "",
                                                        ""
                                                    ],
                                                    "patching_rect": [
                                                        159.0,
                                                        85.0,
                                                        67.0,
                                                        22.0
                                                    ],
                                                    "saved_object_attributes": {
                                                        "embed": 0,
                                                        "precision": 6
                                                    },
                                                    "text": "coll fileTest"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-10",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 1,
                                                    "outlettype": [
                                                        ""
                                                    ],
                                                    "patching_rect": [
                                                        86.08813533186913,
                                                        368.0,
                                                        63.0,
                                                        22.0
                                                    ],
                                                    "text": "prepend 0"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-1",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 0,
                                                    "patching_rect": [
                                                        86.0,
                                                        400.0,
                                                        57.0,
                                                        22.0
                                                    ],
                                                    "text": "s filepath"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-5",
                                                    "maxclass": "message",
                                                    "numinlets": 2,
                                                    "numoutlets": 1,
                                                    "outlettype": [
                                                        ""
                                                    ],
                                                    "patching_rect": [
                                                        273.0,
                                                        229.0,
                                                        42.0,
                                                        22.0
                                                    ],
                                                    "text": "open ."
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-3",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 2,
                                                    "outlettype": [
                                                        "bang",
                                                        ""
                                                    ],
                                                    "patching_rect": [
                                                        325.0,
                                                        196.0,
                                                        29.5,
                                                        22.0
                                                    ],
                                                    "text": "t b l"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-11",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 0,
                                                    "patching_rect": [
                                                        335.5,
                                                        329.0,
                                                        32.0,
                                                        22.0
                                                    ],
                                                    "text": "print"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-205",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 1,
                                                    "outlettype": [
                                                        ""
                                                    ],
                                                    "patching_rect": [
                                                        325.0,
                                                        158.0,
                                                        71.0,
                                                        22.0
                                                    ],
                                                    "text": "prepend wd"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-204",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 2,
                                                    "outlettype": [
                                                        "",
                                                        "bang"
                                                    ],
                                                    "patching_rect": [
                                                        335.5,
                                                        293.0,
                                                        33.0,
                                                        22.0
                                                    ],
                                                    "saved_object_attributes": {
                                                        "shell": "(default)",
                                                        "wd": "~/Downloads/give today!-7/"
                                                    },
                                                    "text": "shell"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-201",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 2,
                                                    "outlettype": [
                                                        "bang",
                                                        ""
                                                    ],
                                                    "patching_rect": [
                                                        119.58813533186913,
                                                        152.2832087278366,
                                                        29.5,
                                                        22.0
                                                    ],
                                                    "text": "t b l"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-198",
                                                    "maxclass": "message",
                                                    "numinlets": 2,
                                                    "numoutlets": 1,
                                                    "outlettype": [
                                                        ""
                                                    ],
                                                    "patching_rect": [
                                                        329.0,
                                                        107.60235694050789,
                                                        629.0,
                                                        22.0
                                                    ],
                                                    "text": "\"Macintosh HD:/Users/c/Library/Mobile Documents/com~apple~CloudDocs/FCCLA/Stream Videos/Outside Videos/\""
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-195",
                                                    "linecount": 9,
                                                    "maxclass": "message",
                                                    "numinlets": 2,
                                                    "numoutlets": 1,
                                                    "outlettype": [
                                                        ""
                                                    ],
                                                    "patching_rect": [
                                                        50.0,
                                                        196.0,
                                                        93.1914913058281,
                                                        129.0
                                                    ],
                                                    "text": "\"Macintosh HD:/Users/c/Library/Mobile Documents/com~apple~CloudDocs/FCCLA/Stream Videos/Outside Videos/\""
                                                }
                                            },
                                            {
                                                "box": {
                                                    "comment": "",
                                                    "id": "obj-210",
                                                    "index": 1,
                                                    "maxclass": "inlet",
                                                    "numinlets": 0,
                                                    "numoutlets": 1,
                                                    "outlettype": [
                                                        ""
                                                    ],
                                                    "patching_rect": [
                                                        119.58812782168388,
                                                        39.99999974902344,
                                                        30.0,
                                                        30.0
                                                    ]
                                                }
                                            },
                                            {
                                                "box": {
                                                    "comment": "",
                                                    "id": "obj-211",
                                                    "index": 2,
                                                    "maxclass": "inlet",
                                                    "numinlets": 0,
                                                    "numoutlets": 1,
                                                    "outlettype": [
                                                        "bang"
                                                    ],
                                                    "patching_rect": [
                                                        328.52428482168386,
                                                        39.99999974902344,
                                                        30.0,
                                                        30.0
                                                    ]
                                                }
                                            },
                                            {
                                                "box": {
                                                    "comment": "",
                                                    "id": "obj-212",
                                                    "index": 1,
                                                    "maxclass": "outlet",
                                                    "numinlets": 1,
                                                    "numoutlets": 0,
                                                    "patching_rect": [
                                                        50.0,
                                                        352.0,
                                                        30.0,
                                                        30.0
                                                    ]
                                                }
                                            }
                                        ],
                                        "lines": [
                                            {
                                                "patchline": {
                                                    "destination": [
                                                        "obj-1",
                                                        0
                                                    ],
                                                    "source": [
                                                        "obj-10",
                                                        0
                                                    ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [
                                                        "obj-18",
                                                        0
                                                    ],
                                                    "source": [
                                                        "obj-12",
                                                        0
                                                    ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [
                                                        "obj-2",
                                                        0
                                                    ],
                                                    "source": [
                                                        "obj-139",
                                                        0
                                                    ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [
                                                        "obj-201",
                                                        0
                                                    ],
                                                    "source": [
                                                        "obj-18",
                                                        0
                                                    ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [
                                                        "obj-10",
                                                        0
                                                    ],
                                                    "order": 2,
                                                    "source": [
                                                        "obj-195",
                                                        0
                                                    ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [
                                                        "obj-198",
                                                        1
                                                    ],
                                                    "order": 0,
                                                    "source": [
                                                        "obj-195",
                                                        0
                                                    ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [
                                                        "obj-212",
                                                        0
                                                    ],
                                                    "order": 3,
                                                    "source": [
                                                        "obj-195",
                                                        0
                                                    ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [
                                                        "obj-8",
                                                        0
                                                    ],
                                                    "order": 1,
                                                    "source": [
                                                        "obj-195",
                                                        0
                                                    ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [
                                                        "obj-205",
                                                        0
                                                    ],
                                                    "source": [
                                                        "obj-198",
                                                        0
                                                    ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [
                                                        "obj-12",
                                                        0
                                                    ],
                                                    "source": [
                                                        "obj-2",
                                                        0
                                                    ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [
                                                        "obj-195",
                                                        1
                                                    ],
                                                    "source": [
                                                        "obj-201",
                                                        1
                                                    ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [
                                                        "obj-195",
                                                        0
                                                    ],
                                                    "source": [
                                                        "obj-201",
                                                        0
                                                    ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [
                                                        "obj-11",
                                                        0
                                                    ],
                                                    "source": [
                                                        "obj-204",
                                                        0
                                                    ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [
                                                        "obj-3",
                                                        0
                                                    ],
                                                    "source": [
                                                        "obj-205",
                                                        0
                                                    ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [
                                                        "obj-201",
                                                        0
                                                    ],
                                                    "source": [
                                                        "obj-210",
                                                        0
                                                    ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [
                                                        "obj-198",
                                                        0
                                                    ],
                                                    "source": [
                                                        "obj-211",
                                                        0
                                                    ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [
                                                        "obj-204",
                                                        0
                                                    ],
                                                    "source": [
                                                        "obj-3",
                                                        1
                                                    ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [
                                                        "obj-5",
                                                        0
                                                    ],
                                                    "source": [
                                                        "obj-3",
                                                        0
                                                    ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [
                                                        "obj-204",
                                                        0
                                                    ],
                                                    "source": [
                                                        "obj-5",
                                                        0
                                                    ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [
                                                        "obj-195",
                                                        0
                                                    ],
                                                    "source": [
                                                        "obj-7",
                                                        0
                                                    ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [
                                                        "obj-7",
                                                        0
                                                    ],
                                                    "source": [
                                                        "obj-8",
                                                        1
                                                    ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [
                                                        "obj-7",
                                                        0
                                                    ],
                                                    "source": [
                                                        "obj-8",
                                                        0
                                                    ]
                                                }
                                            }
                                        ]
                                    },
                                    "patching_rect": [
                                        239.0,
                                        217.0,
                                        108.0,
                                        22.0
                                    ],
                                    "text": "p folderProcessing",
                                    "varname": "folderProcessing"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-209",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [
                                        399.0,
                                        138.0,
                                        75.0,
                                        20.0
                                    ],
                                    "presentation": 1,
                                    "presentation_rect": [
                                        51.0,
                                        103.0,
                                        75.0,
                                        20.0
                                    ],
                                    "text": "Open Folder"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-207",
                                    "maxclass": "button",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        "bang"
                                    ],
                                    "parameter_enable": 0,
                                    "patching_rect": [
                                        373.0,
                                        135.0,
                                        24.0,
                                        24.0
                                    ],
                                    "presentation": 1,
                                    "presentation_rect": [
                                        25.0,
                                        100.0,
                                        24.0,
                                        24.0
                                    ]
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-203",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [
                                        250.0,
                                        175.0,
                                        101.0,
                                        20.0
                                    ],
                                    "presentation": 1,
                                    "presentation_rect": [
                                        36.0,
                                        64.0,
                                        101.0,
                                        20.0
                                    ],
                                    "text": "Drop Folder Here"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-34",
                                    "maxclass": "dropfile",
                                    "numinlets": 1,
                                    "numoutlets": 2,
                                    "outlettype": [
                                        "",
                                        ""
                                    ],
                                    "patching_rect": [
                                        239.0,
                                        164.0,
                                        122.55319404602051,
                                        42.12766045331955
                                    ],
                                    "presentation": 1,
                                    "presentation_rect": [
                                        25.0,
                                        53.0,
                                        122.55319404602051,
                                        42.12766045331955
                                    ]
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-22",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [
                                        50.0,
                                        220.0,
                                        61.0,
                                        20.0
                                    ],
                                    "presentation": 1,
                                    "presentation_rect": [
                                        25.0,
                                        26.0,
                                        61.0,
                                        20.0
                                    ],
                                    "text": "Ad Folder"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-900",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [
                                        40,
                                        760,
                                        90,
                                        22.0
                                    ],
                                    "outlettype": [],
                                    "text": "s webFolders"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-910",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "patching_rect": [
                                        40,
                                        725,
                                        110,
                                        22.0
                                    ],
                                    "outlettype": [
                                        ""
                                    ],
                                    "text": "prepend folder 0"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-911",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "patching_rect": [
                                        170,
                                        725,
                                        110,
                                        22.0
                                    ],
                                    "outlettype": [
                                        ""
                                    ],
                                    "text": "prepend folder 1"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-912",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "patching_rect": [
                                        300,
                                        725,
                                        110,
                                        22.0
                                    ],
                                    "outlettype": [
                                        ""
                                    ],
                                    "text": "prepend folder 2"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-913",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "patching_rect": [
                                        430,
                                        725,
                                        110,
                                        22.0
                                    ],
                                    "outlettype": [
                                        ""
                                    ],
                                    "text": "prepend folder 3"
                                }
                            }
                        ],
                        "lines": [
                            {
                                "patchline": {
                                    "destination": [
                                        "obj-12",
                                        0
                                    ],
                                    "midpoints": [
                                        576.5,
                                        513.6730145514011,
                                        575.5,
                                        513.6730145514011
                                    ],
                                    "source": [
                                        "obj-11",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "obj-28",
                                        0
                                    ],
                                    "source": [
                                        "obj-12",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "obj-125",
                                        0
                                    ],
                                    "source": [
                                        "obj-123",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "obj-125",
                                        0
                                    ],
                                    "source": [
                                        "obj-124",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "obj-28",
                                        0
                                    ],
                                    "source": [
                                        "obj-13",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "obj-1",
                                        0
                                    ],
                                    "source": [
                                        "obj-14",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "obj-1",
                                        0
                                    ],
                                    "source": [
                                        "obj-15",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "obj-14",
                                        0
                                    ],
                                    "source": [
                                        "obj-17",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "obj-15",
                                        0
                                    ],
                                    "source": [
                                        "obj-2",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "obj-213",
                                        1
                                    ],
                                    "midpoints": [
                                        382.5,
                                        214.9496338297613,
                                        337.5,
                                        214.9496338297613
                                    ],
                                    "source": [
                                        "obj-207",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "obj-3",
                                        0
                                    ],
                                    "midpoints": [
                                        248.5,
                                        249.0,
                                        223.56640625,
                                        249.0,
                                        223.56640625,
                                        127.0,
                                        145.0,
                                        127.0
                                    ],
                                    "order": 1,
                                    "source": [
                                        "obj-213",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "obj-123",
                                        0
                                    ],
                                    "midpoints": [
                                        740.5,
                                        177.0,
                                        739.5,
                                        177.0
                                    ],
                                    "source": [
                                        "obj-25",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "obj-99",
                                        0
                                    ],
                                    "midpoints": [
                                        145.0,
                                        163.5,
                                        136.5,
                                        163.5
                                    ],
                                    "source": [
                                        "obj-3",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "obj-11",
                                        0
                                    ],
                                    "midpoints": [
                                        419.5,
                                        500.0,
                                        497.0,
                                        500.0,
                                        497.0,
                                        491.3125,
                                        576.5,
                                        491.3125
                                    ],
                                    "order": 0,
                                    "source": [
                                        "obj-33",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "obj-213",
                                        0
                                    ],
                                    "source": [
                                        "obj-34",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "obj-25",
                                        0
                                    ],
                                    "midpoints": [
                                        493.5,
                                        251.0,
                                        710.875,
                                        251.0,
                                        710.875,
                                        152.3203125,
                                        740.5,
                                        152.3203125
                                    ],
                                    "order": 0,
                                    "source": [
                                        "obj-4",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "obj-33",
                                        1
                                    ],
                                    "midpoints": [
                                        553.5,
                                        461.0614786078222,
                                        508.5,
                                        461.0614786078222
                                    ],
                                    "source": [
                                        "obj-49",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "obj-33",
                                        0
                                    ],
                                    "source": [
                                        "obj-51",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "obj-4",
                                        1
                                    ],
                                    "midpoints": [
                                        617.5,
                                        212.3246338297613,
                                        582.5,
                                        212.3246338297613
                                    ],
                                    "source": [
                                        "obj-6",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "obj-80",
                                        0
                                    ],
                                    "midpoints": [
                                        242.5,
                                        513.6730145514011,
                                        241.5,
                                        513.6730145514011
                                    ],
                                    "source": [
                                        "obj-79",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "obj-4",
                                        0
                                    ],
                                    "source": [
                                        "obj-8",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "obj-82",
                                        0
                                    ],
                                    "source": [
                                        "obj-80",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "obj-82",
                                        0
                                    ],
                                    "source": [
                                        "obj-81",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "obj-79",
                                        0
                                    ],
                                    "midpoints": [
                                        85.5,
                                        500.0,
                                        163.0,
                                        500.0,
                                        163.0,
                                        491.3125,
                                        242.5,
                                        491.3125
                                    ],
                                    "order": 0,
                                    "source": [
                                        "obj-83",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "obj-83",
                                        1
                                    ],
                                    "midpoints": [
                                        219.5,
                                        461.0614786078222,
                                        174.5,
                                        461.0614786078222
                                    ],
                                    "source": [
                                        "obj-86",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "obj-83",
                                        0
                                    ],
                                    "source": [
                                        "obj-93",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "obj-96",
                                        0
                                    ],
                                    "source": [
                                        "obj-97",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "obj-96",
                                        0
                                    ],
                                    "source": [
                                        "obj-99",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "obj-910",
                                        0
                                    ],
                                    "source": [
                                        "obj-213",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "obj-900",
                                        0
                                    ],
                                    "source": [
                                        "obj-910",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "obj-911",
                                        0
                                    ],
                                    "source": [
                                        "obj-4",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "obj-900",
                                        0
                                    ],
                                    "source": [
                                        "obj-911",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "obj-912",
                                        0
                                    ],
                                    "source": [
                                        "obj-83",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "obj-900",
                                        0
                                    ],
                                    "source": [
                                        "obj-912",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "obj-913",
                                        0
                                    ],
                                    "source": [
                                        "obj-33",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "obj-900",
                                        0
                                    ],
                                    "source": [
                                        "obj-913",
                                        0
                                    ]
                                }
                            }
                        ]
                    },
                    "patching_rect": [
                        20.0,
                        18.0,
                        96.0,
                        22.0
                    ],
                    "text": "p videoPlayback",
                    "varname": "videoPlayback"
                }
            },
            {
                "box": {
                    "id": "obj-111",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [
                        1273.0,
                        432.61826515197754,
                        150.0,
                        20.0
                    ],
                    "presentation": 1,
                    "presentation_rect": [
                        113.0,
                        53.0,
                        135.0,
                        20.0
                    ],
                    "text": "(Turns on Sunday 12-2)"
                }
            },
            {
                "box": {
                    "id": "obj-103",
                    "linecount": 2,
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [
                        20.0,
                        266.0,
                        68.0,
                        33.0
                    ],
                    "presentation": 1,
                    "presentation_rect": [
                        11.0,
                        80.0,
                        101.0,
                        20.0
                    ],
                    "text": "Preview Window:"
                }
            },
            {
                "box": {
                    "id": "obj-313",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [
                        ""
                    ],
                    "patching_rect": [
                        550.0,
                        475.0,
                        70.0,
                        22.0
                    ],
                    "text": "loadmess 0"
                }
            },
            {
                "box": {
                    "id": "obj-39",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [
                        74.0,
                        817.0,
                        67.0,
                        22.0
                    ],
                    "saved_object_attributes": {
                        "allwindowsactive": 0,
                        "appicon_mac": "Macintosh HD:/Users/c/Documents/Programming/Content-Display/Max.icns",
                        "appicon_win": "",
                        "audiosupport": 1,
                        "bundleidentifier": "com.cjumedia",
                        "cantclosetoplevelpatchers": 0,
                        "cefsupport": 1,
                        "copysupport": 1,
                        "database": 0,
                        "extensions": 1,
                        "gensupport": 1,
                        "midisupport": 1,
                        "noloadbangdefeating": 0,
                        "overdrive": 0,
                        "preffilename": "",
                        "searchformissingfiles": 1,
                        "statusvisible": 0,
                        "usesearchpath": 0
                    },
                    "text": "standalone"
                }
            },
            {
                "box": {
                    "id": "obj-166",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [
                        ""
                    ],
                    "patching_rect": [
                        781.0,
                        415.0,
                        57.0,
                        22.0
                    ],
                    "text": "tosymbol"
                }
            },
            {
                "box": {
                    "id": "obj-164",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [
                        ""
                    ],
                    "patching_rect": [
                        781.0,
                        381.0,
                        97.0,
                        22.0
                    ],
                    "text": "changeMessage"
                }
            },
            {
                "box": {
                    "id": "obj-139",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [
                        798.5,
                        187.0,
                        62.0,
                        22.0
                    ],
                    "text": "s fileRead"
                }
            },
            {
                "box": {
                    "id": "obj-66",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [
                        781.0,
                        475.0,
                        61.0,
                        22.0
                    ],
                    "text": "s collPath"
                }
            },
            {
                "box": {
                    "id": "obj-73",
                    "maxclass": "message",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [
                        ""
                    ],
                    "patching_rect": [
                        1170.0,
                        431.61826515197754,
                        61.0,
                        22.0
                    ],
                    "text": "enable $1"
                }
            },
            {
                "box": {
                    "fontsize": 12.0,
                    "id": "obj-58",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [
                        "",
                        ""
                    ],
                    "patching_rect": [
                        1088.0,
                        475.0,
                        457.0,
                        22.0
                    ],
                    "text": "webPlayer AdPlayback"
                }
            },
            {
                "box": {
                    "id": "obj-57",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [
                        554.0,
                        512.0,
                        80.0,
                        20.0
                    ],
                    "presentation": 1,
                    "presentation_rect": [
                        11.0,
                        4.0,
                        80.0,
                        20.0
                    ],
                    "text": "Current Reel:"
                }
            },
            {
                "box": {
                    "id": "obj-53",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 4,
                    "outlettype": [
                        "",
                        "",
                        "",
                        ""
                    ],
                    "patching_rect": [
                        766.5,
                        158.0,
                        67.0,
                        22.0
                    ],
                    "saved_object_attributes": {
                        "embed": 0,
                        "precision": 6
                    },
                    "text": "coll fileTest"
                }
            },
            {
                "box": {
                    "id": "obj-163",
                    "maxclass": "toggle",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [
                        "int"
                    ],
                    "parameter_enable": 0,
                    "patching_rect": [
                        89.0,
                        271.0,
                        24.0,
                        24.0
                    ],
                    "presentation": 1,
                    "presentation_rect": [
                        118.0,
                        78.0,
                        24.0,
                        24.0
                    ]
                }
            },
            {
                "box": {
                    "id": "obj-161",
                    "maxclass": "message",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [
                        ""
                    ],
                    "patching_rect": [
                        89.0,
                        296.0,
                        59.0,
                        22.0
                    ],
                    "text": "visible $1"
                }
            },
            {
                "box": {
                    "id": "obj-46",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [
                        629.0,
                        544.0,
                        51.0,
                        22.0
                    ],
                    "text": "s state1"
                }
            },
            {
                "box": {
                    "id": "obj-45",
                    "items": [
                        "Default Reel",
                        ",",
                        "Wedding",
                        ",",
                        "Events"
                    ],
                    "maxclass": "umenu",
                    "numinlets": 1,
                    "numoutlets": 3,
                    "outlettype": [
                        "int",
                        "",
                        ""
                    ],
                    "parameter_enable": 0,
                    "patching_rect": [
                        629.0,
                        511.0,
                        100.0,
                        22.0
                    ],
                    "presentation": 1,
                    "presentation_rect": [
                        11.0,
                        26.0,
                        100.0,
                        22.0
                    ]
                }
            },
            {
                "box": {
                    "id": "obj-44",
                    "maxclass": "message",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [
                        ""
                    ],
                    "patching_rect": [
                        717.0,
                        475.0,
                        29.5,
                        22.0
                    ],
                    "text": "2"
                }
            },
            {
                "box": {
                    "id": "obj-42",
                    "maxclass": "message",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [
                        ""
                    ],
                    "patching_rect": [
                        673.0,
                        475.0,
                        29.5,
                        22.0
                    ],
                    "text": "1"
                }
            },
            {
                "box": {
                    "id": "obj-40",
                    "maxclass": "message",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [
                        ""
                    ],
                    "patching_rect": [
                        629.0,
                        475.0,
                        29.5,
                        22.0
                    ],
                    "text": "0"
                }
            },
            {
                "box": {
                    "id": "obj-38",
                    "maxclass": "newobj",
                    "numinlets": 4,
                    "numoutlets": 4,
                    "outlettype": [
                        "bang",
                        "bang",
                        "bang",
                        ""
                    ],
                    "patching_rect": [
                        629.0,
                        443.0,
                        150.0,
                        22.0
                    ],
                    "text": "sel default wedding events"
                }
            },
            {
                "box": {
                    "id": "obj-36",
                    "maxclass": "newobj",
                    "numinlets": 2,
                    "numoutlets": 2,
                    "outlettype": [
                        "",
                        ""
                    ],
                    "patching_rect": [
                        629.0,
                        408.0,
                        59.0,
                        22.0
                    ],
                    "text": "route reel"
                }
            },
            {
                "box": {
                    "id": "obj-32",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [
                        ""
                    ],
                    "patching_rect": [
                        629.0,
                        381.0,
                        143.0,
                        22.0
                    ],
                    "text": "fromsymbol @separator /"
                }
            },
            {
                "box": {
                    "id": "obj-30",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [
                        ""
                    ],
                    "patching_rect": [
                        629.0,
                        352.0,
                        97.0,
                        22.0
                    ],
                    "text": "udpreceive 3238"
                }
            },
            {
                "box": {
                    "id": "obj-20",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [
                        739.0,
                        588.0,
                        135.0,
                        22.0
                    ],
                    "text": "udpsend localhost 1081"
                }
            },
            {
                "box": {
                    "id": "obj-19",
                    "maxclass": "message",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [
                        ""
                    ],
                    "patching_rect": [
                        739.0,
                        556.0,
                        85.0,
                        22.0
                    ],
                    "text": "\"Playback On\""
                }
            },
            {
                "box": {
                    "id": "obj-18",
                    "maxclass": "newobj",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [
                        "bang"
                    ],
                    "patching_rect": [
                        739.0,
                        490.0,
                        133.0,
                        22.0
                    ],
                    "text": "metro 10000 @active 1"
                }
            },
            {
                "box": {
                    "id": "obj-16",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [
                        ""
                    ],
                    "patching_rect": [
                        68.0,
                        890.0,
                        156.0,
                        22.0
                    ],
                    "text": "loadmess \"Content Display\""
                }
            },
            {
                "box": {
                    "id": "obj-14",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [
                        ""
                    ],
                    "patching_rect": [
                        68.0,
                        925.0,
                        75.0,
                        22.0
                    ],
                    "text": "prepend title"
                }
            },
            {
                "box": {
                    "id": "obj-1",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [
                        "",
                        ""
                    ],
                    "patching_rect": [
                        68.0,
                        962.0,
                        67.0,
                        22.0
                    ],
                    "save": [
                        "#N",
                        "thispatcher",
                        ";",
                        "#Q",
                        "end",
                        ";"
                    ],
                    "text": "thispatcher"
                }
            },
            {
                "box": {
                    "id": "obj-35",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [
                        "",
                        ""
                    ],
                    "patching_rect": [
                        127.0,
                        215.0,
                        272.0,
                        22.0
                    ],
                    "text": "jit.gl.videoplane AdPlayback @transform_reset 2"
                }
            },
            {
                "box": {
                    "id": "obj-31",
                    "linecount": 4,
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 3,
                    "outlettype": [
                        "jit_gl_texture",
                        "bang",
                        ""
                    ],
                    "patching_rect": [
                        127.0,
                        324.0,
                        230.0,
                        62.0
                    ],
                    "text": "jit.world AdPlayback @dim 1920 1080 @output_texture 1 @size 960 540 @enable 1 @erase_color 0. 0. 0. 1. @visible 0 @fps 30"
                }
            },
            {
                "box": {
                    "id": "obj-900",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [
                        1088,
                        510,
                        90,
                        22.0
                    ],
                    "outlettype": [],
                    "text": "s webTexture"
                }
            },
            {
                "box": {
                    "id": "obj-901",
                    "maxclass": "newobj",
                    "numinlets": 0,
                    "numoutlets": 1,
                    "patching_rect": [
                        127,
                        150,
                        90,
                        22.0
                    ],
                    "outlettype": [
                        ""
                    ],
                    "text": "r webTexture"
                }
            },
            {
                "box": {
                    "id": "obj-902",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [
                        1190,
                        510,
                        60,
                        22.0
                    ],
                    "outlettype": [],
                    "text": "s video2"
                }
            },
            {
                "box": {
                    "id": "obj-903",
                    "maxclass": "newobj",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "patching_rect": [
                        739,
                        526,
                        60,
                        22.0
                    ],
                    "outlettype": [
                        ""
                    ],
                    "text": "gate 1 1"
                }
            },
            {
                "box": {
                    "id": "obj-904",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [
                        1488,
                        510,
                        90,
                        22.0
                    ],
                    "outlettype": [],
                    "text": "s webHealthy"
                }
            },
            {
                "box": {
                    "id": "obj-905",
                    "maxclass": "newobj",
                    "numinlets": 0,
                    "numoutlets": 1,
                    "patching_rect": [
                        640,
                        526,
                        90,
                        22.0
                    ],
                    "outlettype": [
                        ""
                    ],
                    "text": "r webHealthy"
                }
            },
            {
                "box": {
                    "id": "obj-910",
                    "maxclass": "newobj",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [
                        "bang"
                    ],
                    "patching_rect": [
                        290.0,
                        755.0,
                        125.0,
                        22.0
                    ],
                    "text": "metro 5000 @active 1"
                }
            },
            {
                "box": {
                    "id": "obj-911",
                    "maxclass": "newobj",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [
                        "signal"
                    ],
                    "patching_rect": [
                        425.0,
                        755.0,
                        80.0,
                        22.0
                    ],
                    "text": "phasor~ 0.07"
                }
            },
            {
                "box": {
                    "id": "obj-912",
                    "maxclass": "newobj",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [
                        "float"
                    ],
                    "patching_rect": [
                        290.0,
                        788.0,
                        62.0,
                        22.0
                    ],
                    "text": "snapshot~"
                }
            },
            {
                "box": {
                    "id": "obj-913",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [
                        "",
                        ""
                    ],
                    "patching_rect": [
                        290.0,
                        822.0,
                        105.0,
                        22.0
                    ],
                    "text": "js audioKeeper.js"
                }
            }
        ],
        "lines": [
            {
                "patchline": {
                    "destination": [
                        "obj-134",
                        0
                    ],
                    "order": 1,
                    "source": [
                        "obj-10",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "obj-53",
                        0
                    ],
                    "order": 0,
                    "source": [
                        "obj-10",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "obj-105",
                        0
                    ],
                    "source": [
                        "obj-100",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "obj-107",
                        0
                    ],
                    "source": [
                        "obj-100",
                        1
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "obj-106",
                        0
                    ],
                    "source": [
                        "obj-105",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "obj-109",
                        0
                    ],
                    "source": [
                        "obj-106",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "obj-106",
                        0
                    ],
                    "source": [
                        "obj-107",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "obj-73",
                        0
                    ],
                    "source": [
                        "obj-110",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "obj-28",
                        0
                    ],
                    "order": 1,
                    "source": [
                        "obj-13",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "obj-43",
                        0
                    ],
                    "order": 0,
                    "source": [
                        "obj-13",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "obj-1",
                        0
                    ],
                    "source": [
                        "obj-14",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "obj-14",
                        0
                    ],
                    "source": [
                        "obj-16",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "obj-31",
                        0
                    ],
                    "source": [
                        "obj-161",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "obj-161",
                        0
                    ],
                    "source": [
                        "obj-163",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "obj-166",
                        0
                    ],
                    "source": [
                        "obj-164",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "obj-66",
                        0
                    ],
                    "source": [
                        "obj-166",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "obj-13",
                        0
                    ],
                    "source": [
                        "obj-168",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "obj-13",
                        0
                    ],
                    "order": 0,
                    "source": [
                        "obj-17",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "obj-173",
                        0
                    ],
                    "order": 1,
                    "source": [
                        "obj-17",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "obj-171",
                        0
                    ],
                    "source": [
                        "obj-173",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "obj-20",
                        0
                    ],
                    "source": [
                        "obj-19",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "obj-12",
                        0
                    ],
                    "midpoints": [
                        136.5,
                        561.37109375,
                        256.5,
                        561.37109375
                    ],
                    "order": 0,
                    "source": [
                        "obj-21",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "obj-63",
                        0
                    ],
                    "midpoints": [
                        136.5,
                        477.5,
                        159.5,
                        477.5
                    ],
                    "order": 1,
                    "source": [
                        "obj-21",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "obj-87",
                        1
                    ],
                    "source": [
                        "obj-22",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "obj-17",
                        0
                    ],
                    "source": [
                        "obj-26",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "obj-5",
                        0
                    ],
                    "source": [
                        "obj-29",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "obj-4",
                        0
                    ],
                    "source": [
                        "obj-3",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "obj-164",
                        0
                    ],
                    "order": 0,
                    "source": [
                        "obj-30",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "obj-32",
                        0
                    ],
                    "order": 1,
                    "source": [
                        "obj-30",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "obj-21",
                        0
                    ],
                    "source": [
                        "obj-31",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "obj-45",
                        0
                    ],
                    "source": [
                        "obj-313",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "obj-36",
                        0
                    ],
                    "source": [
                        "obj-32",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "obj-25",
                        0
                    ],
                    "source": [
                        "obj-33",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "obj-26",
                        0
                    ],
                    "source": [
                        "obj-34",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "obj-38",
                        0
                    ],
                    "source": [
                        "obj-36",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "obj-40",
                        0
                    ],
                    "source": [
                        "obj-38",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "obj-42",
                        0
                    ],
                    "source": [
                        "obj-38",
                        1
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "obj-44",
                        0
                    ],
                    "source": [
                        "obj-38",
                        2
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "obj-10",
                        0
                    ],
                    "source": [
                        "obj-4",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "obj-53",
                        0
                    ],
                    "source": [
                        "obj-4",
                        1
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "obj-45",
                        0
                    ],
                    "source": [
                        "obj-40",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "obj-29",
                        0
                    ],
                    "source": [
                        "obj-41",
                        1
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "obj-54",
                        0
                    ],
                    "source": [
                        "obj-41",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "obj-45",
                        0
                    ],
                    "source": [
                        "obj-42",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "obj-47",
                        0
                    ],
                    "source": [
                        "obj-43",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "obj-45",
                        0
                    ],
                    "source": [
                        "obj-44",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "obj-46",
                        0
                    ],
                    "source": [
                        "obj-45",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "obj-50",
                        0
                    ],
                    "source": [
                        "obj-49",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "obj-13",
                        0
                    ],
                    "source": [
                        "obj-50",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "obj-41",
                        0
                    ],
                    "source": [
                        "obj-51",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "obj-139",
                        0
                    ],
                    "source": [
                        "obj-53",
                        2
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "obj-5",
                        0
                    ],
                    "source": [
                        "obj-54",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "obj-6",
                        0
                    ],
                    "source": [
                        "obj-55",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "obj-61",
                        0
                    ],
                    "source": [
                        "obj-6",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "obj-5",
                        0
                    ],
                    "source": [
                        "obj-60",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "obj-53",
                        0
                    ],
                    "source": [
                        "obj-61",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "obj-60",
                        0
                    ],
                    "source": [
                        "obj-62",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "obj-72",
                        0
                    ],
                    "source": [
                        "obj-65",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "obj-63",
                        0
                    ],
                    "midpoints": [
                        172.5,
                        558.5,
                        159.5,
                        558.5
                    ],
                    "source": [
                        "obj-67",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "obj-67",
                        0
                    ],
                    "source": [
                        "obj-68",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "obj-70",
                        0
                    ],
                    "source": [
                        "obj-68",
                        1
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "obj-71",
                        0
                    ],
                    "source": [
                        "obj-69",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "obj-9",
                        0
                    ],
                    "source": [
                        "obj-7",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "obj-63",
                        0
                    ],
                    "source": [
                        "obj-70",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "obj-49",
                        0
                    ],
                    "source": [
                        "obj-71",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "obj-68",
                        0
                    ],
                    "source": [
                        "obj-72",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "obj-58",
                        0
                    ],
                    "source": [
                        "obj-73",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "obj-75",
                        0
                    ],
                    "source": [
                        "obj-74",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "obj-63",
                        0
                    ],
                    "midpoints": [
                        334.5,
                        558.8515625,
                        159.5,
                        558.8515625
                    ],
                    "source": [
                        "obj-75",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "obj-78",
                        0
                    ],
                    "source": [
                        "obj-79",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "obj-55",
                        0
                    ],
                    "source": [
                        "obj-8",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "obj-87",
                        0
                    ],
                    "source": [
                        "obj-83",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "obj-82",
                        0
                    ],
                    "source": [
                        "obj-84",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "obj-11",
                        0
                    ],
                    "source": [
                        "obj-87",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "obj-100",
                        0
                    ],
                    "order": 0,
                    "source": [
                        "obj-93",
                        1
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "obj-58",
                        0
                    ],
                    "midpoints": [
                        1121.5,
                        451.83984375,
                        1097.5,
                        451.83984375
                    ],
                    "source": [
                        "obj-93",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "obj-73",
                        0
                    ],
                    "order": 1,
                    "source": [
                        "obj-93",
                        1
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "obj-86",
                        0
                    ],
                    "source": [
                        "obj-94",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "obj-88",
                        0
                    ],
                    "source": [
                        "obj-95",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "obj-95",
                        0
                    ],
                    "source": [
                        "obj-96",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "obj-102",
                        0
                    ],
                    "source": [
                        "obj-98",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "obj-900",
                        0
                    ],
                    "source": [
                        "obj-58",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "obj-902",
                        0
                    ],
                    "source": [
                        "obj-58",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "obj-904",
                        0
                    ],
                    "source": [
                        "obj-58",
                        1
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "obj-35",
                        0
                    ],
                    "source": [
                        "obj-901",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "obj-903",
                        0
                    ],
                    "source": [
                        "obj-905",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "obj-903",
                        1
                    ],
                    "source": [
                        "obj-18",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "obj-19",
                        0
                    ],
                    "source": [
                        "obj-903",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "obj-912",
                        0
                    ],
                    "source": [
                        "obj-910",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "obj-912",
                        0
                    ],
                    "source": [
                        "obj-911",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "obj-913",
                        0
                    ],
                    "source": [
                        "obj-912",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "obj-78",
                        0
                    ],
                    "source": [
                        "obj-913",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "obj-63",
                        0
                    ],
                    "source": [
                        "obj-913",
                        1
                    ]
                }
            }
        ],
        "autosave": 0
    }
}