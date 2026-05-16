PROGRAM main
VAR
	INPUT1 : bool AT %IX0.0;
	INPUT2 : bool AT %IX0.1;
	INPUT3 : bool AT %IX0.2;
	INPUT4 : bool AT %IX0.3;
	ANALOGINPUT1 : uint AT %IW0;
	ANALOGINPUT2 : uint AT %IW1;
	OUTPUT1 : bool AT %QX0.0;
	OUTPUT2 : bool AT %QX0.1;
	OUTPUT3 : bool AT %QX0.2;
	OUTPUT4 : bool AT %QX0.3;
	ANALOGOUTPUT1 : uint AT %QW0;
	ANALOGOUTPUT2 : uint AT %QW1;
	EC11_BUTTON : bool AT %IX0.4;
	EC11_A : bool AT %IX0.5;
	EC11_B : bool AT %IX0.6;
	BOOT : bool AT %IX0.7;
	ALARM1 : bool AT %IX1.0;
	ALARM2 : bool AT %IX1.1;
	ALARM3 : bool AT %IX1.2;
	WARNING1 : bool AT %IX1.3;
	WARNING2 : bool AT %IX1.4;
	WARNING3 : bool AT %IX1.5;
	HMI0 : HMI;
	WARNINGTEMP : uint := 10000;
	ALARMTEMP : uint := 15000;
	_2 : uint := 2;
	_1 : uint := 1;
	GETTEMPERATUREPRESSURE0 : getTemperaturePressure;
	TEMPERATURE : real AT %MD0;
	PRESSURE : real AT %MD2;
END_VAR

{
  "name": "main",
  "rungs": [
    {
      "id": "rung_main_67f36d52-8664-4367-863a-8cd20d62fe39",
      "comment": "",
      "defaultBounds": [
        300,
        100
      ],
      "reactFlowViewport": [
        445,
        174
      ],
      "nodes": [
        {
          "id": "left-rail-rung_main_67f36d52-8664-4367-863a-8cd20d62fe39",
          "type": "powerRail",
          "position": {
            "x": 0,
            "y": 30
          },
          "height": 40,
          "width": 3,
          "measured": {
            "width": 3,
            "height": 40
          },
          "draggable": false,
          "selectable": false,
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 3,
                  "y": 50
                },
                "relPosition": {
                  "x": 3,
                  "y": 20
                },
                "id": "left-rail",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 20,
                  "right": -3
                }
              }
            ],
            "inputHandles": [],
            "outputHandles": [
              {
                "glbPosition": {
                  "x": 3,
                  "y": 50
                },
                "relPosition": {
                  "x": 3,
                  "y": 20
                },
                "id": "left-rail",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 20,
                  "right": -3
                }
              }
            ],
            "outputConnector": {
              "glbPosition": {
                "x": 3,
                "y": 50
              },
              "relPosition": {
                "x": 3,
                "y": 20
              },
              "id": "left-rail",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "style": {
                "top": 20,
                "right": -3
              }
            },
            "numericId": "2843936",
            "variant": "left",
            "variable": {
              "name": ""
            },
            "executionOrder": 0,
            "draggable": false,
            "selectable": false,
            "deletable": false,
            "hasDivergence": false
          }
        },
        {
          "id": "PARALLEL_OPEN_5b2b1f20-96c9-4e87-9d5e-0369459e0263",
          "type": "parallel",
          "position": {
            "x": 23,
            "y": 49
          },
          "height": 2,
          "width": 4,
          "measured": {
            "width": 4,
            "height": 2
          },
          "draggable": false,
          "selectable": false,
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 23,
                  "y": 50
                },
                "relPosition": {
                  "x": 0,
                  "y": 1
                },
                "id": "input",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "visibility": "hidden",
                  "left": 3
                }
              },
              {
                "glbPosition": {
                  "x": 27,
                  "y": 50
                },
                "relPosition": {
                  "x": 2,
                  "y": 0
                },
                "id": "input-top",
                "position": "top",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 1
                }
              },
              {
                "glbPosition": {
                  "x": 27,
                  "y": 50
                },
                "relPosition": {
                  "x": 4,
                  "y": 1
                },
                "id": "output-right",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "visibility": "hidden",
                  "right": 3
                }
              },
              {
                "glbPosition": {
                  "x": 27,
                  "y": 50
                },
                "relPosition": {
                  "x": 2,
                  "y": 2
                },
                "id": "output-down",
                "position": "bottom",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "bottom": 1
                }
              }
            ],
            "inputHandles": [
              {
                "glbPosition": {
                  "x": 23,
                  "y": 50
                },
                "relPosition": {
                  "x": 0,
                  "y": 1
                },
                "id": "input",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "visibility": "hidden",
                  "left": 3
                }
              },
              {
                "glbPosition": {
                  "x": 27,
                  "y": 50
                },
                "relPosition": {
                  "x": 2,
                  "y": 0
                },
                "id": "input-top",
                "position": "top",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 1
                }
              }
            ],
            "outputHandles": [
              {
                "glbPosition": {
                  "x": 27,
                  "y": 50
                },
                "relPosition": {
                  "x": 4,
                  "y": 1
                },
                "id": "output-right",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "visibility": "hidden",
                  "right": 3
                }
              },
              {
                "glbPosition": {
                  "x": 27,
                  "y": 50
                },
                "relPosition": {
                  "x": 2,
                  "y": 2
                },
                "id": "output-down",
                "position": "bottom",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "bottom": 1
                }
              }
            ],
            "inputConnector": {
              "glbPosition": {
                "x": 23,
                "y": 50
              },
              "relPosition": {
                "x": 0,
                "y": 1
              },
              "id": "input",
              "position": "left",
              "type": "target",
              "isConnectable": false,
              "style": {
                "visibility": "hidden",
                "left": 3
              }
            },
            "outputConnector": {
              "glbPosition": {
                "x": 27,
                "y": 50
              },
              "relPosition": {
                "x": 4,
                "y": 1
              },
              "id": "output-right",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "style": {
                "visibility": "hidden",
                "right": 3
              }
            },
            "numericId": "1923254",
            "parallelInputConnector": {
              "glbPosition": {
                "x": 27,
                "y": 50
              },
              "relPosition": {
                "x": 2,
                "y": 0
              },
              "id": "input-top",
              "position": "top",
              "type": "target",
              "isConnectable": false,
              "style": {
                "top": 1
              }
            },
            "parallelOutputConnector": {
              "glbPosition": {
                "x": 27,
                "y": 50
              },
              "relPosition": {
                "x": 2,
                "y": 2
              },
              "id": "output-down",
              "position": "bottom",
              "type": "source",
              "isConnectable": false,
              "style": {
                "bottom": 1
              }
            },
            "parallelCloseReference": "PARALLEL_CLOSE_67c881ff-90af-425e-bc95-bcfa06667cd1",
            "type": "open",
            "variable": {
              "name": ""
            },
            "executionOrder": 0,
            "draggable": false,
            "selectable": false,
            "deletable": false
          }
        },
        {
          "id": "CONTACT_ed7252d4-75d1-4753-9e72-efbb2c26b04a",
          "type": "contact",
          "position": {
            "x": 72,
            "y": 38
          },
          "height": 24,
          "width": 24,
          "measured": {
            "width": 24,
            "height": 24
          },
          "draggable": true,
          "selectable": true,
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 72,
                  "y": 50
                },
                "relPosition": {
                  "x": 0,
                  "y": 12
                },
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "style": {
                  "left": -3
                }
              },
              {
                "glbPosition": {
                  "x": 96,
                  "y": 50
                },
                "relPosition": {
                  "x": 24,
                  "y": 12
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "style": {
                  "right": -3
                }
              }
            ],
            "variant": "default",
            "inputHandles": [
              {
                "glbPosition": {
                  "x": 72,
                  "y": 50
                },
                "relPosition": {
                  "x": 0,
                  "y": 12
                },
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "style": {
                  "left": -3
                }
              }
            ],
            "outputHandles": [
              {
                "glbPosition": {
                  "x": 96,
                  "y": 50
                },
                "relPosition": {
                  "x": 24,
                  "y": 12
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "style": {
                  "right": -3
                }
              }
            ],
            "inputConnector": {
              "glbPosition": {
                "x": 72,
                "y": 50
              },
              "relPosition": {
                "x": 0,
                "y": 12
              },
              "id": "input",
              "position": "left",
              "isConnectable": false,
              "type": "target",
              "style": {
                "left": -3
              }
            },
            "outputConnector": {
              "glbPosition": {
                "x": 96,
                "y": 50
              },
              "relPosition": {
                "x": 24,
                "y": 12
              },
              "id": "output",
              "position": "right",
              "isConnectable": false,
              "type": "source",
              "style": {
                "right": -3
              }
            },
            "numericId": "9188054",
            "variable": {
              "name": "INPUT1",
              "type": {
                "definition": "base-type",
                "value": "bool"
              },
              "class": "local",
              "location": "",
              "documentation": "",
              "debug": false
            },
            "executionOrder": 0,
            "draggable": true,
            "selectable": true,
            "deletable": true,
            "hasDivergence": false
          }
        },
        {
          "id": "CONTACT_c7da8ab7-8b7f-4790-9538-0c630b9a87ed",
          "type": "contact",
          "position": {
            "x": 72,
            "y": 130
          },
          "height": 24,
          "width": 24,
          "measured": {
            "width": 24,
            "height": 24
          },
          "draggable": true,
          "selectable": true,
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 72,
                  "y": 142
                },
                "relPosition": {
                  "x": 0,
                  "y": 12
                },
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "style": {
                  "left": -3
                }
              },
              {
                "glbPosition": {
                  "x": 96,
                  "y": 142
                },
                "relPosition": {
                  "x": 24,
                  "y": 12
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "style": {
                  "right": -3
                }
              }
            ],
            "variant": "default",
            "inputHandles": [
              {
                "glbPosition": {
                  "x": 72,
                  "y": 142
                },
                "relPosition": {
                  "x": 0,
                  "y": 12
                },
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "style": {
                  "left": -3
                }
              }
            ],
            "outputHandles": [
              {
                "glbPosition": {
                  "x": 96,
                  "y": 142
                },
                "relPosition": {
                  "x": 24,
                  "y": 12
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "style": {
                  "right": -3
                }
              }
            ],
            "inputConnector": {
              "glbPosition": {
                "x": 72,
                "y": 142
              },
              "relPosition": {
                "x": 0,
                "y": 12
              },
              "id": "input",
              "position": "left",
              "isConnectable": false,
              "type": "target",
              "style": {
                "left": -3
              }
            },
            "outputConnector": {
              "glbPosition": {
                "x": 96,
                "y": 142
              },
              "relPosition": {
                "x": 24,
                "y": 12
              },
              "id": "output",
              "position": "right",
              "isConnectable": false,
              "type": "source",
              "style": {
                "right": -3
              }
            },
            "numericId": "3293980",
            "variable": {
              "name": "OUTPUT1",
              "class": "local",
              "type": {
                "definition": "base-type",
                "value": "bool"
              },
              "location": "%QX0.0",
              "initialValue": null,
              "documentation": "",
              "debug": false
            },
            "executionOrder": 0,
            "draggable": true,
            "selectable": true,
            "deletable": true
          }
        },
        {
          "id": "PARALLEL_CLOSE_67c881ff-90af-425e-bc95-bcfa06667cd1",
          "type": "parallel",
          "position": {
            "x": 141,
            "y": 49
          },
          "height": 2,
          "width": 4,
          "measured": {
            "width": 4,
            "height": 2
          },
          "draggable": false,
          "selectable": false,
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 141,
                  "y": 50
                },
                "relPosition": {
                  "x": 0,
                  "y": 1
                },
                "id": "input",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "visibility": "hidden",
                  "left": 3
                }
              },
              {
                "glbPosition": {
                  "x": 145,
                  "y": 50
                },
                "relPosition": {
                  "x": 2,
                  "y": 2
                },
                "id": "input-down",
                "position": "bottom",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "bottom": 1
                }
              },
              {
                "glbPosition": {
                  "x": 145,
                  "y": 50
                },
                "relPosition": {
                  "x": 4,
                  "y": 1
                },
                "id": "output-right",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "visibility": "hidden",
                  "right": 3
                }
              },
              {
                "glbPosition": {
                  "x": 145,
                  "y": 50
                },
                "relPosition": {
                  "x": 2,
                  "y": 0
                },
                "id": "output-top",
                "position": "top",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 1
                }
              }
            ],
            "inputHandles": [
              {
                "glbPosition": {
                  "x": 141,
                  "y": 50
                },
                "relPosition": {
                  "x": 0,
                  "y": 1
                },
                "id": "input",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "visibility": "hidden",
                  "left": 3
                }
              },
              {
                "glbPosition": {
                  "x": 145,
                  "y": 50
                },
                "relPosition": {
                  "x": 2,
                  "y": 2
                },
                "id": "input-down",
                "position": "bottom",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "bottom": 1
                }
              }
            ],
            "outputHandles": [
              {
                "glbPosition": {
                  "x": 145,
                  "y": 50
                },
                "relPosition": {
                  "x": 4,
                  "y": 1
                },
                "id": "output-right",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "visibility": "hidden",
                  "right": 3
                }
              },
              {
                "glbPosition": {
                  "x": 145,
                  "y": 50
                },
                "relPosition": {
                  "x": 2,
                  "y": 0
                },
                "id": "output-top",
                "position": "top",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 1
                }
              }
            ],
            "inputConnector": {
              "glbPosition": {
                "x": 141,
                "y": 50
              },
              "relPosition": {
                "x": 0,
                "y": 1
              },
              "id": "input",
              "position": "left",
              "type": "target",
              "isConnectable": false,
              "style": {
                "visibility": "hidden",
                "left": 3
              }
            },
            "outputConnector": {
              "glbPosition": {
                "x": 145,
                "y": 50
              },
              "relPosition": {
                "x": 4,
                "y": 1
              },
              "id": "output-right",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "style": {
                "visibility": "hidden",
                "right": 3
              }
            },
            "numericId": "2234792",
            "parallelInputConnector": {
              "glbPosition": {
                "x": 145,
                "y": 50
              },
              "relPosition": {
                "x": 2,
                "y": 2
              },
              "id": "input-down",
              "position": "bottom",
              "type": "target",
              "isConnectable": false,
              "style": {
                "bottom": 1
              }
            },
            "parallelOutputConnector": {
              "glbPosition": {
                "x": 145,
                "y": 50
              },
              "relPosition": {
                "x": 2,
                "y": 0
              },
              "id": "output-top",
              "position": "top",
              "type": "source",
              "isConnectable": false,
              "style": {
                "top": 1
              }
            },
            "parallelOpenReference": "PARALLEL_OPEN_5b2b1f20-96c9-4e87-9d5e-0369459e0263",
            "type": "close",
            "variable": {
              "name": ""
            },
            "executionOrder": 0,
            "draggable": false,
            "selectable": false,
            "deletable": false
          }
        },
        {
          "id": "CONTACT_b7a88d32-2784-453f-85f2-850b8fa5e6fe",
          "type": "contact",
          "position": {
            "x": 190,
            "y": 38
          },
          "height": 24,
          "width": 24,
          "measured": {
            "width": 24,
            "height": 24
          },
          "draggable": true,
          "selectable": true,
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 190,
                  "y": 50
                },
                "relPosition": {
                  "x": 0,
                  "y": 12
                },
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "style": {
                  "left": -3
                }
              },
              {
                "glbPosition": {
                  "x": 214,
                  "y": 50
                },
                "relPosition": {
                  "x": 24,
                  "y": 12
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "style": {
                  "right": -3
                }
              }
            ],
            "variant": "negated",
            "inputHandles": [
              {
                "glbPosition": {
                  "x": 190,
                  "y": 50
                },
                "relPosition": {
                  "x": 0,
                  "y": 12
                },
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "style": {
                  "left": -3
                }
              }
            ],
            "outputHandles": [
              {
                "glbPosition": {
                  "x": 214,
                  "y": 50
                },
                "relPosition": {
                  "x": 24,
                  "y": 12
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "style": {
                  "right": -3
                }
              }
            ],
            "inputConnector": {
              "glbPosition": {
                "x": 190,
                "y": 50
              },
              "relPosition": {
                "x": 0,
                "y": 12
              },
              "id": "input",
              "position": "left",
              "isConnectable": false,
              "type": "target",
              "style": {
                "left": -3
              }
            },
            "outputConnector": {
              "glbPosition": {
                "x": 214,
                "y": 50
              },
              "relPosition": {
                "x": 24,
                "y": 12
              },
              "id": "output",
              "position": "right",
              "isConnectable": false,
              "type": "source",
              "style": {
                "right": -3
              }
            },
            "numericId": "10057948",
            "variable": {
              "name": "INPUT2",
              "class": "local",
              "type": {
                "definition": "base-type",
                "value": "bool"
              },
              "location": "%IX0.1",
              "initialValue": null,
              "documentation": "",
              "debug": false
            },
            "executionOrder": 0,
            "draggable": true,
            "selectable": true,
            "deletable": true,
            "hasDivergence": false
          }
        },
        {
          "id": "COIL_6017cbf8-1b82-4b37-af68-cbca5040a685",
          "type": "coil",
          "position": {
            "x": 304,
            "y": 38
          },
          "height": 24,
          "width": 28,
          "measured": {
            "width": 28,
            "height": 24
          },
          "draggable": true,
          "selectable": true,
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 304,
                  "y": 50
                },
                "relPosition": {
                  "x": 0,
                  "y": 12
                },
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "style": {
                  "left": -3
                }
              },
              {
                "glbPosition": {
                  "x": 332,
                  "y": 50
                },
                "relPosition": {
                  "x": 28,
                  "y": 12
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "style": {
                  "right": -3
                }
              }
            ],
            "variant": "default",
            "inputHandles": [
              {
                "glbPosition": {
                  "x": 304,
                  "y": 50
                },
                "relPosition": {
                  "x": 0,
                  "y": 12
                },
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "style": {
                  "left": -3
                }
              }
            ],
            "outputHandles": [
              {
                "glbPosition": {
                  "x": 332,
                  "y": 50
                },
                "relPosition": {
                  "x": 28,
                  "y": 12
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "style": {
                  "right": -3
                }
              }
            ],
            "inputConnector": {
              "glbPosition": {
                "x": 304,
                "y": 50
              },
              "relPosition": {
                "x": 0,
                "y": 12
              },
              "id": "input",
              "position": "left",
              "isConnectable": false,
              "type": "target",
              "style": {
                "left": -3
              }
            },
            "outputConnector": {
              "glbPosition": {
                "x": 332,
                "y": 50
              },
              "relPosition": {
                "x": 28,
                "y": 12
              },
              "id": "output",
              "position": "right",
              "isConnectable": false,
              "type": "source",
              "style": {
                "right": -3
              }
            },
            "numericId": "8861633",
            "variable": {
              "name": "OUTPUT1",
              "class": "local",
              "type": {
                "definition": "base-type",
                "value": "bool"
              },
              "location": "%QX0.0",
              "documentation": "",
              "debug": false
            },
            "executionOrder": 0,
            "draggable": true,
            "selectable": true,
            "deletable": true,
            "hasDivergence": false
          }
        },
        {
          "id": "right-rail-rung_main_67f36d52-8664-4367-863a-8cd20d62fe39",
          "type": "powerRail",
          "position": {
            "x": 442,
            "y": 30
          },
          "height": 40,
          "width": 3,
          "measured": {
            "width": 3,
            "height": 40
          },
          "draggable": false,
          "selectable": false,
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 297,
                  "y": 50
                },
                "relPosition": {
                  "x": 3,
                  "y": 20
                },
                "id": "right-rail",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 20,
                  "left": -3
                },
                "x": 442
              }
            ],
            "inputHandles": [
              {
                "glbPosition": {
                  "x": 297,
                  "y": 50
                },
                "relPosition": {
                  "x": 3,
                  "y": 20
                },
                "id": "right-rail",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 20,
                  "left": -3
                }
              }
            ],
            "outputHandles": [],
            "inputConnector": {
              "glbPosition": {
                "x": 297,
                "y": 50
              },
              "relPosition": {
                "x": 3,
                "y": 20
              },
              "id": "right-rail",
              "position": "left",
              "type": "target",
              "isConnectable": false,
              "style": {
                "top": 20,
                "left": -3
              }
            },
            "numericId": "5873170",
            "variant": "right",
            "variable": {
              "name": ""
            },
            "executionOrder": 0,
            "draggable": false,
            "selectable": false,
            "deletable": false,
            "hasDivergence": false
          }
        }
      ],
      "edges": [
        {
          "id": "e_COIL_6017cbf8-1b82-4b37-af68-cbca5040a685_right-rail-rung_main_67f36d52-8664-4367-863a-8cd20d62fe39__output_right-rail",
          "source": "COIL_6017cbf8-1b82-4b37-af68-cbca5040a685",
          "sourceHandle": "output",
          "target": "right-rail-rung_main_67f36d52-8664-4367-863a-8cd20d62fe39",
          "targetHandle": "right-rail"
        },
        {
          "id": "e_CONTACT_b7a88d32-2784-453f-85f2-850b8fa5e6fe_COIL_6017cbf8-1b82-4b37-af68-cbca5040a685__output_input",
          "source": "CONTACT_b7a88d32-2784-453f-85f2-850b8fa5e6fe",
          "sourceHandle": "output",
          "target": "COIL_6017cbf8-1b82-4b37-af68-cbca5040a685",
          "targetHandle": "input"
        },
        {
          "id": "e_left-rail-rung_main_67f36d52-8664-4367-863a-8cd20d62fe39_PARALLEL_OPEN_5b2b1f20-96c9-4e87-9d5e-0369459e0263__left-rail_input",
          "source": "left-rail-rung_main_67f36d52-8664-4367-863a-8cd20d62fe39",
          "sourceHandle": "left-rail",
          "target": "PARALLEL_OPEN_5b2b1f20-96c9-4e87-9d5e-0369459e0263",
          "targetHandle": "input"
        },
        {
          "id": "e_PARALLEL_OPEN_5b2b1f20-96c9-4e87-9d5e-0369459e0263_CONTACT_ed7252d4-75d1-4753-9e72-efbb2c26b04a__output-right_input",
          "source": "PARALLEL_OPEN_5b2b1f20-96c9-4e87-9d5e-0369459e0263",
          "sourceHandle": "output-right",
          "target": "CONTACT_ed7252d4-75d1-4753-9e72-efbb2c26b04a",
          "targetHandle": "input"
        },
        {
          "id": "e_CONTACT_ed7252d4-75d1-4753-9e72-efbb2c26b04a_PARALLEL_CLOSE_67c881ff-90af-425e-bc95-bcfa06667cd1__output_input",
          "source": "CONTACT_ed7252d4-75d1-4753-9e72-efbb2c26b04a",
          "sourceHandle": "output",
          "target": "PARALLEL_CLOSE_67c881ff-90af-425e-bc95-bcfa06667cd1",
          "targetHandle": "input"
        },
        {
          "id": "e_PARALLEL_CLOSE_67c881ff-90af-425e-bc95-bcfa06667cd1_CONTACT_b7a88d32-2784-453f-85f2-850b8fa5e6fe__output-right_input",
          "source": "PARALLEL_CLOSE_67c881ff-90af-425e-bc95-bcfa06667cd1",
          "sourceHandle": "output-right",
          "target": "CONTACT_b7a88d32-2784-453f-85f2-850b8fa5e6fe",
          "targetHandle": "input"
        },
        {
          "id": "e_PARALLEL_OPEN_5b2b1f20-96c9-4e87-9d5e-0369459e0263_CONTACT_c7da8ab7-8b7f-4790-9538-0c630b9a87ed__output-down_input",
          "source": "PARALLEL_OPEN_5b2b1f20-96c9-4e87-9d5e-0369459e0263",
          "sourceHandle": "output-down",
          "target": "CONTACT_c7da8ab7-8b7f-4790-9538-0c630b9a87ed",
          "targetHandle": "input"
        },
        {
          "id": "e_CONTACT_c7da8ab7-8b7f-4790-9538-0c630b9a87ed_PARALLEL_CLOSE_67c881ff-90af-425e-bc95-bcfa06667cd1__output_input-down",
          "source": "CONTACT_c7da8ab7-8b7f-4790-9538-0c630b9a87ed",
          "sourceHandle": "output",
          "target": "PARALLEL_CLOSE_67c881ff-90af-425e-bc95-bcfa06667cd1",
          "targetHandle": "input-down"
        }
      ]
    },
    {
      "id": "rung_main_5dff82f5-fb9c-42f5-a145-5b2025d6ee18",
      "comment": "",
      "defaultBounds": [
        300,
        100
      ],
      "reactFlowViewport": [
        610,
        174
      ],
      "nodes": [
        {
          "id": "left-rail-rung_main_5dff82f5-fb9c-42f5-a145-5b2025d6ee18",
          "type": "powerRail",
          "position": {
            "x": 0,
            "y": 30
          },
          "height": 40,
          "width": 3,
          "measured": {
            "width": 3,
            "height": 40
          },
          "draggable": false,
          "selectable": false,
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 3,
                  "y": 50
                },
                "relPosition": {
                  "x": 3,
                  "y": 20
                },
                "id": "left-rail",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 20,
                  "right": -3
                }
              }
            ],
            "inputHandles": [],
            "outputHandles": [
              {
                "glbPosition": {
                  "x": 3,
                  "y": 50
                },
                "relPosition": {
                  "x": 3,
                  "y": 20
                },
                "id": "left-rail",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 20,
                  "right": -3
                }
              }
            ],
            "outputConnector": {
              "glbPosition": {
                "x": 3,
                "y": 50
              },
              "relPosition": {
                "x": 3,
                "y": 20
              },
              "id": "left-rail",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "style": {
                "top": 20,
                "right": -3
              }
            },
            "numericId": "8540770",
            "variant": "left",
            "variable": {
              "name": ""
            },
            "executionOrder": 0,
            "draggable": false,
            "selectable": false,
            "deletable": false,
            "hasDivergence": false
          }
        },
        {
          "id": "CONTACT_a0b7b224-dfeb-4670-89a3-5e27b47ad235",
          "type": "contact",
          "position": {
            "x": 68,
            "y": 38
          },
          "height": 24,
          "width": 24,
          "measured": {
            "width": 24,
            "height": 24
          },
          "draggable": true,
          "selectable": true,
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 68,
                  "y": 50
                },
                "relPosition": {
                  "x": 0,
                  "y": 12
                },
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "style": {
                  "left": -3
                }
              },
              {
                "glbPosition": {
                  "x": 92,
                  "y": 50
                },
                "relPosition": {
                  "x": 24,
                  "y": 12
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "style": {
                  "right": -3
                }
              }
            ],
            "variant": "default",
            "inputHandles": [
              {
                "glbPosition": {
                  "x": 68,
                  "y": 50
                },
                "relPosition": {
                  "x": 0,
                  "y": 12
                },
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "style": {
                  "left": -3
                }
              }
            ],
            "outputHandles": [
              {
                "glbPosition": {
                  "x": 92,
                  "y": 50
                },
                "relPosition": {
                  "x": 24,
                  "y": 12
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "style": {
                  "right": -3
                }
              }
            ],
            "inputConnector": {
              "glbPosition": {
                "x": 68,
                "y": 50
              },
              "relPosition": {
                "x": 0,
                "y": 12
              },
              "id": "input",
              "position": "left",
              "isConnectable": false,
              "type": "target",
              "style": {
                "left": -3
              }
            },
            "outputConnector": {
              "glbPosition": {
                "x": 92,
                "y": 50
              },
              "relPosition": {
                "x": 24,
                "y": 12
              },
              "id": "output",
              "position": "right",
              "isConnectable": false,
              "type": "source",
              "style": {
                "right": -3
              }
            },
            "numericId": "673071",
            "variable": {
              "name": "OUTPUT1",
              "class": "local",
              "type": {
                "definition": "base-type",
                "value": "bool"
              },
              "location": "%QX0.0",
              "initialValue": null,
              "documentation": "",
              "debug": false
            },
            "executionOrder": 0,
            "draggable": true,
            "selectable": true,
            "deletable": true
          }
        },
        {
          "id": "BLOCK_ff04e3ed-c35b-434a-a67b-5161aafb67ef",
          "type": "block",
          "position": {
            "x": 257,
            "y": 14
          },
          "height": 140,
          "width": 90,
          "measured": {
            "width": 90,
            "height": 140
          },
          "draggable": true,
          "selectable": true,
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 257,
                  "y": 50
                },
                "relPosition": {
                  "x": 0,
                  "y": 36
                },
                "id": "EN",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 36,
                  "left": 0
                }
              },
              {
                "glbPosition": {
                  "x": 257,
                  "y": 90
                },
                "relPosition": {
                  "x": 0,
                  "y": 76
                },
                "id": "IN1",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 76,
                  "left": 0
                }
              },
              {
                "glbPosition": {
                  "x": 257,
                  "y": 130
                },
                "relPosition": {
                  "x": 0,
                  "y": 116
                },
                "id": "IN2",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 116,
                  "left": 0
                }
              },
              {
                "glbPosition": {
                  "x": 347,
                  "y": 50
                },
                "relPosition": {
                  "x": 90,
                  "y": 36
                },
                "id": "ENO",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 36,
                  "right": 0
                }
              },
              {
                "glbPosition": {
                  "x": 347,
                  "y": 90
                },
                "relPosition": {
                  "x": 90,
                  "y": 76
                },
                "id": "OUT",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 76,
                  "right": 0
                }
              }
            ],
            "inputHandles": [
              {
                "glbPosition": {
                  "x": 257,
                  "y": 50
                },
                "relPosition": {
                  "x": 0,
                  "y": 36
                },
                "id": "EN",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 36,
                  "left": 0
                }
              },
              {
                "glbPosition": {
                  "x": 257,
                  "y": 90
                },
                "relPosition": {
                  "x": 0,
                  "y": 76
                },
                "id": "IN1",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 76,
                  "left": 0
                }
              },
              {
                "glbPosition": {
                  "x": 257,
                  "y": 130
                },
                "relPosition": {
                  "x": 0,
                  "y": 116
                },
                "id": "IN2",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 116,
                  "left": 0
                }
              }
            ],
            "outputHandles": [
              {
                "glbPosition": {
                  "x": 347,
                  "y": 50
                },
                "relPosition": {
                  "x": 90,
                  "y": 36
                },
                "id": "ENO",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 36,
                  "right": 0
                }
              },
              {
                "glbPosition": {
                  "x": 347,
                  "y": 90
                },
                "relPosition": {
                  "x": 90,
                  "y": 76
                },
                "id": "OUT",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 76,
                  "right": 0
                }
              }
            ],
            "inputConnector": {
              "glbPosition": {
                "x": 257,
                "y": 50
              },
              "relPosition": {
                "x": 0,
                "y": 36
              },
              "id": "EN",
              "position": "left",
              "type": "target",
              "isConnectable": false,
              "style": {
                "top": 36,
                "left": 0
              }
            },
            "outputConnector": {
              "glbPosition": {
                "x": 347,
                "y": 50
              },
              "relPosition": {
                "x": 90,
                "y": 36
              },
              "id": "ENO",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "style": {
                "top": 36,
                "right": 0
              }
            },
            "numericId": "8598566",
            "variant": {
              "name": "DIV",
              "type": "function",
              "language": "st",
              "variables": [
                {
                  "name": "EN",
                  "class": "input",
                  "type": {
                    "definition": "base-type",
                    "value": "BOOL"
                  }
                },
                {
                  "name": "ENO",
                  "class": "output",
                  "type": {
                    "definition": "base-type",
                    "value": "BOOL"
                  }
                },
                {
                  "name": "OUT",
                  "class": "output",
                  "type": {
                    "definition": "generic-type",
                    "value": "ANY_NUM"
                  }
                },
                {
                  "name": "IN1",
                  "class": "input",
                  "type": {
                    "definition": "generic-type",
                    "value": "ANY_NUM"
                  }
                },
                {
                  "name": "IN2",
                  "class": "input",
                  "type": {
                    "definition": "generic-type",
                    "value": "ANY_NUM"
                  }
                }
              ],
              "body": "Division",
              "documentation": "(IN1: ANY_NUM, IN2:ANY_NUM) => OUT:ANY_NUM",
              "extensible": false
            },
            "variable": {
              "name": ""
            },
            "executionOrder": 0,
            "executionControl": true,
            "lockExecutionControl": true,
            "connectedVariables": [
              {
                "handleId": "IN1",
                "type": "input",
                "variable": {
                  "name": "ANALOGINPUT1",
                  "class": "local",
                  "type": {
                    "definition": "base-type",
                    "value": "uint"
                  },
                  "location": "%IW0",
                  "initialValue": null,
                  "documentation": "",
                  "debug": false
                }
              },
              {
                "handleId": "OUT",
                "type": "output",
                "variable": {
                  "name": "ANALOGOUTPUT1",
                  "class": "local",
                  "type": {
                    "definition": "base-type",
                    "value": "uint"
                  },
                  "location": "%QW0",
                  "initialValue": null,
                  "documentation": "",
                  "debug": false
                }
              },
              {
                "handleId": "IN2",
                "type": "input",
                "variable": {
                  "name": "_2",
                  "class": "local",
                  "type": {
                    "definition": "base-type",
                    "value": "uint"
                  },
                  "location": "",
                  "initialValue": "2",
                  "documentation": "",
                  "debug": false
                }
              }
            ],
            "draggable": true,
            "selectable": true,
            "deletable": true,
            "hasDivergence": false
          }
        },
        {
          "id": "right-rail-rung_main_5dff82f5-fb9c-42f5-a145-5b2025d6ee18",
          "type": "powerRail",
          "position": {
            "x": 607,
            "y": 30
          },
          "height": 40,
          "width": 3,
          "measured": {
            "width": 3,
            "height": 40
          },
          "draggable": false,
          "selectable": false,
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 297,
                  "y": 50
                },
                "relPosition": {
                  "x": 3,
                  "y": 20
                },
                "id": "right-rail",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 20,
                  "left": -3
                },
                "x": 607
              }
            ],
            "inputHandles": [
              {
                "glbPosition": {
                  "x": 297,
                  "y": 50
                },
                "relPosition": {
                  "x": 3,
                  "y": 20
                },
                "id": "right-rail",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 20,
                  "left": -3
                }
              }
            ],
            "outputHandles": [],
            "inputConnector": {
              "glbPosition": {
                "x": 297,
                "y": 50
              },
              "relPosition": {
                "x": 3,
                "y": 20
              },
              "id": "right-rail",
              "position": "left",
              "type": "target",
              "isConnectable": false,
              "style": {
                "top": 20,
                "left": -3
              }
            },
            "numericId": "4920598",
            "variant": "right",
            "variable": {
              "name": ""
            },
            "executionOrder": 0,
            "draggable": false,
            "selectable": false,
            "deletable": false,
            "hasDivergence": false
          }
        },
        {
          "id": "VARIABLE_f94a7704-412b-4320-9ca7-20cba736af14",
          "type": "variable",
          "position": {
            "x": 147,
            "y": 74
          },
          "height": 32,
          "width": 80,
          "measured": {
            "width": 80,
            "height": 32
          },
          "draggable": false,
          "selectable": true,
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 307,
                  "y": 90
                },
                "relPosition": {
                  "x": 80,
                  "y": 16
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source"
              }
            ],
            "inputHandles": [],
            "outputHandles": [
              {
                "glbPosition": {
                  "x": 307,
                  "y": 90
                },
                "relPosition": {
                  "x": 80,
                  "y": 16
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source"
              }
            ],
            "outputConnector": {
              "glbPosition": {
                "x": 307,
                "y": 90
              },
              "relPosition": {
                "x": 80,
                "y": 16
              },
              "id": "output",
              "position": "right",
              "isConnectable": false,
              "type": "source"
            },
            "numericId": "6627951",
            "variable": {
              "name": "ANALOGINPUT1",
              "class": "local",
              "type": {
                "definition": "base-type",
                "value": "uint"
              },
              "location": "%IW0",
              "initialValue": null,
              "documentation": "",
              "debug": false,
              "id": "broken-VARIABLE_f94a7704-412b-4320-9ca7-20cba736af14"
            },
            "executionOrder": 0,
            "variant": "input",
            "block": {
              "id": "BLOCK_ff04e3ed-c35b-434a-a67b-5161aafb67ef",
              "handleId": "IN1",
              "variableType": {
                "name": "IN1",
                "class": "input",
                "type": {
                  "definition": "generic-type",
                  "value": "ANY_NUM"
                }
              }
            },
            "draggable": false,
            "selectable": true,
            "deletable": false,
            "wrongVariable": true
          }
        },
        {
          "id": "VARIABLE_ef584b98-38f7-4506-a602-a46f7098dcd7",
          "type": "variable",
          "position": {
            "x": 147,
            "y": 114
          },
          "height": 32,
          "width": 80,
          "measured": {
            "width": 80,
            "height": 32
          },
          "draggable": false,
          "selectable": true,
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 307,
                  "y": 130
                },
                "relPosition": {
                  "x": 80,
                  "y": 16
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source"
              }
            ],
            "inputHandles": [],
            "outputHandles": [
              {
                "glbPosition": {
                  "x": 307,
                  "y": 130
                },
                "relPosition": {
                  "x": 80,
                  "y": 16
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source"
              }
            ],
            "outputConnector": {
              "glbPosition": {
                "x": 307,
                "y": 130
              },
              "relPosition": {
                "x": 80,
                "y": 16
              },
              "id": "output",
              "position": "right",
              "isConnectable": false,
              "type": "source"
            },
            "numericId": "1239479",
            "variable": {
              "name": "_2",
              "class": "local",
              "type": {
                "definition": "base-type",
                "value": "uint"
              },
              "location": "",
              "initialValue": "2",
              "documentation": "",
              "debug": false,
              "id": "broken-VARIABLE_ef584b98-38f7-4506-a602-a46f7098dcd7"
            },
            "executionOrder": 0,
            "variant": "input",
            "block": {
              "id": "BLOCK_ff04e3ed-c35b-434a-a67b-5161aafb67ef",
              "handleId": "IN2",
              "variableType": {
                "name": "IN2",
                "class": "input",
                "type": {
                  "definition": "generic-type",
                  "value": "ANY_NUM"
                }
              }
            },
            "draggable": false,
            "selectable": true,
            "deletable": false,
            "wrongVariable": true
          }
        },
        {
          "id": "VARIABLE_fa371ee2-384d-4447-b342-90ab3030dcb3",
          "type": "variable",
          "position": {
            "x": 377,
            "y": 74
          },
          "height": 32,
          "width": 80,
          "measured": {
            "width": 80,
            "height": 32
          },
          "draggable": false,
          "selectable": true,
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 377,
                  "y": 90
                },
                "relPosition": {
                  "x": 0,
                  "y": 16
                },
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target"
              }
            ],
            "inputHandles": [
              {
                "glbPosition": {
                  "x": 377,
                  "y": 90
                },
                "relPosition": {
                  "x": 0,
                  "y": 16
                },
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target"
              }
            ],
            "outputHandles": [],
            "inputConnector": {
              "glbPosition": {
                "x": 377,
                "y": 90
              },
              "relPosition": {
                "x": 0,
                "y": 16
              },
              "id": "input",
              "position": "left",
              "isConnectable": false,
              "type": "target"
            },
            "numericId": "6999865",
            "variable": {
              "name": "ANALOGOUTPUT1",
              "class": "local",
              "type": {
                "definition": "base-type",
                "value": "uint"
              },
              "location": "%QW0",
              "initialValue": null,
              "documentation": "",
              "debug": false,
              "id": "broken-VARIABLE_fa371ee2-384d-4447-b342-90ab3030dcb3"
            },
            "executionOrder": 0,
            "variant": "output",
            "block": {
              "id": "BLOCK_ff04e3ed-c35b-434a-a67b-5161aafb67ef",
              "handleId": "OUT",
              "variableType": {
                "name": "OUT",
                "class": "output",
                "type": {
                  "definition": "generic-type",
                  "value": "ANY_NUM"
                }
              }
            },
            "draggable": false,
            "selectable": true,
            "deletable": false,
            "wrongVariable": true
          }
        }
      ],
      "edges": [
        {
          "id": "e_BLOCK_ff04e3ed-c35b-434a-a67b-5161aafb67ef_right-rail-rung_main_5dff82f5-fb9c-42f5-a145-5b2025d6ee18__ENO_right-rail",
          "source": "BLOCK_ff04e3ed-c35b-434a-a67b-5161aafb67ef",
          "sourceHandle": "ENO",
          "target": "right-rail-rung_main_5dff82f5-fb9c-42f5-a145-5b2025d6ee18",
          "targetHandle": "right-rail"
        },
        {
          "id": "e_left-rail-rung_main_5dff82f5-fb9c-42f5-a145-5b2025d6ee18_CONTACT_a0b7b224-dfeb-4670-89a3-5e27b47ad235__left-rail_input",
          "source": "left-rail-rung_main_5dff82f5-fb9c-42f5-a145-5b2025d6ee18",
          "sourceHandle": "left-rail",
          "target": "CONTACT_a0b7b224-dfeb-4670-89a3-5e27b47ad235",
          "targetHandle": "input"
        },
        {
          "id": "e_CONTACT_a0b7b224-dfeb-4670-89a3-5e27b47ad235_BLOCK_ff04e3ed-c35b-434a-a67b-5161aafb67ef__output_EN",
          "source": "CONTACT_a0b7b224-dfeb-4670-89a3-5e27b47ad235",
          "sourceHandle": "output",
          "target": "BLOCK_ff04e3ed-c35b-434a-a67b-5161aafb67ef",
          "targetHandle": "EN"
        },
        {
          "id": "e_VARIABLE_f94a7704-412b-4320-9ca7-20cba736af14_BLOCK_ff04e3ed-c35b-434a-a67b-5161aafb67ef__output_IN1",
          "source": "VARIABLE_f94a7704-412b-4320-9ca7-20cba736af14",
          "sourceHandle": "output",
          "target": "BLOCK_ff04e3ed-c35b-434a-a67b-5161aafb67ef",
          "targetHandle": "IN1"
        },
        {
          "id": "e_VARIABLE_ef584b98-38f7-4506-a602-a46f7098dcd7_BLOCK_ff04e3ed-c35b-434a-a67b-5161aafb67ef__output_IN2",
          "source": "VARIABLE_ef584b98-38f7-4506-a602-a46f7098dcd7",
          "sourceHandle": "output",
          "target": "BLOCK_ff04e3ed-c35b-434a-a67b-5161aafb67ef",
          "targetHandle": "IN2"
        },
        {
          "id": "e_BLOCK_ff04e3ed-c35b-434a-a67b-5161aafb67ef_VARIABLE_fa371ee2-384d-4447-b342-90ab3030dcb3__OUT_input",
          "source": "BLOCK_ff04e3ed-c35b-434a-a67b-5161aafb67ef",
          "sourceHandle": "OUT",
          "target": "VARIABLE_fa371ee2-384d-4447-b342-90ab3030dcb3",
          "targetHandle": "input"
        }
      ]
    },
    {
      "id": "rung_main_9fcc2817-3c11-4bda-a316-9d43804b2349",
      "comment": "",
      "defaultBounds": [
        300,
        100
      ],
      "reactFlowViewport": [
        496,
        174
      ],
      "nodes": [
        {
          "id": "left-rail-rung_main_9fcc2817-3c11-4bda-a316-9d43804b2349",
          "type": "powerRail",
          "position": {
            "x": 0,
            "y": 30
          },
          "height": 40,
          "width": 3,
          "measured": {
            "width": 3,
            "height": 40
          },
          "draggable": false,
          "selectable": false,
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 3,
                  "y": 50
                },
                "relPosition": {
                  "x": 3,
                  "y": 20
                },
                "id": "left-rail",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 20,
                  "right": -3
                }
              }
            ],
            "inputHandles": [],
            "outputHandles": [
              {
                "glbPosition": {
                  "x": 3,
                  "y": 50
                },
                "relPosition": {
                  "x": 3,
                  "y": 20
                },
                "id": "left-rail",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 20,
                  "right": -3
                }
              }
            ],
            "outputConnector": {
              "glbPosition": {
                "x": 3,
                "y": 50
              },
              "relPosition": {
                "x": 3,
                "y": 20
              },
              "id": "left-rail",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "style": {
                "top": 20,
                "right": -3
              }
            },
            "numericId": "1583767",
            "variant": "left",
            "variable": {
              "name": ""
            },
            "executionOrder": 0,
            "draggable": false,
            "selectable": false,
            "deletable": false,
            "hasDivergence": false
          }
        },
        {
          "id": "BLOCK_c39c5483-5642-4103-99d5-23e282bbe9ae",
          "type": "block",
          "position": {
            "x": 143,
            "y": 14
          },
          "height": 140,
          "width": 90,
          "measured": {
            "width": 90,
            "height": 140
          },
          "draggable": true,
          "selectable": true,
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 143,
                  "y": 50
                },
                "relPosition": {
                  "x": 0,
                  "y": 36
                },
                "id": "EN",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 36,
                  "left": 0
                }
              },
              {
                "glbPosition": {
                  "x": 143,
                  "y": 90
                },
                "relPosition": {
                  "x": 0,
                  "y": 76
                },
                "id": "IN1",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 76,
                  "left": 0
                }
              },
              {
                "glbPosition": {
                  "x": 143,
                  "y": 130
                },
                "relPosition": {
                  "x": 0,
                  "y": 116
                },
                "id": "IN2",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 116,
                  "left": 0
                }
              },
              {
                "glbPosition": {
                  "x": 233,
                  "y": 50
                },
                "relPosition": {
                  "x": 90,
                  "y": 36
                },
                "id": "ENO",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 36,
                  "right": 0
                }
              },
              {
                "glbPosition": {
                  "x": 233,
                  "y": 90
                },
                "relPosition": {
                  "x": 90,
                  "y": 76
                },
                "id": "OUT",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 76,
                  "right": 0
                }
              }
            ],
            "inputHandles": [
              {
                "glbPosition": {
                  "x": 143,
                  "y": 50
                },
                "relPosition": {
                  "x": 0,
                  "y": 36
                },
                "id": "EN",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 36,
                  "left": 0
                }
              },
              {
                "glbPosition": {
                  "x": 143,
                  "y": 90
                },
                "relPosition": {
                  "x": 0,
                  "y": 76
                },
                "id": "IN1",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 76,
                  "left": 0
                }
              },
              {
                "glbPosition": {
                  "x": 143,
                  "y": 130
                },
                "relPosition": {
                  "x": 0,
                  "y": 116
                },
                "id": "IN2",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 116,
                  "left": 0
                }
              }
            ],
            "outputHandles": [
              {
                "glbPosition": {
                  "x": 233,
                  "y": 50
                },
                "relPosition": {
                  "x": 90,
                  "y": 36
                },
                "id": "ENO",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 36,
                  "right": 0
                }
              },
              {
                "glbPosition": {
                  "x": 233,
                  "y": 90
                },
                "relPosition": {
                  "x": 90,
                  "y": 76
                },
                "id": "OUT",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 76,
                  "right": 0
                }
              }
            ],
            "inputConnector": {
              "glbPosition": {
                "x": 143,
                "y": 50
              },
              "relPosition": {
                "x": 0,
                "y": 36
              },
              "id": "EN",
              "position": "left",
              "type": "target",
              "isConnectable": false,
              "style": {
                "top": 36,
                "left": 0
              }
            },
            "outputConnector": {
              "glbPosition": {
                "x": 233,
                "y": 50
              },
              "relPosition": {
                "x": 90,
                "y": 36
              },
              "id": "ENO",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "style": {
                "top": 36,
                "right": 0
              }
            },
            "numericId": "9787668",
            "variant": {
              "name": "GT",
              "type": "function",
              "language": "st",
              "variables": [
                {
                  "name": "EN",
                  "class": "input",
                  "type": {
                    "definition": "base-type",
                    "value": "BOOL"
                  }
                },
                {
                  "name": "ENO",
                  "class": "output",
                  "type": {
                    "definition": "base-type",
                    "value": "BOOL"
                  }
                },
                {
                  "name": "OUT",
                  "class": "output",
                  "type": {
                    "definition": "base-type",
                    "value": "BOOL"
                  }
                },
                {
                  "name": "IN1",
                  "class": "input",
                  "type": {
                    "definition": "generic-type",
                    "value": "ANY"
                  }
                },
                {
                  "name": "IN2",
                  "class": "input",
                  "type": {
                    "definition": "generic-type",
                    "value": "ANY"
                  }
                }
              ],
              "body": "Greater Than",
              "documentation": "(IN1: ANY, IN2: ANY) => OUT:BOOL",
              "extensible": true
            },
            "variable": {
              "name": ""
            },
            "executionOrder": 1,
            "executionControl": true,
            "lockExecutionControl": false,
            "connectedVariables": [
              {
                "handleId": "OUT",
                "type": "output",
                "variable": {
                  "name": "WARNING1",
                  "class": "local",
                  "type": {
                    "definition": "base-type",
                    "value": "bool"
                  },
                  "location": "%IX1.3",
                  "initialValue": null,
                  "documentation": "",
                  "debug": false
                }
              },
              {
                "handleId": "IN1",
                "type": "input",
                "variable": {
                  "name": "ANALOGINPUT1",
                  "class": "local",
                  "type": {
                    "definition": "base-type",
                    "value": "uint"
                  },
                  "location": "%IW0",
                  "initialValue": null,
                  "documentation": "",
                  "debug": false
                }
              },
              {
                "handleId": "IN2",
                "type": "input",
                "variable": {
                  "name": "WARNINGTEMP"
                }
              }
            ],
            "draggable": true,
            "selectable": true,
            "deletable": true,
            "hasDivergence": false
          }
        },
        {
          "id": "right-rail-rung_main_9fcc2817-3c11-4bda-a316-9d43804b2349",
          "type": "powerRail",
          "position": {
            "x": 493,
            "y": 30
          },
          "height": 40,
          "width": 3,
          "measured": {
            "width": 3,
            "height": 40
          },
          "draggable": false,
          "selectable": false,
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 297,
                  "y": 50
                },
                "relPosition": {
                  "x": 3,
                  "y": 20
                },
                "id": "right-rail",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 20,
                  "left": -3
                },
                "x": 493
              }
            ],
            "inputHandles": [
              {
                "glbPosition": {
                  "x": 297,
                  "y": 50
                },
                "relPosition": {
                  "x": 3,
                  "y": 20
                },
                "id": "right-rail",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 20,
                  "left": -3
                }
              }
            ],
            "outputHandles": [],
            "inputConnector": {
              "glbPosition": {
                "x": 297,
                "y": 50
              },
              "relPosition": {
                "x": 3,
                "y": 20
              },
              "id": "right-rail",
              "position": "left",
              "type": "target",
              "isConnectable": false,
              "style": {
                "top": 20,
                "left": -3
              }
            },
            "numericId": "4302885",
            "variant": "right",
            "variable": {
              "name": ""
            },
            "executionOrder": 0,
            "draggable": false,
            "selectable": false,
            "deletable": false,
            "hasDivergence": false
          }
        },
        {
          "id": "VARIABLE_a7e9f315-0200-433c-91d6-fecf090aee86",
          "type": "variable",
          "position": {
            "x": 33,
            "y": 74
          },
          "height": 32,
          "width": 80,
          "measured": {
            "width": 80,
            "height": 32
          },
          "draggable": false,
          "selectable": true,
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 193,
                  "y": 90
                },
                "relPosition": {
                  "x": 80,
                  "y": 16
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source"
              }
            ],
            "inputHandles": [],
            "outputHandles": [
              {
                "glbPosition": {
                  "x": 193,
                  "y": 90
                },
                "relPosition": {
                  "x": 80,
                  "y": 16
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source"
              }
            ],
            "outputConnector": {
              "glbPosition": {
                "x": 193,
                "y": 90
              },
              "relPosition": {
                "x": 80,
                "y": 16
              },
              "id": "output",
              "position": "right",
              "isConnectable": false,
              "type": "source"
            },
            "numericId": "7817589",
            "variable": {
              "name": "ANALOGINPUT1",
              "class": "local",
              "type": {
                "definition": "base-type",
                "value": "uint"
              },
              "location": "%IW0",
              "initialValue": null,
              "documentation": "",
              "debug": false,
              "id": "broken-VARIABLE_a7e9f315-0200-433c-91d6-fecf090aee86"
            },
            "executionOrder": 0,
            "variant": "input",
            "block": {
              "id": "BLOCK_c39c5483-5642-4103-99d5-23e282bbe9ae",
              "handleId": "IN1",
              "variableType": {
                "name": "IN1",
                "class": "input",
                "type": {
                  "definition": "generic-type",
                  "value": "ANY"
                }
              }
            },
            "draggable": false,
            "selectable": true,
            "deletable": false,
            "wrongVariable": true
          }
        },
        {
          "id": "VARIABLE_24779413-de2b-48ce-9ead-a1d3b234d1fb",
          "type": "variable",
          "position": {
            "x": 33,
            "y": 114
          },
          "height": 32,
          "width": 80,
          "measured": {
            "width": 80,
            "height": 32
          },
          "draggable": false,
          "selectable": true,
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 193,
                  "y": 130
                },
                "relPosition": {
                  "x": 80,
                  "y": 16
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source"
              }
            ],
            "inputHandles": [],
            "outputHandles": [
              {
                "glbPosition": {
                  "x": 193,
                  "y": 130
                },
                "relPosition": {
                  "x": 80,
                  "y": 16
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source"
              }
            ],
            "outputConnector": {
              "glbPosition": {
                "x": 193,
                "y": 130
              },
              "relPosition": {
                "x": 80,
                "y": 16
              },
              "id": "output",
              "position": "right",
              "isConnectable": false,
              "type": "source"
            },
            "numericId": "8068493",
            "variable": {
              "name": "WARNINGTEMP",
              "class": "local",
              "type": {
                "definition": "base-type",
                "value": "uint"
              },
              "location": "",
              "initialValue": "10000",
              "documentation": "",
              "debug": false,
              "id": "broken-VARIABLE_24779413-de2b-48ce-9ead-a1d3b234d1fb"
            },
            "executionOrder": 0,
            "variant": "input",
            "block": {
              "id": "BLOCK_c39c5483-5642-4103-99d5-23e282bbe9ae",
              "handleId": "IN2",
              "variableType": {
                "name": "IN2",
                "class": "input",
                "type": {
                  "definition": "generic-type",
                  "value": "ANY"
                }
              }
            },
            "draggable": false,
            "selectable": true,
            "deletable": false,
            "wrongVariable": true
          }
        },
        {
          "id": "VARIABLE_8786a990-a9d5-40a7-96cf-440d3ed6cf70",
          "type": "variable",
          "position": {
            "x": 263,
            "y": 74
          },
          "height": 32,
          "width": 80,
          "measured": {
            "width": 80,
            "height": 32
          },
          "draggable": false,
          "selectable": true,
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 263,
                  "y": 90
                },
                "relPosition": {
                  "x": 0,
                  "y": 16
                },
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target"
              }
            ],
            "inputHandles": [
              {
                "glbPosition": {
                  "x": 263,
                  "y": 90
                },
                "relPosition": {
                  "x": 0,
                  "y": 16
                },
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target"
              }
            ],
            "outputHandles": [],
            "inputConnector": {
              "glbPosition": {
                "x": 263,
                "y": 90
              },
              "relPosition": {
                "x": 0,
                "y": 16
              },
              "id": "input",
              "position": "left",
              "isConnectable": false,
              "type": "target"
            },
            "numericId": "5954118",
            "variable": {
              "name": "WARNING1",
              "class": "local",
              "type": {
                "definition": "base-type",
                "value": "bool"
              },
              "location": "%IX1.3",
              "initialValue": null,
              "documentation": "",
              "debug": false,
              "id": "broken-VARIABLE_8786a990-a9d5-40a7-96cf-440d3ed6cf70"
            },
            "executionOrder": 0,
            "variant": "output",
            "block": {
              "id": "BLOCK_c39c5483-5642-4103-99d5-23e282bbe9ae",
              "handleId": "OUT",
              "variableType": {
                "name": "OUT",
                "class": "output",
                "type": {
                  "definition": "base-type",
                  "value": "BOOL"
                }
              }
            },
            "draggable": false,
            "selectable": true,
            "deletable": false,
            "wrongVariable": true
          }
        }
      ],
      "edges": [
        {
          "id": "e_left-rail-rung_main_9fcc2817-3c11-4bda-a316-9d43804b2349_BLOCK_c39c5483-5642-4103-99d5-23e282bbe9ae__left-rail_IN1",
          "source": "left-rail-rung_main_9fcc2817-3c11-4bda-a316-9d43804b2349",
          "sourceHandle": "left-rail",
          "target": "BLOCK_c39c5483-5642-4103-99d5-23e282bbe9ae",
          "targetHandle": "EN"
        },
        {
          "id": "e_BLOCK_c39c5483-5642-4103-99d5-23e282bbe9ae_right-rail-rung_main_9fcc2817-3c11-4bda-a316-9d43804b2349__ENO_right-rail",
          "source": "BLOCK_c39c5483-5642-4103-99d5-23e282bbe9ae",
          "sourceHandle": "ENO",
          "target": "right-rail-rung_main_9fcc2817-3c11-4bda-a316-9d43804b2349",
          "targetHandle": "right-rail"
        },
        {
          "id": "e_VARIABLE_a7e9f315-0200-433c-91d6-fecf090aee86_BLOCK_c39c5483-5642-4103-99d5-23e282bbe9ae__output_IN1",
          "source": "VARIABLE_a7e9f315-0200-433c-91d6-fecf090aee86",
          "sourceHandle": "output",
          "target": "BLOCK_c39c5483-5642-4103-99d5-23e282bbe9ae",
          "targetHandle": "IN1"
        },
        {
          "id": "e_VARIABLE_24779413-de2b-48ce-9ead-a1d3b234d1fb_BLOCK_c39c5483-5642-4103-99d5-23e282bbe9ae__output_IN2",
          "source": "VARIABLE_24779413-de2b-48ce-9ead-a1d3b234d1fb",
          "sourceHandle": "output",
          "target": "BLOCK_c39c5483-5642-4103-99d5-23e282bbe9ae",
          "targetHandle": "IN2"
        },
        {
          "id": "e_BLOCK_c39c5483-5642-4103-99d5-23e282bbe9ae_VARIABLE_8786a990-a9d5-40a7-96cf-440d3ed6cf70__OUT_input",
          "source": "BLOCK_c39c5483-5642-4103-99d5-23e282bbe9ae",
          "sourceHandle": "OUT",
          "target": "VARIABLE_8786a990-a9d5-40a7-96cf-440d3ed6cf70",
          "targetHandle": "input"
        }
      ]
    },
    {
      "id": "rung_main_08dff9b3-715e-473c-9936-2ccfda92b992",
      "comment": "",
      "defaultBounds": [
        300,
        100
      ],
      "reactFlowViewport": [
        496,
        174
      ],
      "nodes": [
        {
          "id": "left-rail-rung_main_9fcc2817-3c11-4bda-a316-9d43804b2349",
          "type": "powerRail",
          "position": {
            "x": 0,
            "y": 30
          },
          "height": 40,
          "width": 3,
          "measured": {
            "width": 3,
            "height": 40
          },
          "draggable": false,
          "selectable": false,
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 3,
                  "y": 50
                },
                "relPosition": {
                  "x": 3,
                  "y": 20
                },
                "id": "left-rail",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 20,
                  "right": -3
                }
              }
            ],
            "inputHandles": [],
            "outputHandles": [
              {
                "glbPosition": {
                  "x": 3,
                  "y": 50
                },
                "relPosition": {
                  "x": 3,
                  "y": 20
                },
                "id": "left-rail",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 20,
                  "right": -3
                }
              }
            ],
            "outputConnector": {
              "glbPosition": {
                "x": 3,
                "y": 50
              },
              "relPosition": {
                "x": 3,
                "y": 20
              },
              "id": "left-rail",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "style": {
                "top": 20,
                "right": -3
              }
            },
            "numericId": "5439342",
            "variant": "left",
            "variable": {
              "name": ""
            },
            "executionOrder": 0,
            "draggable": false,
            "selectable": false,
            "deletable": false,
            "hasDivergence": false
          }
        },
        {
          "id": "BLOCK_27e2d9a5-ddd5-4226-9f8f-340a3f0cbffb",
          "type": "block",
          "position": {
            "x": 143,
            "y": 14
          },
          "height": 140,
          "width": 90,
          "measured": {
            "width": 90,
            "height": 140
          },
          "draggable": true,
          "selectable": true,
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 143,
                  "y": 50
                },
                "relPosition": {
                  "x": 0,
                  "y": 36
                },
                "id": "EN",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 36,
                  "left": 0
                }
              },
              {
                "glbPosition": {
                  "x": 143,
                  "y": 90
                },
                "relPosition": {
                  "x": 0,
                  "y": 76
                },
                "id": "IN1",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 76,
                  "left": 0
                }
              },
              {
                "glbPosition": {
                  "x": 143,
                  "y": 130
                },
                "relPosition": {
                  "x": 0,
                  "y": 116
                },
                "id": "IN2",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 116,
                  "left": 0
                }
              },
              {
                "glbPosition": {
                  "x": 233,
                  "y": 50
                },
                "relPosition": {
                  "x": 90,
                  "y": 36
                },
                "id": "ENO",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 36,
                  "right": 0
                }
              },
              {
                "glbPosition": {
                  "x": 233,
                  "y": 90
                },
                "relPosition": {
                  "x": 90,
                  "y": 76
                },
                "id": "OUT",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 76,
                  "right": 0
                }
              }
            ],
            "inputHandles": [
              {
                "glbPosition": {
                  "x": 143,
                  "y": 50
                },
                "relPosition": {
                  "x": 0,
                  "y": 36
                },
                "id": "EN",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 36,
                  "left": 0
                }
              },
              {
                "glbPosition": {
                  "x": 143,
                  "y": 90
                },
                "relPosition": {
                  "x": 0,
                  "y": 76
                },
                "id": "IN1",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 76,
                  "left": 0
                }
              },
              {
                "glbPosition": {
                  "x": 143,
                  "y": 130
                },
                "relPosition": {
                  "x": 0,
                  "y": 116
                },
                "id": "IN2",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 116,
                  "left": 0
                }
              }
            ],
            "outputHandles": [
              {
                "glbPosition": {
                  "x": 233,
                  "y": 50
                },
                "relPosition": {
                  "x": 90,
                  "y": 36
                },
                "id": "ENO",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 36,
                  "right": 0
                }
              },
              {
                "glbPosition": {
                  "x": 233,
                  "y": 90
                },
                "relPosition": {
                  "x": 90,
                  "y": 76
                },
                "id": "OUT",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 76,
                  "right": 0
                }
              }
            ],
            "inputConnector": {
              "glbPosition": {
                "x": 143,
                "y": 50
              },
              "relPosition": {
                "x": 0,
                "y": 36
              },
              "id": "EN",
              "position": "left",
              "type": "target",
              "isConnectable": false,
              "style": {
                "top": 36,
                "left": 0
              }
            },
            "outputConnector": {
              "glbPosition": {
                "x": 233,
                "y": 50
              },
              "relPosition": {
                "x": 90,
                "y": 36
              },
              "id": "ENO",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "style": {
                "top": 36,
                "right": 0
              }
            },
            "numericId": "6069642",
            "variant": {
              "name": "GT",
              "type": "function",
              "language": "st",
              "variables": [
                {
                  "name": "EN",
                  "class": "input",
                  "type": {
                    "definition": "base-type",
                    "value": "BOOL"
                  }
                },
                {
                  "name": "ENO",
                  "class": "output",
                  "type": {
                    "definition": "base-type",
                    "value": "BOOL"
                  }
                },
                {
                  "name": "OUT",
                  "class": "output",
                  "type": {
                    "definition": "base-type",
                    "value": "BOOL"
                  }
                },
                {
                  "name": "IN1",
                  "class": "input",
                  "type": {
                    "definition": "generic-type",
                    "value": "ANY"
                  }
                },
                {
                  "name": "IN2",
                  "class": "input",
                  "type": {
                    "definition": "generic-type",
                    "value": "ANY"
                  }
                }
              ],
              "body": "Greater Than",
              "documentation": "(IN1: ANY, IN2: ANY) => OUT:BOOL",
              "extensible": true
            },
            "variable": {
              "name": ""
            },
            "executionOrder": 0,
            "executionControl": true,
            "lockExecutionControl": false,
            "connectedVariables": [
              {
                "handleId": "IN1",
                "type": "input",
                "variable": {
                  "name": "ANALOGINPUT1",
                  "class": "local",
                  "type": {
                    "definition": "base-type",
                    "value": "uint"
                  },
                  "location": "%IW0",
                  "initialValue": null,
                  "documentation": "",
                  "debug": false
                }
              },
              {
                "handleId": "IN2",
                "type": "input",
                "variable": {
                  "name": "ALARMTEMP",
                  "type": {
                    "definition": "base-type",
                    "value": "uint"
                  },
                  "class": "local",
                  "location": "",
                  "documentation": "",
                  "debug": false,
                  "initialValue": "60000"
                }
              },
              {
                "handleId": "OUT",
                "type": "output",
                "variable": {
                  "name": "ALARM1",
                  "class": "local",
                  "type": {
                    "definition": "base-type",
                    "value": "bool"
                  },
                  "location": "%IX1.0",
                  "initialValue": null,
                  "documentation": "",
                  "debug": false
                }
              }
            ],
            "draggable": true,
            "selectable": true,
            "deletable": true
          }
        },
        {
          "id": "right-rail-rung_main_9fcc2817-3c11-4bda-a316-9d43804b2349",
          "type": "powerRail",
          "position": {
            "x": 493,
            "y": 30
          },
          "height": 40,
          "width": 3,
          "measured": {
            "width": 3,
            "height": 40
          },
          "draggable": false,
          "selectable": false,
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 297,
                  "y": 50
                },
                "relPosition": {
                  "x": 3,
                  "y": 20
                },
                "id": "right-rail",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 20,
                  "left": -3
                },
                "x": 493
              }
            ],
            "inputHandles": [
              {
                "glbPosition": {
                  "x": 297,
                  "y": 50
                },
                "relPosition": {
                  "x": 3,
                  "y": 20
                },
                "id": "right-rail",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 20,
                  "left": -3
                }
              }
            ],
            "outputHandles": [],
            "inputConnector": {
              "glbPosition": {
                "x": 297,
                "y": 50
              },
              "relPosition": {
                "x": 3,
                "y": 20
              },
              "id": "right-rail",
              "position": "left",
              "type": "target",
              "isConnectable": false,
              "style": {
                "top": 20,
                "left": -3
              }
            },
            "numericId": "6931227",
            "variant": "right",
            "variable": {
              "name": ""
            },
            "executionOrder": 0,
            "draggable": false,
            "selectable": false,
            "deletable": false,
            "hasDivergence": false
          }
        },
        {
          "id": "VARIABLE_dc983ce3-f82f-4423-9e36-8a384ad94e31",
          "type": "variable",
          "position": {
            "x": 33,
            "y": 74
          },
          "height": 32,
          "width": 80,
          "measured": {
            "width": 80,
            "height": 32
          },
          "draggable": false,
          "selectable": true,
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 193,
                  "y": 90
                },
                "relPosition": {
                  "x": 80,
                  "y": 16
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source"
              }
            ],
            "inputHandles": [],
            "outputHandles": [
              {
                "glbPosition": {
                  "x": 193,
                  "y": 90
                },
                "relPosition": {
                  "x": 80,
                  "y": 16
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source"
              }
            ],
            "outputConnector": {
              "glbPosition": {
                "x": 193,
                "y": 90
              },
              "relPosition": {
                "x": 80,
                "y": 16
              },
              "id": "output",
              "position": "right",
              "isConnectable": false,
              "type": "source"
            },
            "numericId": "4587164",
            "variable": {
              "name": "ANALOGINPUT1",
              "class": "local",
              "type": {
                "definition": "base-type",
                "value": "uint"
              },
              "location": "%IW0",
              "initialValue": null,
              "documentation": "",
              "debug": false,
              "id": "broken-VARIABLE_dc983ce3-f82f-4423-9e36-8a384ad94e31"
            },
            "executionOrder": 0,
            "variant": "input",
            "block": {
              "id": "BLOCK_27e2d9a5-ddd5-4226-9f8f-340a3f0cbffb",
              "handleId": "IN1",
              "variableType": {
                "name": "IN1",
                "class": "input",
                "type": {
                  "definition": "generic-type",
                  "value": "ANY"
                }
              }
            },
            "draggable": false,
            "selectable": true,
            "deletable": false,
            "wrongVariable": true
          }
        },
        {
          "id": "VARIABLE_1cfec340-3e75-4bed-87af-2cc473ed32df",
          "type": "variable",
          "position": {
            "x": 33,
            "y": 114
          },
          "height": 32,
          "width": 80,
          "measured": {
            "width": 80,
            "height": 32
          },
          "draggable": false,
          "selectable": true,
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 193,
                  "y": 130
                },
                "relPosition": {
                  "x": 80,
                  "y": 16
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source"
              }
            ],
            "inputHandles": [],
            "outputHandles": [
              {
                "glbPosition": {
                  "x": 193,
                  "y": 130
                },
                "relPosition": {
                  "x": 80,
                  "y": 16
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source"
              }
            ],
            "outputConnector": {
              "glbPosition": {
                "x": 193,
                "y": 130
              },
              "relPosition": {
                "x": 80,
                "y": 16
              },
              "id": "output",
              "position": "right",
              "isConnectable": false,
              "type": "source"
            },
            "numericId": "9453174",
            "variable": {
              "name": "ALARMTEMP",
              "class": "local",
              "type": {
                "definition": "base-type",
                "value": "uint"
              },
              "location": "",
              "initialValue": "15000",
              "documentation": "",
              "debug": false,
              "id": "broken-VARIABLE_1cfec340-3e75-4bed-87af-2cc473ed32df"
            },
            "executionOrder": 0,
            "variant": "input",
            "block": {
              "id": "BLOCK_27e2d9a5-ddd5-4226-9f8f-340a3f0cbffb",
              "handleId": "IN2",
              "variableType": {
                "name": "IN2",
                "class": "input",
                "type": {
                  "definition": "generic-type",
                  "value": "ANY"
                }
              }
            },
            "draggable": false,
            "selectable": true,
            "deletable": false,
            "wrongVariable": true
          }
        },
        {
          "id": "VARIABLE_865a3c7d-887b-4e15-8fe7-71bbbe3aa056",
          "type": "variable",
          "position": {
            "x": 263,
            "y": 74
          },
          "height": 32,
          "width": 80,
          "measured": {
            "width": 80,
            "height": 32
          },
          "draggable": false,
          "selectable": true,
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 263,
                  "y": 90
                },
                "relPosition": {
                  "x": 0,
                  "y": 16
                },
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target"
              }
            ],
            "inputHandles": [
              {
                "glbPosition": {
                  "x": 263,
                  "y": 90
                },
                "relPosition": {
                  "x": 0,
                  "y": 16
                },
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target"
              }
            ],
            "outputHandles": [],
            "inputConnector": {
              "glbPosition": {
                "x": 263,
                "y": 90
              },
              "relPosition": {
                "x": 0,
                "y": 16
              },
              "id": "input",
              "position": "left",
              "isConnectable": false,
              "type": "target"
            },
            "numericId": "8490101",
            "variable": {
              "name": "ALARM1",
              "class": "local",
              "type": {
                "definition": "base-type",
                "value": "bool"
              },
              "location": "%IX1.0",
              "initialValue": null,
              "documentation": "",
              "debug": false,
              "id": "broken-VARIABLE_865a3c7d-887b-4e15-8fe7-71bbbe3aa056"
            },
            "executionOrder": 0,
            "variant": "output",
            "block": {
              "id": "BLOCK_27e2d9a5-ddd5-4226-9f8f-340a3f0cbffb",
              "handleId": "OUT",
              "variableType": {
                "name": "OUT",
                "class": "output",
                "type": {
                  "definition": "base-type",
                  "value": "BOOL"
                }
              }
            },
            "draggable": false,
            "selectable": true,
            "deletable": false,
            "wrongVariable": true
          }
        }
      ],
      "edges": [
        {
          "id": "e_left-rail-rung_main_9fcc2817-3c11-4bda-a316-9d43804b2349_BLOCK_27e2d9a5-ddd5-4226-9f8f-340a3f0cbffb__left-rail_EN",
          "source": "left-rail-rung_main_9fcc2817-3c11-4bda-a316-9d43804b2349",
          "sourceHandle": "left-rail",
          "target": "BLOCK_27e2d9a5-ddd5-4226-9f8f-340a3f0cbffb",
          "targetHandle": "EN"
        },
        {
          "id": "e_BLOCK_27e2d9a5-ddd5-4226-9f8f-340a3f0cbffb_right-rail-rung_main_9fcc2817-3c11-4bda-a316-9d43804b2349__ENO_right-rail",
          "source": "BLOCK_27e2d9a5-ddd5-4226-9f8f-340a3f0cbffb",
          "sourceHandle": "ENO",
          "target": "right-rail-rung_main_9fcc2817-3c11-4bda-a316-9d43804b2349",
          "targetHandle": "right-rail"
        },
        {
          "id": "e_VARIABLE_dc983ce3-f82f-4423-9e36-8a384ad94e31_BLOCK_27e2d9a5-ddd5-4226-9f8f-340a3f0cbffb__output_IN1",
          "source": "VARIABLE_dc983ce3-f82f-4423-9e36-8a384ad94e31",
          "sourceHandle": "output",
          "target": "BLOCK_27e2d9a5-ddd5-4226-9f8f-340a3f0cbffb",
          "targetHandle": "IN1"
        },
        {
          "id": "e_VARIABLE_1cfec340-3e75-4bed-87af-2cc473ed32df_BLOCK_27e2d9a5-ddd5-4226-9f8f-340a3f0cbffb__output_IN2",
          "source": "VARIABLE_1cfec340-3e75-4bed-87af-2cc473ed32df",
          "sourceHandle": "output",
          "target": "BLOCK_27e2d9a5-ddd5-4226-9f8f-340a3f0cbffb",
          "targetHandle": "IN2"
        },
        {
          "id": "e_BLOCK_27e2d9a5-ddd5-4226-9f8f-340a3f0cbffb_VARIABLE_865a3c7d-887b-4e15-8fe7-71bbbe3aa056__OUT_input",
          "source": "BLOCK_27e2d9a5-ddd5-4226-9f8f-340a3f0cbffb",
          "sourceHandle": "OUT",
          "target": "VARIABLE_865a3c7d-887b-4e15-8fe7-71bbbe3aa056",
          "targetHandle": "input"
        }
      ]
    },
    {
      "id": "rung_main_597d3bb1-18a4-4a9e-bb36-26ab51433079",
      "comment": "",
      "defaultBounds": [
        300,
        100
      ],
      "reactFlowViewport": [
        622,
        174
      ],
      "nodes": [
        {
          "id": "left-rail-rung_main_597d3bb1-18a4-4a9e-bb36-26ab51433079",
          "type": "powerRail",
          "position": {
            "x": 0,
            "y": 30
          },
          "height": 40,
          "width": 3,
          "measured": {
            "width": 3,
            "height": 40
          },
          "draggable": false,
          "selectable": false,
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 3,
                  "y": 50
                },
                "relPosition": {
                  "x": 3,
                  "y": 20
                },
                "id": "left-rail",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 20,
                  "right": -3
                }
              }
            ],
            "inputHandles": [],
            "outputHandles": [
              {
                "glbPosition": {
                  "x": 3,
                  "y": 50
                },
                "relPosition": {
                  "x": 3,
                  "y": 20
                },
                "id": "left-rail",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 20,
                  "right": -3
                }
              }
            ],
            "outputConnector": {
              "glbPosition": {
                "x": 3,
                "y": 50
              },
              "relPosition": {
                "x": 3,
                "y": 20
              },
              "id": "left-rail",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "style": {
                "top": 20,
                "right": -3
              }
            },
            "numericId": "3765589",
            "variant": "left",
            "variable": {
              "name": ""
            },
            "executionOrder": 0,
            "draggable": false,
            "selectable": false,
            "deletable": false,
            "hasDivergence": false
          }
        },
        {
          "id": "BLOCK_99fdce2d-003c-4756-ae00-a76cfb81e548",
          "type": "block",
          "position": {
            "x": 143,
            "y": 14
          },
          "height": 140,
          "width": 216,
          "measured": {
            "width": 216,
            "height": 140
          },
          "draggable": true,
          "selectable": true,
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 143,
                  "y": 50
                },
                "relPosition": {
                  "x": 0,
                  "y": 36
                },
                "id": "EN",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 36,
                  "left": 0
                }
              },
              {
                "glbPosition": {
                  "x": 359,
                  "y": 50
                },
                "relPosition": {
                  "x": 216,
                  "y": 36
                },
                "id": "ENO",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 36,
                  "right": 0
                }
              },
              {
                "glbPosition": {
                  "x": 359,
                  "y": 90
                },
                "relPosition": {
                  "x": 216,
                  "y": 76
                },
                "id": "TEMP",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 76,
                  "right": 0
                }
              },
              {
                "glbPosition": {
                  "x": 359,
                  "y": 130
                },
                "relPosition": {
                  "x": 216,
                  "y": 116
                },
                "id": "PRES",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 116,
                  "right": 0
                }
              }
            ],
            "inputHandles": [
              {
                "glbPosition": {
                  "x": 143,
                  "y": 50
                },
                "relPosition": {
                  "x": 0,
                  "y": 36
                },
                "id": "EN",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 36,
                  "left": 0
                }
              }
            ],
            "outputHandles": [
              {
                "glbPosition": {
                  "x": 359,
                  "y": 50
                },
                "relPosition": {
                  "x": 216,
                  "y": 36
                },
                "id": "ENO",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 36,
                  "right": 0
                }
              },
              {
                "glbPosition": {
                  "x": 359,
                  "y": 90
                },
                "relPosition": {
                  "x": 216,
                  "y": 76
                },
                "id": "TEMP",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 76,
                  "right": 0
                }
              },
              {
                "glbPosition": {
                  "x": 359,
                  "y": 130
                },
                "relPosition": {
                  "x": 216,
                  "y": 116
                },
                "id": "PRES",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 116,
                  "right": 0
                }
              }
            ],
            "inputConnector": {
              "glbPosition": {
                "x": 143,
                "y": 50
              },
              "relPosition": {
                "x": 0,
                "y": 36
              },
              "id": "EN",
              "position": "left",
              "type": "target",
              "isConnectable": false,
              "style": {
                "top": 36,
                "left": 0
              }
            },
            "outputConnector": {
              "glbPosition": {
                "x": 359,
                "y": 50
              },
              "relPosition": {
                "x": 216,
                "y": 36
              },
              "id": "ENO",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "style": {
                "top": 36,
                "right": 0
              }
            },
            "numericId": "2648088",
            "variant": {
              "language": "cpp",
              "name": "getTemperaturePressure",
              "variables": [
                {
                  "name": "EN",
                  "class": "input",
                  "type": {
                    "definition": "base-type",
                    "value": "BOOL"
                  }
                },
                {
                  "name": "ENO",
                  "class": "output",
                  "type": {
                    "definition": "base-type",
                    "value": "BOOL"
                  }
                },
                {
                  "name": "TEMP",
                  "class": "output",
                  "type": {
                    "value": "REAL",
                    "definition": "base-type"
                  },
                  "location": "",
                  "initialValue": "0",
                  "documentation": "",
                  "debug": false
                },
                {
                  "name": "PRES",
                  "class": "output",
                  "type": {
                    "value": "REAL",
                    "definition": "base-type"
                  },
                  "location": "",
                  "initialValue": "0",
                  "documentation": "",
                  "debug": false
                }
              ],
              "body": {
                "language": "cpp",
                "value": "/* ================================================================\n *  C/C++ FUNCTION BLOCK\n *\n *  ---------------------------------------------------------------\n *  - This function block runs **in sync** with the PLC runtime.\n *  - The `setup()` function is called once when the block initializes.\n *  - The `loop()` function is called at every PLC scan cycle.\n *  - Block input and output variables declared in the variable table\n *    can be accessed directly by name in this C/C++ code.\n *\n *  This block executes as part of the main PLC process and follows\n *  the configured scan time in the Resources. Use it for real-time\n *  control logic, fast I/O operations, or any C-based algorithms.\n * ================================================================ */\n\n#include <stdio.h>\n#include <stdint.h>\n#include <stdbool.h>\n#include <Wire.h>\n#include <SPI.h>\n#include <Adafruit_BMP280.h>\n\nAdafruit_BMP280 bmp; // use I2C interface\nAdafruit_Sensor *bmp_temp = bmp.getTemperatureSensor();\nAdafruit_Sensor *bmp_pressure = bmp.getPressureSensor();\n\n// Called once when the block is initialized\nvoid setup()\n{\n    bmp.begin(0x76, 0x58);\n    /* Default settings from datasheet. */\n    bmp.setSampling(Adafruit_BMP280::MODE_NORMAL,     /* Operating Mode. */\n                    Adafruit_BMP280::SAMPLING_X2,     /* Temp. oversampling */\n                    Adafruit_BMP280::SAMPLING_X16,    /* Pressure oversampling */\n                    Adafruit_BMP280::FILTER_X16,      /* Filtering. */\n                    Adafruit_BMP280::STANDBY_MS_500); /* Standby time. */\n}\n\n// Called at every PLC scan cycle\nvoid loop()\n{\n    sensors_event_t temp_event, pressure_event;\n    bmp_temp->getEvent(&temp_event);\n    bmp_pressure->getEvent(&pressure_event);\n\n    float _TEMP = map(temp_event.temperature, -40.0, 85.0, 0, 65535);\n    float _PRES = map(pressure_event.pressure, 300.0, 1100.0, 0, 65535);\n    TEMP = _TEMP; \n    PRES = _PRES;\n}"
              },
              "documentation": "",
              "type": "function-block"
            },
            "variable": {
              "name": "GETTEMPERATUREPRESSURE0",
              "class": "local",
              "type": {
                "definition": "derived",
                "value": "getTemperaturePressure"
              },
              "location": "",
              "initialValue": null,
              "documentation": "",
              "debug": false
            },
            "executionOrder": 0,
            "executionControl": true,
            "lockExecutionControl": true,
            "connectedVariables": [
              {
                "handleId": "TEMP",
                "type": "output",
                "variable": {
                  "name": "TEMPERATURE",
                  "class": "local",
                  "type": {
                    "definition": "base-type",
                    "value": "uint"
                  },
                  "location": "%MW0",
                  "documentation": "",
                  "debug": false
                }
              },
              {
                "handleId": "PRES",
                "type": "output",
                "variable": {
                  "name": "PRESSURE",
                  "class": "local",
                  "type": {
                    "definition": "base-type",
                    "value": "uint"
                  },
                  "location": "%MW1",
                  "documentation": "",
                  "debug": false
                }
              }
            ],
            "draggable": true,
            "selectable": true,
            "deletable": true
          }
        },
        {
          "id": "right-rail-rung_main_597d3bb1-18a4-4a9e-bb36-26ab51433079",
          "type": "powerRail",
          "position": {
            "x": 619,
            "y": 30
          },
          "height": 40,
          "width": 3,
          "measured": {
            "width": 3,
            "height": 40
          },
          "draggable": false,
          "selectable": false,
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 297,
                  "y": 50
                },
                "relPosition": {
                  "x": 3,
                  "y": 20
                },
                "id": "right-rail",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 20,
                  "left": -3
                },
                "x": 619
              }
            ],
            "inputHandles": [
              {
                "glbPosition": {
                  "x": 297,
                  "y": 50
                },
                "relPosition": {
                  "x": 3,
                  "y": 20
                },
                "id": "right-rail",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 20,
                  "left": -3
                }
              }
            ],
            "outputHandles": [],
            "inputConnector": {
              "glbPosition": {
                "x": 297,
                "y": 50
              },
              "relPosition": {
                "x": 3,
                "y": 20
              },
              "id": "right-rail",
              "position": "left",
              "type": "target",
              "isConnectable": false,
              "style": {
                "top": 20,
                "left": -3
              }
            },
            "numericId": "1543391",
            "variant": "right",
            "variable": {
              "name": ""
            },
            "executionOrder": 0,
            "draggable": false,
            "selectable": false,
            "deletable": false,
            "hasDivergence": false
          }
        },
        {
          "id": "VARIABLE_fdfe21c2-c672-472c-bcfc-c9285c9f3ced",
          "type": "variable",
          "position": {
            "x": 389,
            "y": 74
          },
          "height": 32,
          "width": 80,
          "measured": {
            "width": 80,
            "height": 32
          },
          "draggable": false,
          "selectable": true,
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 389,
                  "y": 90
                },
                "relPosition": {
                  "x": 0,
                  "y": 16
                },
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target"
              }
            ],
            "inputHandles": [
              {
                "glbPosition": {
                  "x": 389,
                  "y": 90
                },
                "relPosition": {
                  "x": 0,
                  "y": 16
                },
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target"
              }
            ],
            "outputHandles": [],
            "inputConnector": {
              "glbPosition": {
                "x": 389,
                "y": 90
              },
              "relPosition": {
                "x": 0,
                "y": 16
              },
              "id": "input",
              "position": "left",
              "isConnectable": false,
              "type": "target"
            },
            "numericId": "2786958",
            "variable": {
              "name": "TEMPERATURE",
              "class": "local",
              "type": {
                "definition": "base-type",
                "value": "real"
              },
              "location": "%MD0",
              "initialValue": null,
              "documentation": "",
              "debug": false,
              "id": "broken-VARIABLE_fdfe21c2-c672-472c-bcfc-c9285c9f3ced"
            },
            "executionOrder": 0,
            "variant": "output",
            "block": {
              "id": "BLOCK_99fdce2d-003c-4756-ae00-a76cfb81e548",
              "handleId": "TEMP",
              "variableType": {
                "name": "TEMP",
                "class": "output",
                "type": {
                  "value": "REAL",
                  "definition": "base-type"
                },
                "location": "",
                "initialValue": "0",
                "documentation": "",
                "debug": false
              }
            },
            "draggable": false,
            "selectable": true,
            "deletable": false,
            "wrongVariable": true
          }
        },
        {
          "id": "VARIABLE_4a321af7-8943-4960-9025-0b235ab8678a",
          "type": "variable",
          "position": {
            "x": 389,
            "y": 114
          },
          "height": 32,
          "width": 80,
          "measured": {
            "width": 80,
            "height": 32
          },
          "draggable": false,
          "selectable": true,
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 389,
                  "y": 130
                },
                "relPosition": {
                  "x": 0,
                  "y": 16
                },
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target"
              }
            ],
            "inputHandles": [
              {
                "glbPosition": {
                  "x": 389,
                  "y": 130
                },
                "relPosition": {
                  "x": 0,
                  "y": 16
                },
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target"
              }
            ],
            "outputHandles": [],
            "inputConnector": {
              "glbPosition": {
                "x": 389,
                "y": 130
              },
              "relPosition": {
                "x": 0,
                "y": 16
              },
              "id": "input",
              "position": "left",
              "isConnectable": false,
              "type": "target"
            },
            "numericId": "898438",
            "variable": {
              "name": "PRESSURE",
              "class": "local",
              "type": {
                "definition": "base-type",
                "value": "real"
              },
              "location": "%MD2",
              "initialValue": null,
              "documentation": "",
              "debug": false,
              "id": "broken-VARIABLE_4a321af7-8943-4960-9025-0b235ab8678a"
            },
            "executionOrder": 0,
            "variant": "output",
            "block": {
              "id": "BLOCK_99fdce2d-003c-4756-ae00-a76cfb81e548",
              "handleId": "PRES",
              "variableType": {
                "name": "PRES",
                "class": "output",
                "type": {
                  "value": "REAL",
                  "definition": "base-type"
                },
                "location": "",
                "initialValue": "0",
                "documentation": "",
                "debug": false
              }
            },
            "draggable": false,
            "selectable": true,
            "deletable": false,
            "wrongVariable": true
          }
        }
      ],
      "edges": [
        {
          "id": "e_left-rail-rung_main_597d3bb1-18a4-4a9e-bb36-26ab51433079_BLOCK_99fdce2d-003c-4756-ae00-a76cfb81e548__left-rail_EN",
          "source": "left-rail-rung_main_597d3bb1-18a4-4a9e-bb36-26ab51433079",
          "sourceHandle": "left-rail",
          "target": "BLOCK_99fdce2d-003c-4756-ae00-a76cfb81e548",
          "targetHandle": "EN"
        },
        {
          "id": "e_BLOCK_99fdce2d-003c-4756-ae00-a76cfb81e548_right-rail-rung_main_597d3bb1-18a4-4a9e-bb36-26ab51433079__ENO_right-rail",
          "source": "BLOCK_99fdce2d-003c-4756-ae00-a76cfb81e548",
          "sourceHandle": "ENO",
          "target": "right-rail-rung_main_597d3bb1-18a4-4a9e-bb36-26ab51433079",
          "targetHandle": "right-rail"
        },
        {
          "id": "e_BLOCK_99fdce2d-003c-4756-ae00-a76cfb81e548_VARIABLE_fdfe21c2-c672-472c-bcfc-c9285c9f3ced__TEMP_input",
          "source": "BLOCK_99fdce2d-003c-4756-ae00-a76cfb81e548",
          "sourceHandle": "TEMP",
          "target": "VARIABLE_fdfe21c2-c672-472c-bcfc-c9285c9f3ced",
          "targetHandle": "input"
        },
        {
          "id": "e_BLOCK_99fdce2d-003c-4756-ae00-a76cfb81e548_VARIABLE_4a321af7-8943-4960-9025-0b235ab8678a__PRES_input",
          "source": "BLOCK_99fdce2d-003c-4756-ae00-a76cfb81e548",
          "sourceHandle": "PRES",
          "target": "VARIABLE_4a321af7-8943-4960-9025-0b235ab8678a",
          "targetHandle": "input"
        }
      ]
    },
    {
      "id": "rung_main_f15c054c-199a-4660-aaa8-ee64c97530df",
      "comment": "",
      "defaultBounds": [
        300,
        100
      ],
      "reactFlowViewport": [
        592,
        1054
      ],
      "nodes": [
        {
          "id": "left-rail-rung_main_67f36d52-8664-4367-863a-8cd20d62fe39",
          "type": "powerRail",
          "position": {
            "x": 0,
            "y": 30
          },
          "height": 40,
          "width": 3,
          "measured": {
            "width": 3,
            "height": 40
          },
          "draggable": false,
          "selectable": false,
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 3,
                  "y": 50
                },
                "relPosition": {
                  "x": 3,
                  "y": 20
                },
                "id": "left-rail",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 20,
                  "right": -3
                }
              }
            ],
            "inputHandles": [],
            "outputHandles": [
              {
                "glbPosition": {
                  "x": 3,
                  "y": 50
                },
                "relPosition": {
                  "x": 3,
                  "y": 20
                },
                "id": "left-rail",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 20,
                  "right": -3
                }
              }
            ],
            "outputConnector": {
              "glbPosition": {
                "x": 3,
                "y": 50
              },
              "relPosition": {
                "x": 3,
                "y": 20
              },
              "id": "left-rail",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "style": {
                "top": 20,
                "right": -3
              }
            },
            "numericId": "9296705",
            "variant": "left",
            "variable": {
              "name": ""
            },
            "executionOrder": 0,
            "draggable": false,
            "selectable": false,
            "deletable": false,
            "hasDivergence": false
          }
        },
        {
          "id": "BLOCK_6319af59-59eb-4db0-8a0f-d546a14466e2",
          "type": "block",
          "position": {
            "x": 143,
            "y": 14
          },
          "height": 1020,
          "width": 186,
          "measured": {
            "width": 186,
            "height": 1020
          },
          "draggable": true,
          "selectable": true,
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 143,
                  "y": 50
                },
                "relPosition": {
                  "x": 0,
                  "y": 36
                },
                "id": "EN",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 36,
                  "left": 0
                }
              },
              {
                "glbPosition": {
                  "x": 143,
                  "y": 90
                },
                "relPosition": {
                  "x": 0,
                  "y": 76
                },
                "id": "DI1",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 76,
                  "left": 0
                }
              },
              {
                "glbPosition": {
                  "x": 143,
                  "y": 130
                },
                "relPosition": {
                  "x": 0,
                  "y": 116
                },
                "id": "DI2",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 116,
                  "left": 0
                }
              },
              {
                "glbPosition": {
                  "x": 143,
                  "y": 170
                },
                "relPosition": {
                  "x": 0,
                  "y": 156
                },
                "id": "DI3",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 156,
                  "left": 0
                }
              },
              {
                "glbPosition": {
                  "x": 143,
                  "y": 210
                },
                "relPosition": {
                  "x": 0,
                  "y": 196
                },
                "id": "DI4",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 196,
                  "left": 0
                }
              },
              {
                "glbPosition": {
                  "x": 143,
                  "y": 250
                },
                "relPosition": {
                  "x": 0,
                  "y": 236
                },
                "id": "DO1",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 236,
                  "left": 0
                }
              },
              {
                "glbPosition": {
                  "x": 143,
                  "y": 290
                },
                "relPosition": {
                  "x": 0,
                  "y": 276
                },
                "id": "DO2",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 276,
                  "left": 0
                }
              },
              {
                "glbPosition": {
                  "x": 143,
                  "y": 330
                },
                "relPosition": {
                  "x": 0,
                  "y": 316
                },
                "id": "DO3",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 316,
                  "left": 0
                }
              },
              {
                "glbPosition": {
                  "x": 143,
                  "y": 370
                },
                "relPosition": {
                  "x": 0,
                  "y": 356
                },
                "id": "DO4",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 356,
                  "left": 0
                }
              },
              {
                "glbPosition": {
                  "x": 143,
                  "y": 410
                },
                "relPosition": {
                  "x": 0,
                  "y": 396
                },
                "id": "AI1",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 396,
                  "left": 0
                }
              },
              {
                "glbPosition": {
                  "x": 143,
                  "y": 450
                },
                "relPosition": {
                  "x": 0,
                  "y": 436
                },
                "id": "AI2",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 436,
                  "left": 0
                }
              },
              {
                "glbPosition": {
                  "x": 143,
                  "y": 490
                },
                "relPosition": {
                  "x": 0,
                  "y": 476
                },
                "id": "AO1",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 476,
                  "left": 0
                }
              },
              {
                "glbPosition": {
                  "x": 143,
                  "y": 530
                },
                "relPosition": {
                  "x": 0,
                  "y": 516
                },
                "id": "AO2",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 516,
                  "left": 0
                }
              },
              {
                "glbPosition": {
                  "x": 143,
                  "y": 570
                },
                "relPosition": {
                  "x": 0,
                  "y": 556
                },
                "id": "EC11_BUTTON",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 556,
                  "left": 0
                }
              },
              {
                "glbPosition": {
                  "x": 143,
                  "y": 610
                },
                "relPosition": {
                  "x": 0,
                  "y": 596
                },
                "id": "EC11_A",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 596,
                  "left": 0
                }
              },
              {
                "glbPosition": {
                  "x": 143,
                  "y": 650
                },
                "relPosition": {
                  "x": 0,
                  "y": 636
                },
                "id": "EC11_B",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 636,
                  "left": 0
                }
              },
              {
                "glbPosition": {
                  "x": 143,
                  "y": 690
                },
                "relPosition": {
                  "x": 0,
                  "y": 676
                },
                "id": "BOOT",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 676,
                  "left": 0
                }
              },
              {
                "glbPosition": {
                  "x": 143,
                  "y": 730
                },
                "relPosition": {
                  "x": 0,
                  "y": 716
                },
                "id": "ALARM1",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 716,
                  "left": 0
                }
              },
              {
                "glbPosition": {
                  "x": 143,
                  "y": 770
                },
                "relPosition": {
                  "x": 0,
                  "y": 756
                },
                "id": "ALARM2",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 756,
                  "left": 0
                }
              },
              {
                "glbPosition": {
                  "x": 143,
                  "y": 810
                },
                "relPosition": {
                  "x": 0,
                  "y": 796
                },
                "id": "ALARM3",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 796,
                  "left": 0
                }
              },
              {
                "glbPosition": {
                  "x": 143,
                  "y": 850
                },
                "relPosition": {
                  "x": 0,
                  "y": 836
                },
                "id": "WARNING1",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 836,
                  "left": 0
                }
              },
              {
                "glbPosition": {
                  "x": 143,
                  "y": 890
                },
                "relPosition": {
                  "x": 0,
                  "y": 876
                },
                "id": "WARNING2",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 876,
                  "left": 0
                }
              },
              {
                "glbPosition": {
                  "x": 143,
                  "y": 930
                },
                "relPosition": {
                  "x": 0,
                  "y": 916
                },
                "id": "WARNING3",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 916,
                  "left": 0
                }
              },
              {
                "glbPosition": {
                  "x": 143,
                  "y": 970
                },
                "relPosition": {
                  "x": 0,
                  "y": 956
                },
                "id": "TEMPERATURE",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 956,
                  "left": 0
                }
              },
              {
                "glbPosition": {
                  "x": 143,
                  "y": 1010
                },
                "relPosition": {
                  "x": 0,
                  "y": 996
                },
                "id": "PRESSURE",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 996,
                  "left": 0
                }
              },
              {
                "glbPosition": {
                  "x": 329,
                  "y": 50
                },
                "relPosition": {
                  "x": 186,
                  "y": 36
                },
                "id": "ENO",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 36,
                  "right": 0
                }
              }
            ],
            "inputHandles": [
              {
                "glbPosition": {
                  "x": 143,
                  "y": 50
                },
                "relPosition": {
                  "x": 0,
                  "y": 36
                },
                "id": "EN",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 36,
                  "left": 0
                }
              },
              {
                "glbPosition": {
                  "x": 143,
                  "y": 90
                },
                "relPosition": {
                  "x": 0,
                  "y": 76
                },
                "id": "DI1",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 76,
                  "left": 0
                }
              },
              {
                "glbPosition": {
                  "x": 143,
                  "y": 130
                },
                "relPosition": {
                  "x": 0,
                  "y": 116
                },
                "id": "DI2",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 116,
                  "left": 0
                }
              },
              {
                "glbPosition": {
                  "x": 143,
                  "y": 170
                },
                "relPosition": {
                  "x": 0,
                  "y": 156
                },
                "id": "DI3",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 156,
                  "left": 0
                }
              },
              {
                "glbPosition": {
                  "x": 143,
                  "y": 210
                },
                "relPosition": {
                  "x": 0,
                  "y": 196
                },
                "id": "DI4",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 196,
                  "left": 0
                }
              },
              {
                "glbPosition": {
                  "x": 143,
                  "y": 250
                },
                "relPosition": {
                  "x": 0,
                  "y": 236
                },
                "id": "DO1",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 236,
                  "left": 0
                }
              },
              {
                "glbPosition": {
                  "x": 143,
                  "y": 290
                },
                "relPosition": {
                  "x": 0,
                  "y": 276
                },
                "id": "DO2",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 276,
                  "left": 0
                }
              },
              {
                "glbPosition": {
                  "x": 143,
                  "y": 330
                },
                "relPosition": {
                  "x": 0,
                  "y": 316
                },
                "id": "DO3",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 316,
                  "left": 0
                }
              },
              {
                "glbPosition": {
                  "x": 143,
                  "y": 370
                },
                "relPosition": {
                  "x": 0,
                  "y": 356
                },
                "id": "DO4",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 356,
                  "left": 0
                }
              },
              {
                "glbPosition": {
                  "x": 143,
                  "y": 410
                },
                "relPosition": {
                  "x": 0,
                  "y": 396
                },
                "id": "AI1",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 396,
                  "left": 0
                }
              },
              {
                "glbPosition": {
                  "x": 143,
                  "y": 450
                },
                "relPosition": {
                  "x": 0,
                  "y": 436
                },
                "id": "AI2",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 436,
                  "left": 0
                }
              },
              {
                "glbPosition": {
                  "x": 143,
                  "y": 490
                },
                "relPosition": {
                  "x": 0,
                  "y": 476
                },
                "id": "AO1",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 476,
                  "left": 0
                }
              },
              {
                "glbPosition": {
                  "x": 143,
                  "y": 530
                },
                "relPosition": {
                  "x": 0,
                  "y": 516
                },
                "id": "AO2",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 516,
                  "left": 0
                }
              },
              {
                "glbPosition": {
                  "x": 143,
                  "y": 570
                },
                "relPosition": {
                  "x": 0,
                  "y": 556
                },
                "id": "EC11_BUTTON",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 556,
                  "left": 0
                }
              },
              {
                "glbPosition": {
                  "x": 143,
                  "y": 610
                },
                "relPosition": {
                  "x": 0,
                  "y": 596
                },
                "id": "EC11_A",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 596,
                  "left": 0
                }
              },
              {
                "glbPosition": {
                  "x": 143,
                  "y": 650
                },
                "relPosition": {
                  "x": 0,
                  "y": 636
                },
                "id": "EC11_B",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 636,
                  "left": 0
                }
              },
              {
                "glbPosition": {
                  "x": 143,
                  "y": 690
                },
                "relPosition": {
                  "x": 0,
                  "y": 676
                },
                "id": "BOOT",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 676,
                  "left": 0
                }
              },
              {
                "glbPosition": {
                  "x": 143,
                  "y": 730
                },
                "relPosition": {
                  "x": 0,
                  "y": 716
                },
                "id": "ALARM1",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 716,
                  "left": 0
                }
              },
              {
                "glbPosition": {
                  "x": 143,
                  "y": 770
                },
                "relPosition": {
                  "x": 0,
                  "y": 756
                },
                "id": "ALARM2",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 756,
                  "left": 0
                }
              },
              {
                "glbPosition": {
                  "x": 143,
                  "y": 810
                },
                "relPosition": {
                  "x": 0,
                  "y": 796
                },
                "id": "ALARM3",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 796,
                  "left": 0
                }
              },
              {
                "glbPosition": {
                  "x": 143,
                  "y": 850
                },
                "relPosition": {
                  "x": 0,
                  "y": 836
                },
                "id": "WARNING1",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 836,
                  "left": 0
                }
              },
              {
                "glbPosition": {
                  "x": 143,
                  "y": 890
                },
                "relPosition": {
                  "x": 0,
                  "y": 876
                },
                "id": "WARNING2",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 876,
                  "left": 0
                }
              },
              {
                "glbPosition": {
                  "x": 143,
                  "y": 930
                },
                "relPosition": {
                  "x": 0,
                  "y": 916
                },
                "id": "WARNING3",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 916,
                  "left": 0
                }
              },
              {
                "glbPosition": {
                  "x": 143,
                  "y": 970
                },
                "relPosition": {
                  "x": 0,
                  "y": 956
                },
                "id": "TEMPERATURE",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 956,
                  "left": 0
                }
              },
              {
                "glbPosition": {
                  "x": 143,
                  "y": 1010
                },
                "relPosition": {
                  "x": 0,
                  "y": 996
                },
                "id": "PRESSURE",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 996,
                  "left": 0
                }
              }
            ],
            "outputHandles": [
              {
                "glbPosition": {
                  "x": 329,
                  "y": 50
                },
                "relPosition": {
                  "x": 186,
                  "y": 36
                },
                "id": "ENO",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 36,
                  "right": 0
                }
              }
            ],
            "inputConnector": {
              "glbPosition": {
                "x": 143,
                "y": 50
              },
              "relPosition": {
                "x": 0,
                "y": 36
              },
              "id": "EN",
              "position": "left",
              "type": "target",
              "isConnectable": false,
              "style": {
                "top": 36,
                "left": 0
              }
            },
            "outputConnector": {
              "glbPosition": {
                "x": 329,
                "y": 50
              },
              "relPosition": {
                "x": 186,
                "y": 36
              },
              "id": "ENO",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "style": {
                "top": 36,
                "right": 0
              }
            },
            "numericId": "3214739",
            "variant": {
              "language": "cpp",
              "name": "HMI",
              "variables": [
                {
                  "name": "EN",
                  "class": "input",
                  "type": {
                    "definition": "base-type",
                    "value": "BOOL"
                  }
                },
                {
                  "name": "ENO",
                  "class": "output",
                  "type": {
                    "definition": "base-type",
                    "value": "BOOL"
                  }
                },
                {
                  "name": "DI1",
                  "class": "input",
                  "type": {
                    "value": "BOOL",
                    "definition": "base-type"
                  },
                  "location": "",
                  "initialValue": null,
                  "documentation": "",
                  "debug": false
                },
                {
                  "name": "DI2",
                  "class": "input",
                  "type": {
                    "value": "BOOL",
                    "definition": "base-type"
                  },
                  "location": "",
                  "initialValue": null,
                  "documentation": "",
                  "debug": false
                },
                {
                  "name": "DI3",
                  "class": "input",
                  "type": {
                    "value": "BOOL",
                    "definition": "base-type"
                  },
                  "location": "",
                  "initialValue": null,
                  "documentation": "",
                  "debug": false
                },
                {
                  "name": "DI4",
                  "class": "input",
                  "type": {
                    "value": "BOOL",
                    "definition": "base-type"
                  },
                  "location": "",
                  "initialValue": null,
                  "documentation": "",
                  "debug": false
                },
                {
                  "name": "DO1",
                  "class": "input",
                  "type": {
                    "value": "BOOL",
                    "definition": "base-type"
                  },
                  "location": "",
                  "initialValue": null,
                  "documentation": "",
                  "debug": false
                },
                {
                  "name": "DO2",
                  "class": "input",
                  "type": {
                    "value": "BOOL",
                    "definition": "base-type"
                  },
                  "location": "",
                  "initialValue": null,
                  "documentation": "",
                  "debug": false
                },
                {
                  "name": "DO3",
                  "class": "input",
                  "type": {
                    "value": "BOOL",
                    "definition": "base-type"
                  },
                  "location": "",
                  "initialValue": null,
                  "documentation": "",
                  "debug": false
                },
                {
                  "name": "DO4",
                  "class": "input",
                  "type": {
                    "value": "BOOL",
                    "definition": "base-type"
                  },
                  "location": "",
                  "initialValue": null,
                  "documentation": "",
                  "debug": false
                },
                {
                  "name": "AI1",
                  "class": "input",
                  "type": {
                    "value": "UINT",
                    "definition": "base-type"
                  },
                  "location": "",
                  "initialValue": null,
                  "documentation": "",
                  "debug": false
                },
                {
                  "name": "AI2",
                  "class": "input",
                  "type": {
                    "value": "UINT",
                    "definition": "base-type"
                  },
                  "location": "",
                  "initialValue": null,
                  "documentation": "",
                  "debug": false
                },
                {
                  "name": "AO1",
                  "class": "input",
                  "type": {
                    "value": "UINT",
                    "definition": "base-type"
                  },
                  "location": "",
                  "initialValue": null,
                  "documentation": "",
                  "debug": false
                },
                {
                  "name": "AO2",
                  "class": "input",
                  "type": {
                    "value": "UINT",
                    "definition": "base-type"
                  },
                  "location": "",
                  "initialValue": null,
                  "documentation": "",
                  "debug": false
                },
                {
                  "name": "EC11_BUTTON",
                  "class": "input",
                  "type": {
                    "value": "BOOL",
                    "definition": "base-type"
                  },
                  "location": "",
                  "initialValue": null,
                  "documentation": "",
                  "debug": false
                },
                {
                  "name": "EC11_A",
                  "class": "input",
                  "type": {
                    "value": "BOOL",
                    "definition": "base-type"
                  },
                  "location": "",
                  "initialValue": null,
                  "documentation": "",
                  "debug": false
                },
                {
                  "name": "EC11_B",
                  "class": "input",
                  "type": {
                    "value": "BOOL",
                    "definition": "base-type"
                  },
                  "location": "",
                  "initialValue": null,
                  "documentation": "",
                  "debug": false
                },
                {
                  "name": "BOOT",
                  "class": "input",
                  "type": {
                    "value": "BOOL",
                    "definition": "base-type"
                  },
                  "location": "",
                  "initialValue": null,
                  "documentation": "",
                  "debug": false
                },
                {
                  "name": "ALARM1",
                  "class": "input",
                  "type": {
                    "value": "BOOL",
                    "definition": "base-type"
                  },
                  "location": "",
                  "initialValue": null,
                  "documentation": "",
                  "debug": false
                },
                {
                  "name": "ALARM2",
                  "class": "input",
                  "type": {
                    "value": "BOOL",
                    "definition": "base-type"
                  },
                  "location": "",
                  "initialValue": null,
                  "documentation": "",
                  "debug": false
                },
                {
                  "name": "ALARM3",
                  "class": "input",
                  "type": {
                    "value": "BOOL",
                    "definition": "base-type"
                  },
                  "location": "",
                  "initialValue": null,
                  "documentation": "",
                  "debug": false
                },
                {
                  "name": "WARNING1",
                  "class": "input",
                  "type": {
                    "value": "BOOL",
                    "definition": "base-type"
                  },
                  "location": "",
                  "initialValue": null,
                  "documentation": "",
                  "debug": false
                },
                {
                  "name": "WARNING2",
                  "class": "input",
                  "type": {
                    "value": "BOOL",
                    "definition": "base-type"
                  },
                  "location": "",
                  "initialValue": null,
                  "documentation": "",
                  "debug": false
                },
                {
                  "name": "WARNING3",
                  "class": "input",
                  "type": {
                    "value": "BOOL",
                    "definition": "base-type"
                  },
                  "location": "",
                  "initialValue": null,
                  "documentation": "",
                  "debug": false
                },
                {
                  "name": "TEMPERATURE",
                  "class": "input",
                  "type": {
                    "value": "REAL",
                    "definition": "base-type"
                  },
                  "location": "",
                  "initialValue": null,
                  "documentation": "",
                  "debug": false
                },
                {
                  "name": "PRESSURE",
                  "class": "input",
                  "type": {
                    "value": "REAL",
                    "definition": "base-type"
                  },
                  "location": "",
                  "initialValue": null,
                  "documentation": "",
                  "debug": false
                }
              ],
              "body": {
                "language": "cpp",
                "value": "/* ================================================================\n *  C/C++ FUNCTION BLOCK\n *\n *  ---------------------------------------------------------------\n *  - This function block runs **in sync** with the PLC runtime.\n *  - The `setup()` function is called once when the block initializes.\n *  - The `loop()` function is called at every PLC scan cycle.\n *  - Block input and output variables declared in the variable table\n *    can be accessed directly by name in this C/C++ code.\n *\n *  This block executes as part of the main PLC process and follows\n *  the configured scan time in the Resources. Use it for real-time\n *  control logic, fast I/O operations, or any C-based algorithms.\n * ================================================================ */\n\n#include <Arduino.h>\n#include <stdio.h>\n#include <stdint.h>\n#include <stdbool.h>\n#include <TFT_eSPI.h>\n#include <WiFi.h>\n#include \"time.h\"\n#include \"esp_system.h\"\n#include <ESP32RotaryEncoder.h>\n#include <Wire.h>\n#include <SPI.h>\n#include <Adafruit_BMP280.h>\n\n// // BMP280\n// Adafruit_BMP280 bmp; // use I2C interface\n// Adafruit_Sensor *bmp_temp = bmp.getTemperatureSensor();\n// Adafruit_Sensor *bmp_pressure = bmp.getPressureSensor();\n\n// Rotary Encoder Setup\nRotaryEncoder rotaryEncoder(14, 13);\n\n// Reset Reason\nString resetReason;\n\n\n// Wifi Network Credentials\nconst char* ssid = \"NOKIA-B0FD\";\nconst char* password = \"HTYmj4CjxD\";\nIPAddress localIP;\n\n// Time Server Settings\nconst char* ntpServer = \"pool.ntp.org\";\n// Offset from GMT in seconds (e.g., -18000 for GMT-5, 3600 for GMT+1)\nconst long  gmtOffset_sec = -28800; \n// Daylight saving time offset in seconds (e.g., 3600 if applicable, 0 otherwise)\nconst int   daylightOffset_sec = 3600; \n\nchar dateString[14];\nchar timeString[9];\nString macAddress;\n\nstruct tm timeinfo;\nbool timeconfig = false;\n\n\nTFT_eSPI tft = TFT_eSPI();\nTFT_eSprite sprite = TFT_eSprite(&tft);  \n\n\n// ---------------------------------------------------------------------------\n\nint currentPage = 0;\nbool lastButton = false;\n\nunsigned long startMillis = 0;\nunsigned long lastRefresh = 0;\n\n// Previous state tracking\nbool prevDI1 = false, prevDI2 = false, prevDI3 = false, prevDI4 = false;\nbool prevDO1 = false, prevDO2 = false, prevDO3 = false, prevDO4 = false;\n\nbool prevALARM1 = false, prevALARM2 = false, prevALARM3 = false, prevAnyALARM = false;\nbool prevWARNING1 = false, prevWARNING2 = false, prevWARNING3 = false, prevAnyWARNING = false;\nbool prevManualMode = false;\n\nint prevAI1 = -1;\nint prevAI2 = -1;\nint prevAO1 = -1;\nint prevAO2 = -1;\n\nint prevPage = -1;\n\nunsigned long prevSeconds = 0;\n\n// ---------------- GRAPH DATA ----------------\n#define GRAPH_POINTS 19\nfloat AI1_history[GRAPH_POINTS];\nfloat AI2_history[GRAPH_POINTS];\nfloat AO1_history[GRAPH_POINTS];\nfloat AO2_history[GRAPH_POINTS];\nint graphIndex = 0;\n\n//----------------- ALARM VARIABLES -----------\nbool anyALARM = false;\nbool anyWARNING = false;\nbool ManualMode = false;\n\nint activeALARMs = 0;\nint activeWARNINGs = 0;\n\n// ================= EVENT LOG STORAGE =================\n#define EVENT_LOG_SIZE 14\n\nString eventLog[EVENT_LOG_SIZE];\nunsigned long eventTime[EVENT_LOG_SIZE];\n\nint eventIndex = 0;\nbool eventLogUpdate = true;   // forces redraw when new event added\n\nvoid setup()\n{\n  WiFi.begin(ssid, password);\n\n  rotaryEncoder.setEncoderType( EncoderType::HAS_PULLUP );\n  rotaryEncoder.setBoundaries( 0, 5, true );\n  rotaryEncoder.begin();\n  rotaryEncoder.setEncoderValue(currentPage);\n\n  // bmp.begin(0x76, 0x58);\n  //   /* Default settings from datasheet. */\n  //   bmp.setSampling(Adafruit_BMP280::MODE_NORMAL,     /* Operating Mode. */\n  //                   Adafruit_BMP280::SAMPLING_X2,     /* Temp. oversampling */\n  //                   Adafruit_BMP280::SAMPLING_X16,    /* Pressure oversampling */\n  //                   Adafruit_BMP280::FILTER_X16,      /* Filtering. */\n  //                   Adafruit_BMP280::STANDBY_MS_500); /* Standby time. */\n\n\n  tft.init();\n  tft.setRotation(0);\n  tft.fillScreen(TFT_BLACK);\n\n  tft.setTextFont(2);\n  tft.setTextSize(1);\n\n  sprite.setColorDepth(8);\n  sprite.setTextFont(2);\n  sprite.setTextSize(1);\n\n  if(sprite.createSprite(240, 160) == nullptr){\n    //Sprite Failed\n    tft.setCursor(120, 120);\n    tft.setTextColor(TFT_RED, TFT_BLACK);\n    tft.print(\"SPRITE FAILED\");\n  }\n\n  startMillis = millis();\n\n  esp_reset_reason_t reason = esp_reset_reason();\n\n  switch (reason) {\n    case 1:  resetReason=\"POWERON_RESET\"; break;          /**<1,  Vbat power on reset*/\n    case 3:  resetReason=\"SOFTWARE_RESET\"; break;               /**<3,  Software reset digital core*/\n    case 4:  resetReason=\"WATCHDOG_RESET\"; break;             /**<4,  Legacy watch dog reset digital core*/\n    case 5:  resetReason=\"DEEPSLEEP_RESET\"; break;        /**<5,  Deep Sleep reset digital core*/\n    case 6:  resetReason=\"SDIO_RESET\"; break;             /**<6,  Reset by SLC module, reset digital core*/\n    case 7:  resetReason=\"TG0_WATCHDOG_RESET\"; break;       /**<7,  Timer Group0 Watch dog reset digital core*/\n    case 8:  resetReason=\"TG1_WATCHDOG_RESET\"; break;       /**<8,  Timer Group1 Watch dog reset digital core*/\n    case 9:  resetReason=\"RTC_WATCHDOG_RESET\"; break;       /**<9,  RTC Watch dog Reset digital core*/\n    case 10: resetReason=\"INTRUSION_RESET\"; break;        /**<10, Instrusion tested to reset CPU*/\n    case 11: resetReason=\"TG_CPU_RESET\"; break;        /**<11, Time Group reset CPU*/\n    case 12: resetReason=\"SW_CPU_RESET\"; break;           /**<12, Software reset CPU*/\n    case 13: resetReason=\"RTC_WATCHDOG_CPU_RESET\"; break;       /**<13, RTC Watch dog Reset CPU*/\n    case 14: resetReason=\"EXT_CPU_RESET\"; break;          /**<14, for APP CPU, reset by PRO CPU*/\n    case 15: resetReason=\"BROWNOUT_RESET\"; break; /**<15, Reset when the vdd voltage is not stable*/\n    case 16: resetReason=\"RTC_WATCHDOG_RTC_RESET\"; break;       /**<16, RTC Watch dog reset digital core and rtc module*/\n    default: resetReason=\"NO_MEAN\";\n  }\n}\n\nvoid loop()\n{\n  //Configure time first time wifi is connected\n  if (!timeconfig && WiFi.status() == WL_CONNECTED) \n  {\n      configTime(gmtOffset_sec, daylightOffset_sec, ntpServer);\n      timeconfig = true;\n      localIP = WiFi.localIP();\n      macAddress = WiFi.macAddress();\n  }\n\n  //-----------------------EC11 Page Navigation Logic-----------------------\n  \n  currentPage = rotaryEncoder.getEncoderValue();\n\n  if (lastButton && !EC11_BUTTON)\n  {\n    //Button pressed\n    //Do something here\n    EC11_BUTTON = EC11_BUTTON;\n    \n  }\n  \n  lastButton = EC11_BUTTON;\n  \n\n  // --------------------- Calculate uptime DDD:HH:MM:SS ---------------------\n  unsigned long uptimeSeconds = (millis() - startMillis) / 1000;\n\n  unsigned long days = uptimeSeconds / 86400;\n  unsigned long hours = (uptimeSeconds % 86400) / 3600;\n  unsigned long minutes = (uptimeSeconds % 3600) / 60;\n  unsigned long seconds = uptimeSeconds % 60;\n\n  // --------------------- ALARM/WARNING summary -----------------------------\n  activeALARMs = 0;\n  // ALARM1 = DI1; //E Stop\n  // ALARM2 = AI1 > 50000; //Critical Temperature\n  // ALARM3 = false;\n  prevAnyALARM = anyALARM;\n  anyALARM = (ALARM1 || ALARM2 || ALARM3);\n  if (ALARM1) activeALARMs++;\n  if (ALARM2) activeALARMs++;\n  if (ALARM3) activeALARMs++;\n\n  activeWARNINGs = 0;\n  // WARNING1 = AI1 > 30000; //High Temperature\n  // WARNING2 = false;\n  // WARNING3 = false;\n  prevAnyWARNING = anyWARNING;\n  anyWARNING = (WARNING1 || WARNING2 || WARNING3);\n  if (WARNING1) activeWARNINGs++;\n  if (WARNING2) activeWARNINGs++;\n  if (WARNING3) activeWARNINGs++;\n\n  // -------------------------Event Log Setup--------------------------------------\n  // -------- ALARM Events --------\n  if (ALARM1 != prevALARM1)\n  {\n    eventLog[eventIndex] = ALARM1 ? \"ALRM1 ACTV             \" : \"ALRM1 CLR              \";\n    eventTime[eventIndex] = millis();\n    eventIndex = (eventIndex + 1) % EVENT_LOG_SIZE;\n    eventLogUpdate = true;\n    prevALARM1 = ALARM1;\n  }\n\n  if (ALARM2 != prevALARM2)\n  {\n    eventLog[eventIndex] = ALARM2 ? \"ALRM2 ACTV             \" : \"ALRM2 CLR              \";\n    eventTime[eventIndex] = millis();\n    eventIndex = (eventIndex + 1) % EVENT_LOG_SIZE;\n    eventLogUpdate = true;\n    prevALARM2 = ALARM2;\n  }\n\n  if (ALARM3 != prevALARM3)\n  {\n    eventLog[eventIndex] = ALARM3 ? \"ALRM3 ACTV             \" : \"ALRM3 CLR              \";\n    eventTime[eventIndex] = millis();\n    eventTime[eventIndex] = millis();\n    eventIndex = (eventIndex + 1) % EVENT_LOG_SIZE;\n    eventLogUpdate = true;\n    prevALARM3 = ALARM3;\n  }\n\n  // -------- WARNING Events --------\n  if (WARNING1 != prevWARNING1)\n  {\n    eventLog[eventIndex] = WARNING1 ? \"WARN1 ACTV             \" : \"WARN1 CLR              \";\n    eventTime[eventIndex] = millis();\n    eventIndex = (eventIndex + 1) % EVENT_LOG_SIZE;\n    eventLogUpdate = true;\n    prevWARNING1 = WARNING1;\n  }\n\n  if (WARNING2 != prevWARNING2)\n  {\n    eventLog[eventIndex] = WARNING2 ? \"WARN2 ACTV             \" : \"WARN2 CLR              \";\n    eventTime[eventIndex] = millis();\n    eventIndex = (eventIndex + 1) % EVENT_LOG_SIZE;\n    eventLogUpdate = true;\n    prevWARNING2 = WARNING2;\n  }\n\n  if (WARNING3 != prevWARNING3)\n  {\n    eventLog[eventIndex] = WARNING3 ? \"WARN3 ACTV             \" : \"WARN3 CLR              \";\n    eventTime[eventIndex] = millis();\n    eventIndex = (eventIndex + 1) % EVENT_LOG_SIZE;\n    eventLogUpdate = true;\n    prevWARNING3 = WARNING3;\n  }\n\n  // -------- Overall System Events --------\n  bool showSystemEvents = false;\n  if (showSystemEvents && anyALARM != prevAnyALARM)\n  {\n    eventLog[eventIndex] = anyALARM ? \"SYS: FAULT STATE       \" : \"SYS: FAULT CLR         \";\n    eventTime[eventIndex] = millis();\n    eventIndex = (eventIndex + 1) % EVENT_LOG_SIZE;\n    eventLogUpdate = true;\n    prevAnyALARM = anyALARM;\n  }\n\n  if (showSystemEvents && anyWARNING != prevAnyWARNING)\n  {\n    eventLog[eventIndex] = anyWARNING ? \"SYS: WARN STATE        \" : \"SYS: WARN CLR          \";\n    eventTime[eventIndex] = millis();\n    eventIndex = (eventIndex + 1) % EVENT_LOG_SIZE;\n    eventLogUpdate = true;\n    prevAnyWARNING = anyWARNING;\n  }\n\n  // Refresh throttle\n  if (millis() - lastRefresh < 100) return;\n  lastRefresh = millis();\n\n  // --------------------- Redraw full page if page changed ---------------------\n  if (currentPage != prevPage)\n  {\n    tft.fillScreen(TFT_BLACK);\n    prevPage = currentPage;\n\n    // Force update redraw\n    prevDI1 = !DI1; prevDI2 = !DI2; prevDI3 = !DI3; prevDI4 = !DI4;\n    prevDO1 = !DO1; prevDO2 = !DO2; prevDO3 = !DO3; prevDO4 = !DO4;\n\n    prevAnyALARM = !anyALARM;\n    prevAnyWARNING = !anyWARNING;\n    eventLogUpdate = true;\n\n    prevAI1 = AI1 - 1;\n    prevAI2 = AI2 - 1;\n    prevAO1 = AO1 - 1;\n    prevAO2 = AO2 - 1;\n\n    prevSeconds = uptimeSeconds - 1;\n  }\n\n  // --------------------- HEADER BAR ---------------------\n  if (anyALARM != prevAnyALARM || anyWARNING != prevAnyWARNING || uptimeSeconds != prevSeconds)\n  {\n    prevSeconds = uptimeSeconds;\n\n    tft.fillRect(0, 0, 240, 28, TFT_DARKGREY);\n\n    tft.setTextColor(TFT_WHITE, TFT_DARKGREY);\n    tft.setCursor(6, 8);\n\n    switch(currentPage)\n    {\n      case 0: tft.print(\"OVERVIEW\"); break;\n      case 1: tft.print(\"I/O MONITOR\"); break;\n      case 2: tft.print(\"ALARMS/WARNINGS\"); break;\n      case 3: tft.print(\"SYSTEM\"); break;\n      case 4: tft.print(\"ANALOG I/O GRAPH\"); break;\n      case 5: tft.print(\"EVENT LOG\"); break;\n    }\n\n    if (ManualMode)\n    {\n      tft.fillCircle(200, 14, 6, TFT_BLUE);\n      tft.setTextColor(TFT_WHITE, TFT_DARKGREY);\n      tft.setCursor(212, 8);\n      tft.print(\"MAN\");\n    }\n    else if (anyALARM)\n    {\n      tft.fillCircle(200, 14, 6, TFT_RED);\n      tft.setTextColor(TFT_WHITE, TFT_DARKGREY);\n      tft.setCursor(212, 8);\n      tft.print(\"FLT\");\n    }\n    else if (anyWARNING)\n    {\n      tft.fillCircle(200, 14, 6, TFT_YELLOW);\n      tft.setTextColor(TFT_WHITE, TFT_DARKGREY);\n      tft.setCursor(212, 8);\n      tft.print(\"WRN\");\n    }\n    else\n    {\n      tft.fillCircle(200, 14, 6, TFT_GREEN);\n      tft.setTextColor(TFT_WHITE, TFT_DARKGREY);\n      tft.setCursor(212, 8);\n      tft.print(\"RUN\");\n    }\n  }\n\n  // =======================================================================\n  // PAGE 0: OVERVIEW (Circle indicators)\n  // =======================================================================\n  if (currentPage == 0)\n  {\n    // Uptime line\n    tft.setTextColor(TFT_WHITE, TFT_BLACK);\n    tft.setCursor(10, 35);\n    tft.print(\"UPTIME: \");\n\n    char uptimeStr[25];\n    sprintf(uptimeStr, \"%03lu:%02lu:%02lu:%02lu\", days, hours, minutes, seconds);\n\n    tft.setTextColor(TFT_CYAN, TFT_BLACK);\n    tft.setCursor(85, 35);\n    tft.print(uptimeStr);\n\n    // Section titles\n    tft.setTextColor(TFT_YELLOW, TFT_BLACK);\n    tft.setCursor(20, 60); tft.print(\"INPUTS\");\n    tft.setCursor(150, 60); tft.print(\"OUTPUTS\");\n\n    // Labels\n    tft.setTextColor(TFT_WHITE, TFT_BLACK);\n    tft.setCursor(20, 85);  tft.print(\"I1\");\n    tft.setCursor(20, 110); tft.print(\"I2\");\n    tft.setCursor(20, 135); tft.print(\"I3\");\n    tft.setCursor(20, 160); tft.print(\"I4\");\n\n    tft.setCursor(150, 85);  tft.print(\"Q1\");\n    tft.setCursor(150, 110); tft.print(\"Q2\");\n    tft.setCursor(150, 135); tft.print(\"Q3\");\n    tft.setCursor(150, 160); tft.print(\"Q4\");\n\n    // Input circles\n    if (prevDI1 != DI1) { tft.fillCircle(60, 90, 7, DI1 ? TFT_GREEN : TFT_DARKGREY); prevDI1 = DI1; }\n    if (prevDI2 != DI2) { tft.fillCircle(60, 115, 7, DI2 ? TFT_GREEN : TFT_DARKGREY); prevDI2 = DI2; }\n    if (prevDI3 != DI3) { tft.fillCircle(60, 140, 7, DI3 ? TFT_GREEN : TFT_DARKGREY); prevDI3 = DI3; }\n    if (prevDI4 != DI4) { tft.fillCircle(60, 165, 7, DI4 ? TFT_GREEN : TFT_DARKGREY); prevDI4 = DI4; }\n\n    // Output circles\n    if (prevDO1 != DO1) { tft.fillCircle(190, 90, 7, DO1 ? TFT_GREEN : TFT_DARKGREY); prevDO1 = DO1; }\n    if (prevDO2 != DO2) { tft.fillCircle(190, 115, 7, DO2 ? TFT_GREEN : TFT_DARKGREY); prevDO2 = DO2; }\n    if (prevDO3 != DO3) { tft.fillCircle(190, 140, 7, DO3 ? TFT_GREEN : TFT_DARKGREY); prevDO3 = DO3; }\n    if (prevDO4 != DO4) { tft.fillCircle(190, 165, 7, DO4 ? TFT_GREEN : TFT_DARKGREY); prevDO4 = DO4; }\n\n    // ALARM/WARNING summary box\n    tft.drawRect(10, 190, 220, 40, TFT_DARKGREY);\n    tft.setTextColor(TFT_WHITE, TFT_BLACK);\n    tft.setCursor(30, 200);\n    tft.print(\"ALRM: \");\n    tft.setTextColor(anyALARM ? TFT_RED : TFT_GREEN, TFT_BLACK);\n    tft.setCursor(80, 200);\n    tft.print(activeALARMs);\n\n    tft.setTextColor(TFT_WHITE, TFT_BLACK);\n    tft.setCursor(140, 200);\n    tft.print(\"WARN: \");\n    tft.setTextColor(anyWARNING ? TFT_YELLOW : TFT_GREEN, TFT_BLACK);\n    tft.setCursor(190, 200);\n    tft.print(activeWARNINGs);\n\n\n    // //TEST BMP280\n    // sensors_event_t temp_event, pressure_event;\n    // bmp_temp->getEvent(&temp_event);\n    // bmp_pressure->getEvent(&pressure_event);\n\n    // tft.setTextColor(TFT_WHITE, TFT_BLACK);\n    // tft.setCursor(30, 240);\n    // tft.print(\"TEMP: \");\n    // tft.setCursor(80, 240);\n    // tft.print(temp_event.temperature);\n\n  }\n\n  // =======================================================================\n  // PAGE 1: I/O MONITOR (Inputs left, Outputs right)\n  // =======================================================================\n  if (currentPage == 1)\n  {\n    // Titles\n    tft.setTextColor(TFT_YELLOW, TFT_BLACK);\n    tft.setCursor(20, 40); tft.print(\"INPUTS\");\n    tft.setCursor(145, 40); tft.print(\"OUTPUTS\");\n\n    // Input labels\n    tft.setTextColor(TFT_WHITE, TFT_BLACK);\n    tft.setCursor(20, 65);  tft.print(\"I1:\");\n    tft.setCursor(20, 90);  tft.print(\"I2:\");\n    tft.setCursor(20, 115); tft.print(\"I3:\");\n    tft.setCursor(20, 140); tft.print(\"I4:\");\n\n    // Output labels\n    tft.setCursor(145, 65);  tft.print(\"Q1:\");\n    tft.setCursor(145, 90);  tft.print(\"Q2:\");\n    tft.setCursor(145, 115); tft.print(\"Q3:\");\n    tft.setCursor(145, 140); tft.print(\"Q4:\");\n\n    // Inputs circles\n    if (prevDI1 != DI1) { tft.fillCircle(60, 72, 6, DI1 ? TFT_GREEN : TFT_DARKGREY); prevDI1 = DI1; }\n    if (prevDI2 != DI2) { tft.fillCircle(60, 97, 6, DI2 ? TFT_GREEN : TFT_DARKGREY); prevDI2 = DI2; }\n    if (prevDI3 != DI3) { tft.fillCircle(60, 122, 6, DI3 ? TFT_GREEN : TFT_DARKGREY); prevDI3 = DI3; }\n    if (prevDI4 != DI4) { tft.fillCircle(60, 147, 6, DI4 ? TFT_GREEN : TFT_DARKGREY); prevDI4 = DI4; }\n\n    // Outputs circles\n    if (prevDO1 != DO1) { tft.fillCircle(190, 72, 6, DO1 ? TFT_GREEN : TFT_DARKGREY); prevDO1 = DO1; }\n    if (prevDO2 != DO2) { tft.fillCircle(190, 97, 6, DO2 ? TFT_GREEN : TFT_DARKGREY); prevDO2 = DO2; }\n    if (prevDO3 != DO3) { tft.fillCircle(190, 122, 6, DO3 ? TFT_GREEN : TFT_DARKGREY); prevDO3 = DO3; }\n    if (prevDO4 != DO4) { tft.fillCircle(190, 147, 6, DO4 ? TFT_GREEN : TFT_DARKGREY); prevDO4 = DO4; }\n\n    // Analog Inputs & AO1 at bottom\n    if (prevAI1 != AI1 || prevAI2 != AI2 || prevAO1 != AO1 || prevAO2 != AO2)\n    {\n      prevAI1 = AI1; prevAI2 = AI2; prevAO1 = AO1; prevAO2 = AO2;\n\n      float vai1 = (AI1 / 65535.0) * 3.3;\n      float vai2 = (AI2 / 65535.0) * 3.3;\n      float vao1 = (AO1 / 65535.0) * 3.3;\n      float vao2 = (AO2 / 65535.0) * 3.3;\n\n      char buf[30];\n      \n      //tft.fillRect(10, 170, 220, 50, TFT_BLACK); \n\n      tft.setTextColor(TFT_CYAN, TFT_BLACK); \n      tft.setCursor(10, 170); sprintf(buf, \"AI1: %.2f V\", vai1); tft.print(buf);\n      tft.setCursor(10, 190); sprintf(buf, \"AI2: %.2f V\", vai2); tft.print(buf);\n      tft.setCursor(120, 170); sprintf(buf, \"AO1: %.2f V\", vao1); tft.print(buf);\n      tft.setCursor(120, 190); sprintf(buf, \"AO2: %.2f V\", vao2); tft.print(buf);\n    }\n  }\n\n  // =======================================================================\n  // PAGE 2: ALARMS\n  // =======================================================================\n  if (currentPage == 2)\n  {\n    // Column Headers\n    tft.setTextColor(TFT_WHITE, TFT_BLACK);\n    tft.setCursor(10, 40);\n    tft.print(\"ALARMS\");\n\n    tft.setTextColor(TFT_WHITE, TFT_BLACK);\n    tft.setCursor(130, 40);\n    tft.print(\"WARNINGS\");\n\n    // Counts\n    tft.setTextColor(TFT_WHITE, TFT_BLACK);\n    tft.setCursor(10, 60);\n    tft.print(\"Active: \");\n    tft.setTextColor(anyALARM ? TFT_RED : TFT_WHITE, TFT_BLACK);\n    tft.print(activeALARMs);\n\n    tft.setTextColor(TFT_WHITE, TFT_BLACK);\n    tft.setCursor(130, 60);\n    tft.print(\"Active: \");\n    tft.setTextColor(anyWARNING ? TFT_YELLOW : TFT_WHITE, TFT_BLACK);\n    tft.print(activeWARNINGs);\n\n    // Divider line\n    tft.drawLine(120, 40, 120, 180, TFT_DARKGREY);\n\n    // -----------------------------\n    // ALARMS LEFT SIDE\n    // -----------------------------\n    int yA1 = 90;\n    int yA2 = 115;\n    int yA3 = 140;\n\n\n    // ALARM 1\n    tft.setCursor(10, yA1);\n    tft.setTextColor(ALARM1 ? TFT_RED : TFT_WHITE, TFT_BLACK);\n    tft.print(\"CRIT TEMP\");\n\n    // Should change the code here to follow the same format as the other circles which only update when theres a change\n    //if (prevDI1 != DI1) { tft.fillCircle(60, 90, 7, DI1 ? TFT_GREEN : TFT_DARKGREY); prevDI1 = DI1; }\n\n    if (ALARM1)\n    {\n      tft.fillCircle(105, yA1 + 7, 5, TFT_RED);\n    }\n    else\n    {\n      tft.fillCircle(105, yA1 + 7, 5, TFT_DARKGREY);\n    }\n\n    // ALARM 2\n    tft.setCursor(10, yA2);\n    tft.setTextColor(ALARM2 ? TFT_RED : TFT_WHITE, TFT_BLACK);\n    tft.print(\"BLANK\");\n\n    if (ALARM2)\n    {\n      tft.fillCircle(105, yA2 + 7, 5, TFT_RED);\n    }\n    else\n    {\n      tft.fillCircle(105, yA2 + 7, 5, TFT_DARKGREY);\n    }\n\n    // ALARM 3\n    tft.setCursor(10, yA3);\n    tft.setTextColor(ALARM3 ? TFT_RED : TFT_WHITE, TFT_BLACK);\n    tft.print(\"BLANK\");\n\n    if (ALARM3)\n    {\n      tft.fillCircle(105, yA3 + 7, 5, TFT_RED);\n    }\n    else\n    {\n      tft.fillCircle(105, yA3 + 7, 5, TFT_DARKGREY);\n    }\n\n    // -----------------------------\n    // WARNINGS RIGHT SIDE\n    // -----------------------------\n    int yW1 = 90;\n    int yW2 = 115;\n    int yW3 = 140;\n\n    // WARNING 1\n    tft.setCursor(130, yW1);\n    tft.setTextColor(WARNING1 ? TFT_YELLOW : TFT_WHITE, TFT_BLACK);\n    tft.print(\"HIGH TEMP\");\n\n    if (WARNING1)\n    {\n      tft.fillCircle(225, yW1 + 7, 5, TFT_YELLOW);\n    }\n    else\n    {\n      tft.fillCircle(225, yW1 + 7, 5, TFT_DARKGREY);\n    }\n\n    // WARNING 2\n    tft.setCursor(130, yW2);\n    tft.setTextColor(WARNING2 ? TFT_YELLOW : TFT_WHITE, TFT_BLACK);\n    tft.print(\"BLANK\");\n\n    if (WARNING2)\n    {\n      tft.fillCircle(225, yW2 + 7, 5, TFT_YELLOW);\n    }\n    else\n    {\n      tft.fillCircle(225, yW2 + 7, 5, TFT_DARKGREY);\n    }\n\n    // WARNING 3\n    tft.setCursor(130, yW3);\n    tft.setTextColor(WARNING3 ? TFT_YELLOW : TFT_WHITE, TFT_BLACK);\n    tft.print(\"BLANK\");\n\n    if (WARNING3)\n    {\n      tft.fillCircle(225, yW3 + 7, 5, TFT_YELLOW);\n    }\n    else\n    {\n      tft.fillCircle(225, yW3 + 7, 5, TFT_DARKGREY);\n    }\n\n    // Footer status line\n    tft.setTextColor(TFT_WHITE, TFT_BLACK);\n    tft.setCursor(30, 205);\n    tft.print(\"SYSTEM STATE: \");\n\n    if (anyALARM){\n      tft.setTextColor(TFT_RED, TFT_BLACK);\n      tft.print(\" FAULT   \");\n    }\n    else if (anyWARNING){\n      tft.setTextColor(TFT_YELLOW, TFT_BLACK);\n      tft.print(\" WARNING \");\n    }\n    else{\n      tft.setTextColor(TFT_GREEN, TFT_BLACK);\n      tft.print(\" NORMAL  \");\n    }\n     \n  }\n\n  // =======================================================================\n  // PAGE 3: SYSTEM \n  // =======================================================================\n  if (currentPage == 3)\n  {\n    //DEVICE INFO\n    tft.setTextColor(TFT_WHITE, TFT_BLACK); tft.setCursor(10, 40); tft.print(\"DEVICE:\");\n    tft.setTextColor(TFT_WHITE, TFT_BLACK); tft.setCursor(80, 40); tft.print(\"ESP32 PLC-01\");\n\n\n    //UPTIME\n    tft.setTextColor(TFT_WHITE, TFT_BLACK); tft.setCursor(10, 60); tft.print(\"UPTIME:\");\n    char uptimeStr2[25]; sprintf(uptimeStr2, \"%03lu:%02lu:%02lu:%02lu\", days,hours,minutes,seconds);\n    tft.setTextColor(TFT_CYAN, TFT_BLACK); tft.setCursor(80, 60); tft.print(uptimeStr2);\n\n    //ACTUAL TIME\n    tft.setTextColor(TFT_WHITE, TFT_BLACK); tft.setCursor(10, 80); tft.print(\"DATE:\");\n    tft.setTextColor(TFT_WHITE, TFT_BLACK); tft.setCursor(10, 100); tft.print(\"TIME:\");\n    if(timeconfig)\n    {\n      if (getLocalTime(&timeinfo)) \n      {\n        strftime(dateString, sizeof(dateString), \"%b %d, %Y\", &timeinfo);\n        strftime(timeString, sizeof(timeString), \"%H:%M:%S\", &timeinfo);\n        tft.setTextColor(TFT_CYAN, TFT_BLACK); tft.setCursor(80, 80); tft.print(dateString);\n        tft.setTextColor(TFT_CYAN, TFT_BLACK); tft.setCursor(80, 100); tft.print(timeString);\n      }\n    }\n    \n    //Reset reason\n    tft.setTextColor(TFT_WHITE, TFT_BLACK); tft.setCursor(10, 120); tft.print(\"LAST RST:\");\n    tft.setTextColor(TFT_WHITE, TFT_BLACK); tft.setCursor(80, 120); tft.print(resetReason);\n    \n    //WIFI\n    tft.setTextColor(TFT_WHITE, TFT_BLACK); tft.setCursor(10, 180); tft.print(\"WIFI:\");\n    tft.setTextColor(TFT_WHITE, TFT_BLACK); tft.setCursor(50, 180);\n    switch(WiFi.status())\n    {\n      case 0: tft.setTextColor(TFT_YELLOW, TFT_BLACK); tft.print(\"Idle                     \"); break;\n      case 1: tft.setTextColor(TFT_RED, TFT_BLACK); tft.print(\"SSID Not Found           \"); break;\n      case 2: tft.setTextColor(TFT_YELLOW, TFT_BLACK); tft.print(\"Scan Complete            \"); break;\n      case 3: tft.setTextColor(TFT_GREEN, TFT_BLACK); tft.print(\"Connected                \"); break;\n      case 4: tft.setTextColor(TFT_RED, TFT_BLACK); tft.print(\"Failed to Connect        \"); break;\n      case 5: tft.setTextColor(TFT_RED, TFT_BLACK); tft.print(\"Connection Lost          \"); break;\n      case 6: tft.setTextColor(TFT_RED, TFT_BLACK); tft.print(\"Disconnected             \"); break;\n      case 255: tft.setTextColor(TFT_YELLOW, TFT_BLACK); tft.print(\"No WiFi Module Detected  \"); break;\n    }\n    tft.setTextColor(TFT_WHITE, TFT_BLACK); tft.setCursor(10, 200); tft.print(\"IP:\"); tft.setCursor(50, 200); tft.print(localIP.toString());\n    tft.setTextColor(TFT_WHITE, TFT_BLACK); tft.setCursor(10, 220); tft.print(\"MAC:\"); tft.setCursor(50, 220); tft.print(macAddress);\n    tft.setTextColor(TFT_WHITE, TFT_BLACK); tft.setCursor(10, 240); tft.print(\"RSSI:\"); tft.setCursor(50, 240); tft.print(WiFi.RSSI()); tft.print(\"dBm    \");\n    \n    \n  }\n\n  // =======================================================================\n  // PAGE 4: Analog I/O Graph\n  // =======================================================================\n  if (currentPage == 4)\n  {  \n    // Shift in new data\n    AI1_history[graphIndex] = (AI1 / 65535.0) * 3.3;\n    AI2_history[graphIndex] = (AI2 / 65535.0) * 3.3;\n    AO1_history[graphIndex] = (AO1 / 65535.0) * 3.3;\n    AO2_history[graphIndex] = (AO2 / 65535.0) * 3.3;\n    graphIndex = (graphIndex + 1) % GRAPH_POINTS;\n\n    // Clear smaller graph area\n    sprite.fillRect(10, 10-1, 220+3, 140+4, TFT_BLACK);\n\n    // Draw axes\n    sprite.drawRect(10, 10, 220, 140, TFT_WHITE);\n\n    // Draw horizontal gridlines + voltage labels\n    sprite.setTextColor(TFT_WHITE, TFT_BLACK);\n    for (int i = 0; i <= 3; i++)\n    {\n      int y = 150 - int(i * 140.0 / 3.3);\n      sprite.drawLine(10, y, 230, y, TFT_DARKGREY);\n      char label[5]; sprintf(label, \"%.1f\", (float)i);\n      sprite.setCursor(0, y - 4); sprite.print(label);\n    }\n\n\n    // Draw graph points\n    for (int i = 0; i < GRAPH_POINTS; i++)\n    { \n      int lastx, lasty1, lasty2, lasty3, lasty4;\n      int idx = (graphIndex + i) % GRAPH_POINTS;\n      int x = 30 + i * 10;\n      int y1 = 150 - int(AI1_history[idx] / 3.3 * 140);\n      int y2 = 150 - int(AI2_history[idx] / 3.3 * 140);\n      int y3 = 150 - int(AO1_history[idx] / 3.3 * 140);\n      int y4 = 150 - int(AO2_history[idx] / 3.3 * 140);\n      \n      \n      //maybe add lines connecting each point\n      if(i>0)\n      {\n        sprite.drawLine(lastx, lasty1, x, y1, TFT_CYAN);\n        sprite.drawLine(lastx, lasty2, x, y2, TFT_GREEN);\n        sprite.drawLine(lastx, lasty3, x, y3, TFT_MAGENTA);\n        sprite.drawLine(lastx, lasty4, x, y4, TFT_YELLOW);\n      }\n\n      sprite.fillCircle(x, y1, 1, TFT_CYAN);\n      sprite.fillCircle(x, y2, 1, TFT_GREEN);\n      sprite.fillCircle(x, y3, 1, TFT_MAGENTA);\n      sprite.fillCircle(x, y4, 1, TFT_YELLOW);\n\n      lastx = x; lasty1 = y1, lasty2 = y2, lasty3 = y3, lasty4 = y4;\n    }\n\n    // Voltages at bottom\n    float vai1 = (AI1 / 65535.0) * 3.3;\n    float vai2 = (AI2 / 65535.0) * 3.3;\n    float vao1 = (AO1 / 65535.0) * 3.3;\n    float vao2 = (AO2 / 65535.0) * 3.3;\n\n    sprite.pushSprite(0, 30);\n\n    char buf[30];\n\n    tft.setTextColor(TFT_CYAN, TFT_BLACK); tft.setCursor(5, 200); sprintf(buf, \"AI1: %.2f V\", vai1); tft.print(buf);\n    tft.setTextColor(TFT_GREEN, TFT_BLACK); tft.setCursor(5, 220); sprintf(buf, \"AI2: %.2f V\", vai2); tft.print(buf);\n    tft.setTextColor(TFT_MAGENTA, TFT_BLACK); tft.setCursor(5, 240); sprintf(buf, \"AO1: %.2f V\", vao1); tft.print(buf);\n    tft.setTextColor(TFT_YELLOW, TFT_BLACK); tft.setCursor(5, 260); sprintf(buf, \"AO2: %.2f V\", vao2); tft.print(buf);\n\n  }\n\n  // =======================================================================\n  // PAGE 5: EVENT LOG\n  // =======================================================================\n  if (currentPage == 5)\n  {\n    if (eventLogUpdate || (prevPage != currentPage))\n    {\n      eventLogUpdate = false;\n\n      // Clear main area (everything under header)\n      //tft.fillRect(0, 30, 240, 210, TFT_BLACK);\n\n      tft.setTextSize(1);\n\n      int y = 35;  \n      int lineHeight = 20;\n\n      // Print oldest first -> newest last\n      for (int i = 0; i < EVENT_LOG_SIZE; i++)\n      {\n        int idx = (eventIndex + i) % EVENT_LOG_SIZE;\n\n        if (eventLog[idx].length() == 0)\n          continue;\n\n        unsigned long t = eventTime[idx] / 1000;\n\n        unsigned long days = t / 86400;\n        unsigned long hours = (t % 86400) / 3600;\n        unsigned long mins = (t % 3600) / 60;\n        unsigned long secs = (t % 60);\n\n        char timeStr[20];\n        sprintf(timeStr, \"%02lu:%02lu:%02lu\", hours, mins, secs);\n\n        // Print timestamp\n        tft.setCursor(5, y);\n        tft.setTextColor(TFT_WHITE, TFT_BLACK);\n        tft.print(timeStr);\n\n        // Pick color based on type\n        if (eventLog[idx].startsWith(\"ALRM\"))\n          tft.setTextColor(TFT_RED, TFT_BLACK);\n        else if (eventLog[idx].startsWith(\"WARN\"))\n          tft.setTextColor(TFT_YELLOW, TFT_BLACK);\n        else\n          tft.setTextColor(TFT_CYAN, TFT_BLACK);\n\n        \n\n        // Print message\n        tft.setCursor(70, y);\n        tft.print(eventLog[idx]);\n\n        y += lineHeight;\n\n        if (y > 305)\n          break;\n      }\n    }\n  }\n\n\n}"
              },
              "documentation": "",
              "type": "function-block"
            },
            "variable": {
              "name": "HMI0",
              "class": "local",
              "type": {
                "definition": "derived",
                "value": "HMI"
              },
              "location": "",
              "initialValue": null,
              "documentation": "",
              "debug": false
            },
            "executionOrder": 0,
            "executionControl": true,
            "lockExecutionControl": true,
            "connectedVariables": [
              {
                "handleId": "DI1",
                "type": "input",
                "variable": {
                  "name": "INPUT1",
                  "class": "local",
                  "type": {
                    "definition": "base-type",
                    "value": "bool"
                  },
                  "location": "%IX0.0",
                  "initialValue": null,
                  "documentation": "",
                  "debug": false
                }
              },
              {
                "handleId": "DI2",
                "type": "input",
                "variable": {
                  "name": "INPUT2",
                  "class": "local",
                  "type": {
                    "definition": "base-type",
                    "value": "bool"
                  },
                  "location": "%IX0.1",
                  "initialValue": null,
                  "documentation": "",
                  "debug": false
                }
              },
              {
                "handleId": "DI3",
                "type": "input",
                "variable": {
                  "name": "INPUT3",
                  "class": "local",
                  "type": {
                    "definition": "base-type",
                    "value": "bool"
                  },
                  "location": "%IX0.2",
                  "initialValue": null,
                  "documentation": "",
                  "debug": false
                }
              },
              {
                "handleId": "DI4",
                "type": "input",
                "variable": {
                  "name": "INPUT4",
                  "class": "local",
                  "type": {
                    "definition": "base-type",
                    "value": "bool"
                  },
                  "location": "%IX0.3",
                  "initialValue": null,
                  "documentation": "",
                  "debug": false
                }
              },
              {
                "handleId": "DO1",
                "type": "input",
                "variable": {
                  "name": "OUTPUT1",
                  "class": "local",
                  "type": {
                    "definition": "base-type",
                    "value": "bool"
                  },
                  "location": "%QX0.0",
                  "initialValue": null,
                  "documentation": "",
                  "debug": false
                }
              },
              {
                "handleId": "DO2",
                "type": "input",
                "variable": {
                  "name": "OUTPUT2",
                  "class": "local",
                  "type": {
                    "definition": "base-type",
                    "value": "bool"
                  },
                  "location": "%QX0.1",
                  "initialValue": null,
                  "documentation": "",
                  "debug": false
                }
              },
              {
                "handleId": "DO3",
                "type": "input",
                "variable": {
                  "name": "OUTPUT3",
                  "class": "local",
                  "type": {
                    "definition": "base-type",
                    "value": "bool"
                  },
                  "location": "%QX0.2",
                  "initialValue": null,
                  "documentation": "",
                  "debug": false
                }
              },
              {
                "handleId": "DO4",
                "type": "input",
                "variable": {
                  "name": "OUTPUT4",
                  "class": "local",
                  "type": {
                    "definition": "base-type",
                    "value": "bool"
                  },
                  "location": "%QX0.3",
                  "initialValue": null,
                  "documentation": "",
                  "debug": false
                }
              },
              {
                "handleId": "AI1",
                "type": "input",
                "variable": {
                  "name": "ANALOGINPUT1",
                  "class": "local",
                  "type": {
                    "definition": "base-type",
                    "value": "uint"
                  },
                  "location": "%IW0",
                  "initialValue": null,
                  "documentation": "",
                  "debug": false
                }
              },
              {
                "handleId": "AI2",
                "type": "input",
                "variable": {
                  "name": "ANALOGINPUT2",
                  "class": "local",
                  "type": {
                    "definition": "base-type",
                    "value": "uint"
                  },
                  "location": "%IW1",
                  "initialValue": null,
                  "documentation": "",
                  "debug": false
                }
              },
              {
                "handleId": "AO1",
                "type": "input",
                "variable": {
                  "name": "ANALOGOUTPUT1",
                  "class": "local",
                  "type": {
                    "definition": "base-type",
                    "value": "uint"
                  },
                  "location": "%QW0",
                  "initialValue": null,
                  "documentation": "",
                  "debug": false
                }
              },
              {
                "handleId": "EC11_BUTTON",
                "type": "input",
                "variable": {
                  "name": "EC11_BUTTON",
                  "class": "local",
                  "type": {
                    "definition": "base-type",
                    "value": "bool"
                  },
                  "location": "%IX0.4",
                  "initialValue": null,
                  "documentation": "",
                  "debug": false
                }
              },
              {
                "handleId": "EC11_A",
                "type": "input",
                "variable": {
                  "name": "EC11_A",
                  "class": "local",
                  "type": {
                    "definition": "base-type",
                    "value": "bool"
                  },
                  "location": "%IX0.5",
                  "initialValue": null,
                  "documentation": "",
                  "debug": false
                }
              },
              {
                "handleId": "EC11_B",
                "type": "input",
                "variable": {
                  "name": "EC11_B",
                  "class": "local",
                  "type": {
                    "definition": "base-type",
                    "value": "bool"
                  },
                  "location": "%IX0.6",
                  "initialValue": null,
                  "documentation": "",
                  "debug": false
                }
              },
              {
                "handleId": "BOOT",
                "type": "input",
                "variable": {
                  "name": "BOOT",
                  "class": "local",
                  "type": {
                    "definition": "base-type",
                    "value": "bool"
                  },
                  "location": "%IX0.7",
                  "initialValue": null,
                  "documentation": "",
                  "debug": false
                }
              },
              {
                "handleId": "ALARM1",
                "type": "input",
                "variable": {
                  "name": "ALARM1",
                  "class": "local",
                  "type": {
                    "definition": "base-type",
                    "value": "bool"
                  },
                  "location": "%IX1.0",
                  "initialValue": null,
                  "documentation": "",
                  "debug": false
                }
              },
              {
                "handleId": "ALARM2",
                "type": "input",
                "variable": {
                  "name": "ALARM2",
                  "class": "local",
                  "type": {
                    "definition": "base-type",
                    "value": "bool"
                  },
                  "location": "%IX1.1",
                  "initialValue": null,
                  "documentation": "",
                  "debug": false
                }
              },
              {
                "handleId": "ALARM3",
                "type": "input",
                "variable": {
                  "name": "ALARM3",
                  "class": "local",
                  "type": {
                    "definition": "base-type",
                    "value": "bool"
                  },
                  "location": "%IX1.2",
                  "initialValue": null,
                  "documentation": "",
                  "debug": false
                }
              },
              {
                "handleId": "WARNING1",
                "type": "input",
                "variable": {
                  "name": "WARNING1",
                  "class": "local",
                  "type": {
                    "definition": "base-type",
                    "value": "bool"
                  },
                  "location": "%IX1.3",
                  "initialValue": null,
                  "documentation": "",
                  "debug": false
                }
              },
              {
                "handleId": "WARNING2",
                "type": "input",
                "variable": {
                  "name": "WARNING2",
                  "class": "local",
                  "type": {
                    "definition": "base-type",
                    "value": "bool"
                  },
                  "location": "%IX1.4",
                  "initialValue": null,
                  "documentation": "",
                  "debug": false
                }
              },
              {
                "handleId": "WARNING3",
                "type": "input",
                "variable": {
                  "name": "WARNING3",
                  "class": "local",
                  "type": {
                    "definition": "base-type",
                    "value": "bool"
                  },
                  "location": "%IX1.5",
                  "initialValue": null,
                  "documentation": "",
                  "debug": false
                }
              },
              {
                "handleId": "AO2",
                "type": "input",
                "variable": {
                  "name": "ANALOGOUTPUT2",
                  "class": "local",
                  "type": {
                    "definition": "base-type",
                    "value": "uint"
                  },
                  "location": "%QW1",
                  "initialValue": null,
                  "documentation": "",
                  "debug": false
                }
              },
              {
                "handleId": "TEMPERATURE",
                "type": "input",
                "variable": {
                  "name": "TEMPERATURE",
                  "class": "local",
                  "type": {
                    "definition": "base-type",
                    "value": "real"
                  },
                  "location": "%MD0",
                  "initialValue": null,
                  "documentation": "",
                  "debug": false
                }
              },
              {
                "handleId": "PRESSURE",
                "type": "input",
                "variable": {
                  "name": "PRESSURE",
                  "class": "local",
                  "type": {
                    "definition": "base-type",
                    "value": "real"
                  },
                  "location": "%MD2",
                  "initialValue": null,
                  "documentation": "",
                  "debug": false
                }
              }
            ],
            "draggable": true,
            "selectable": true,
            "deletable": true
          }
        },
        {
          "id": "right-rail-rung_main_67f36d52-8664-4367-863a-8cd20d62fe39",
          "type": "powerRail",
          "position": {
            "x": 589,
            "y": 30
          },
          "height": 40,
          "width": 3,
          "measured": {
            "width": 3,
            "height": 40
          },
          "draggable": false,
          "selectable": false,
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 297,
                  "y": 50
                },
                "relPosition": {
                  "x": 3,
                  "y": 20
                },
                "id": "right-rail",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 20,
                  "left": -3
                },
                "x": 589
              }
            ],
            "inputHandles": [
              {
                "glbPosition": {
                  "x": 297,
                  "y": 50
                },
                "relPosition": {
                  "x": 3,
                  "y": 20
                },
                "id": "right-rail",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 20,
                  "left": -3
                }
              }
            ],
            "outputHandles": [],
            "inputConnector": {
              "glbPosition": {
                "x": 297,
                "y": 50
              },
              "relPosition": {
                "x": 3,
                "y": 20
              },
              "id": "right-rail",
              "position": "left",
              "type": "target",
              "isConnectable": false,
              "style": {
                "top": 20,
                "left": -3
              }
            },
            "numericId": "9777751",
            "variant": "right",
            "variable": {
              "name": ""
            },
            "executionOrder": 0,
            "draggable": false,
            "selectable": false,
            "deletable": false,
            "hasDivergence": false
          }
        },
        {
          "id": "VARIABLE_2370995e-91c9-4834-b386-e78552cf6422",
          "type": "variable",
          "position": {
            "x": 33,
            "y": 74
          },
          "height": 32,
          "width": 80,
          "measured": {
            "width": 80,
            "height": 32
          },
          "draggable": false,
          "selectable": true,
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 193,
                  "y": 90
                },
                "relPosition": {
                  "x": 80,
                  "y": 16
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source"
              }
            ],
            "inputHandles": [],
            "outputHandles": [
              {
                "glbPosition": {
                  "x": 193,
                  "y": 90
                },
                "relPosition": {
                  "x": 80,
                  "y": 16
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source"
              }
            ],
            "outputConnector": {
              "glbPosition": {
                "x": 193,
                "y": 90
              },
              "relPosition": {
                "x": 80,
                "y": 16
              },
              "id": "output",
              "position": "right",
              "isConnectable": false,
              "type": "source"
            },
            "numericId": "9061919",
            "variable": {
              "name": "INPUT1",
              "class": "local",
              "type": {
                "definition": "base-type",
                "value": "bool"
              },
              "location": "%IX0.0",
              "initialValue": null,
              "documentation": "",
              "debug": false,
              "id": "broken-VARIABLE_2370995e-91c9-4834-b386-e78552cf6422"
            },
            "executionOrder": 0,
            "variant": "input",
            "block": {
              "id": "BLOCK_6319af59-59eb-4db0-8a0f-d546a14466e2",
              "handleId": "DI1",
              "variableType": {
                "name": "DI1",
                "class": "input",
                "type": {
                  "value": "BOOL",
                  "definition": "base-type"
                },
                "location": "",
                "initialValue": null,
                "documentation": "",
                "debug": false
              }
            },
            "draggable": false,
            "selectable": true,
            "deletable": false,
            "wrongVariable": true
          }
        },
        {
          "id": "VARIABLE_9e03a923-8106-461b-99a6-5783e98ae98b",
          "type": "variable",
          "position": {
            "x": 33,
            "y": 114
          },
          "height": 32,
          "width": 80,
          "measured": {
            "width": 80,
            "height": 32
          },
          "draggable": false,
          "selectable": true,
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 193,
                  "y": 130
                },
                "relPosition": {
                  "x": 80,
                  "y": 16
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source"
              }
            ],
            "inputHandles": [],
            "outputHandles": [
              {
                "glbPosition": {
                  "x": 193,
                  "y": 130
                },
                "relPosition": {
                  "x": 80,
                  "y": 16
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source"
              }
            ],
            "outputConnector": {
              "glbPosition": {
                "x": 193,
                "y": 130
              },
              "relPosition": {
                "x": 80,
                "y": 16
              },
              "id": "output",
              "position": "right",
              "isConnectable": false,
              "type": "source"
            },
            "numericId": "2065302",
            "variable": {
              "name": "INPUT2",
              "class": "local",
              "type": {
                "definition": "base-type",
                "value": "bool"
              },
              "location": "%IX0.1",
              "initialValue": null,
              "documentation": "",
              "debug": false,
              "id": "broken-VARIABLE_9e03a923-8106-461b-99a6-5783e98ae98b"
            },
            "executionOrder": 0,
            "variant": "input",
            "block": {
              "id": "BLOCK_6319af59-59eb-4db0-8a0f-d546a14466e2",
              "handleId": "DI2",
              "variableType": {
                "name": "DI2",
                "class": "input",
                "type": {
                  "value": "BOOL",
                  "definition": "base-type"
                },
                "location": "",
                "initialValue": null,
                "documentation": "",
                "debug": false
              }
            },
            "draggable": false,
            "selectable": true,
            "deletable": false,
            "wrongVariable": true
          }
        },
        {
          "id": "VARIABLE_e32290db-0df4-4040-977d-78c5aa963ee0",
          "type": "variable",
          "position": {
            "x": 33,
            "y": 154
          },
          "height": 32,
          "width": 80,
          "measured": {
            "width": 80,
            "height": 32
          },
          "draggable": false,
          "selectable": true,
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 193,
                  "y": 170
                },
                "relPosition": {
                  "x": 80,
                  "y": 16
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source"
              }
            ],
            "inputHandles": [],
            "outputHandles": [
              {
                "glbPosition": {
                  "x": 193,
                  "y": 170
                },
                "relPosition": {
                  "x": 80,
                  "y": 16
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source"
              }
            ],
            "outputConnector": {
              "glbPosition": {
                "x": 193,
                "y": 170
              },
              "relPosition": {
                "x": 80,
                "y": 16
              },
              "id": "output",
              "position": "right",
              "isConnectable": false,
              "type": "source"
            },
            "numericId": "7757609",
            "variable": {
              "name": "INPUT3",
              "class": "local",
              "type": {
                "definition": "base-type",
                "value": "bool"
              },
              "location": "%IX0.2",
              "initialValue": null,
              "documentation": "",
              "debug": false,
              "id": "broken-VARIABLE_e32290db-0df4-4040-977d-78c5aa963ee0"
            },
            "executionOrder": 0,
            "variant": "input",
            "block": {
              "id": "BLOCK_6319af59-59eb-4db0-8a0f-d546a14466e2",
              "handleId": "DI3",
              "variableType": {
                "name": "DI3",
                "class": "input",
                "type": {
                  "value": "BOOL",
                  "definition": "base-type"
                },
                "location": "",
                "initialValue": null,
                "documentation": "",
                "debug": false
              }
            },
            "draggable": false,
            "selectable": true,
            "deletable": false,
            "wrongVariable": true
          }
        },
        {
          "id": "VARIABLE_287653f6-dd0d-44b1-a740-fd562e503663",
          "type": "variable",
          "position": {
            "x": 33,
            "y": 194
          },
          "height": 32,
          "width": 80,
          "measured": {
            "width": 80,
            "height": 32
          },
          "draggable": false,
          "selectable": true,
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 193,
                  "y": 210
                },
                "relPosition": {
                  "x": 80,
                  "y": 16
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source"
              }
            ],
            "inputHandles": [],
            "outputHandles": [
              {
                "glbPosition": {
                  "x": 193,
                  "y": 210
                },
                "relPosition": {
                  "x": 80,
                  "y": 16
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source"
              }
            ],
            "outputConnector": {
              "glbPosition": {
                "x": 193,
                "y": 210
              },
              "relPosition": {
                "x": 80,
                "y": 16
              },
              "id": "output",
              "position": "right",
              "isConnectable": false,
              "type": "source"
            },
            "numericId": "5612420",
            "variable": {
              "name": "INPUT4",
              "class": "local",
              "type": {
                "definition": "base-type",
                "value": "bool"
              },
              "location": "%IX0.3",
              "initialValue": null,
              "documentation": "",
              "debug": false,
              "id": "broken-VARIABLE_287653f6-dd0d-44b1-a740-fd562e503663"
            },
            "executionOrder": 0,
            "variant": "input",
            "block": {
              "id": "BLOCK_6319af59-59eb-4db0-8a0f-d546a14466e2",
              "handleId": "DI4",
              "variableType": {
                "name": "DI4",
                "class": "input",
                "type": {
                  "value": "BOOL",
                  "definition": "base-type"
                },
                "location": "",
                "initialValue": null,
                "documentation": "",
                "debug": false
              }
            },
            "draggable": false,
            "selectable": true,
            "deletable": false,
            "wrongVariable": true
          }
        },
        {
          "id": "VARIABLE_e9b6a398-0e50-4d01-a08d-263ef375e71f",
          "type": "variable",
          "position": {
            "x": 33,
            "y": 234
          },
          "height": 32,
          "width": 80,
          "measured": {
            "width": 80,
            "height": 32
          },
          "draggable": false,
          "selectable": true,
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 193,
                  "y": 250
                },
                "relPosition": {
                  "x": 80,
                  "y": 16
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source"
              }
            ],
            "inputHandles": [],
            "outputHandles": [
              {
                "glbPosition": {
                  "x": 193,
                  "y": 250
                },
                "relPosition": {
                  "x": 80,
                  "y": 16
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source"
              }
            ],
            "outputConnector": {
              "glbPosition": {
                "x": 193,
                "y": 250
              },
              "relPosition": {
                "x": 80,
                "y": 16
              },
              "id": "output",
              "position": "right",
              "isConnectable": false,
              "type": "source"
            },
            "numericId": "1894598",
            "variable": {
              "name": "OUTPUT1",
              "class": "local",
              "type": {
                "definition": "base-type",
                "value": "bool"
              },
              "location": "%QX0.0",
              "initialValue": null,
              "documentation": "",
              "debug": false,
              "id": "broken-VARIABLE_e9b6a398-0e50-4d01-a08d-263ef375e71f"
            },
            "executionOrder": 0,
            "variant": "input",
            "block": {
              "id": "BLOCK_6319af59-59eb-4db0-8a0f-d546a14466e2",
              "handleId": "DO1",
              "variableType": {
                "name": "DO1",
                "class": "input",
                "type": {
                  "value": "BOOL",
                  "definition": "base-type"
                },
                "location": "",
                "initialValue": null,
                "documentation": "",
                "debug": false
              }
            },
            "draggable": false,
            "selectable": true,
            "deletable": false,
            "wrongVariable": true
          }
        },
        {
          "id": "VARIABLE_a57eedb9-5f6c-4c80-abb4-5113ced535ea",
          "type": "variable",
          "position": {
            "x": 33,
            "y": 274
          },
          "height": 32,
          "width": 80,
          "measured": {
            "width": 80,
            "height": 32
          },
          "draggable": false,
          "selectable": true,
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 193,
                  "y": 290
                },
                "relPosition": {
                  "x": 80,
                  "y": 16
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source"
              }
            ],
            "inputHandles": [],
            "outputHandles": [
              {
                "glbPosition": {
                  "x": 193,
                  "y": 290
                },
                "relPosition": {
                  "x": 80,
                  "y": 16
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source"
              }
            ],
            "outputConnector": {
              "glbPosition": {
                "x": 193,
                "y": 290
              },
              "relPosition": {
                "x": 80,
                "y": 16
              },
              "id": "output",
              "position": "right",
              "isConnectable": false,
              "type": "source"
            },
            "numericId": "922221",
            "variable": {
              "name": "OUTPUT2",
              "class": "local",
              "type": {
                "definition": "base-type",
                "value": "bool"
              },
              "location": "%QX0.1",
              "initialValue": null,
              "documentation": "",
              "debug": false,
              "id": "broken-VARIABLE_a57eedb9-5f6c-4c80-abb4-5113ced535ea"
            },
            "executionOrder": 0,
            "variant": "input",
            "block": {
              "id": "BLOCK_6319af59-59eb-4db0-8a0f-d546a14466e2",
              "handleId": "DO2",
              "variableType": {
                "name": "DO2",
                "class": "input",
                "type": {
                  "value": "BOOL",
                  "definition": "base-type"
                },
                "location": "",
                "initialValue": null,
                "documentation": "",
                "debug": false
              }
            },
            "draggable": false,
            "selectable": true,
            "deletable": false,
            "wrongVariable": true
          }
        },
        {
          "id": "VARIABLE_0a6ea569-b8ae-4b03-8b54-f92adfc346e0",
          "type": "variable",
          "position": {
            "x": 33,
            "y": 314
          },
          "height": 32,
          "width": 80,
          "measured": {
            "width": 80,
            "height": 32
          },
          "draggable": false,
          "selectable": true,
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 193,
                  "y": 330
                },
                "relPosition": {
                  "x": 80,
                  "y": 16
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source"
              }
            ],
            "inputHandles": [],
            "outputHandles": [
              {
                "glbPosition": {
                  "x": 193,
                  "y": 330
                },
                "relPosition": {
                  "x": 80,
                  "y": 16
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source"
              }
            ],
            "outputConnector": {
              "glbPosition": {
                "x": 193,
                "y": 330
              },
              "relPosition": {
                "x": 80,
                "y": 16
              },
              "id": "output",
              "position": "right",
              "isConnectable": false,
              "type": "source"
            },
            "numericId": "4538198",
            "variable": {
              "name": "OUTPUT3",
              "class": "local",
              "type": {
                "definition": "base-type",
                "value": "bool"
              },
              "location": "%QX0.2",
              "initialValue": null,
              "documentation": "",
              "debug": false,
              "id": "broken-VARIABLE_0a6ea569-b8ae-4b03-8b54-f92adfc346e0"
            },
            "executionOrder": 0,
            "variant": "input",
            "block": {
              "id": "BLOCK_6319af59-59eb-4db0-8a0f-d546a14466e2",
              "handleId": "DO3",
              "variableType": {
                "name": "DO3",
                "class": "input",
                "type": {
                  "value": "BOOL",
                  "definition": "base-type"
                },
                "location": "",
                "initialValue": null,
                "documentation": "",
                "debug": false
              }
            },
            "draggable": false,
            "selectable": true,
            "deletable": false,
            "wrongVariable": true
          }
        },
        {
          "id": "VARIABLE_d8746abb-716a-46f4-8f59-9402f6a639b5",
          "type": "variable",
          "position": {
            "x": 33,
            "y": 354
          },
          "height": 32,
          "width": 80,
          "measured": {
            "width": 80,
            "height": 32
          },
          "draggable": false,
          "selectable": true,
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 193,
                  "y": 370
                },
                "relPosition": {
                  "x": 80,
                  "y": 16
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source"
              }
            ],
            "inputHandles": [],
            "outputHandles": [
              {
                "glbPosition": {
                  "x": 193,
                  "y": 370
                },
                "relPosition": {
                  "x": 80,
                  "y": 16
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source"
              }
            ],
            "outputConnector": {
              "glbPosition": {
                "x": 193,
                "y": 370
              },
              "relPosition": {
                "x": 80,
                "y": 16
              },
              "id": "output",
              "position": "right",
              "isConnectable": false,
              "type": "source"
            },
            "numericId": "3993530",
            "variable": {
              "name": "OUTPUT4",
              "class": "local",
              "type": {
                "definition": "base-type",
                "value": "bool"
              },
              "location": "%QX0.3",
              "initialValue": null,
              "documentation": "",
              "debug": false,
              "id": "broken-VARIABLE_d8746abb-716a-46f4-8f59-9402f6a639b5"
            },
            "executionOrder": 0,
            "variant": "input",
            "block": {
              "id": "BLOCK_6319af59-59eb-4db0-8a0f-d546a14466e2",
              "handleId": "DO4",
              "variableType": {
                "name": "DO4",
                "class": "input",
                "type": {
                  "value": "BOOL",
                  "definition": "base-type"
                },
                "location": "",
                "initialValue": null,
                "documentation": "",
                "debug": false
              }
            },
            "draggable": false,
            "selectable": true,
            "deletable": false,
            "wrongVariable": true
          }
        },
        {
          "id": "VARIABLE_7da36e5c-e86f-4bed-9623-33056ace8b07",
          "type": "variable",
          "position": {
            "x": 33,
            "y": 394
          },
          "height": 32,
          "width": 80,
          "measured": {
            "width": 80,
            "height": 32
          },
          "draggable": false,
          "selectable": true,
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 193,
                  "y": 410
                },
                "relPosition": {
                  "x": 80,
                  "y": 16
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source"
              }
            ],
            "inputHandles": [],
            "outputHandles": [
              {
                "glbPosition": {
                  "x": 193,
                  "y": 410
                },
                "relPosition": {
                  "x": 80,
                  "y": 16
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source"
              }
            ],
            "outputConnector": {
              "glbPosition": {
                "x": 193,
                "y": 410
              },
              "relPosition": {
                "x": 80,
                "y": 16
              },
              "id": "output",
              "position": "right",
              "isConnectable": false,
              "type": "source"
            },
            "numericId": "5352586",
            "variable": {
              "name": "ANALOGINPUT1",
              "class": "local",
              "type": {
                "definition": "base-type",
                "value": "uint"
              },
              "location": "%IW0",
              "initialValue": null,
              "documentation": "",
              "debug": false,
              "id": "broken-VARIABLE_7da36e5c-e86f-4bed-9623-33056ace8b07"
            },
            "executionOrder": 0,
            "variant": "input",
            "block": {
              "id": "BLOCK_6319af59-59eb-4db0-8a0f-d546a14466e2",
              "handleId": "AI1",
              "variableType": {
                "name": "AI1",
                "class": "input",
                "type": {
                  "value": "UINT",
                  "definition": "base-type"
                },
                "location": "",
                "initialValue": null,
                "documentation": "",
                "debug": false
              }
            },
            "draggable": false,
            "selectable": true,
            "deletable": false,
            "wrongVariable": true
          }
        },
        {
          "id": "VARIABLE_59dc44bf-5f33-4d8d-97ee-280f20032536",
          "type": "variable",
          "position": {
            "x": 33,
            "y": 434
          },
          "height": 32,
          "width": 80,
          "measured": {
            "width": 80,
            "height": 32
          },
          "draggable": false,
          "selectable": true,
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 193,
                  "y": 450
                },
                "relPosition": {
                  "x": 80,
                  "y": 16
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source"
              }
            ],
            "inputHandles": [],
            "outputHandles": [
              {
                "glbPosition": {
                  "x": 193,
                  "y": 450
                },
                "relPosition": {
                  "x": 80,
                  "y": 16
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source"
              }
            ],
            "outputConnector": {
              "glbPosition": {
                "x": 193,
                "y": 450
              },
              "relPosition": {
                "x": 80,
                "y": 16
              },
              "id": "output",
              "position": "right",
              "isConnectable": false,
              "type": "source"
            },
            "numericId": "10171145",
            "variable": {
              "name": "ANALOGINPUT2",
              "class": "local",
              "type": {
                "definition": "base-type",
                "value": "uint"
              },
              "location": "%IW1",
              "initialValue": null,
              "documentation": "",
              "debug": false,
              "id": "broken-VARIABLE_59dc44bf-5f33-4d8d-97ee-280f20032536"
            },
            "executionOrder": 0,
            "variant": "input",
            "block": {
              "id": "BLOCK_6319af59-59eb-4db0-8a0f-d546a14466e2",
              "handleId": "AI2",
              "variableType": {
                "name": "AI2",
                "class": "input",
                "type": {
                  "value": "UINT",
                  "definition": "base-type"
                },
                "location": "",
                "initialValue": null,
                "documentation": "",
                "debug": false
              }
            },
            "draggable": false,
            "selectable": true,
            "deletable": false,
            "wrongVariable": true
          }
        },
        {
          "id": "VARIABLE_48b4b034-a342-4a3a-b18c-cbead430bc13",
          "type": "variable",
          "position": {
            "x": 33,
            "y": 474
          },
          "height": 32,
          "width": 80,
          "measured": {
            "width": 80,
            "height": 32
          },
          "draggable": false,
          "selectable": true,
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 193,
                  "y": 490
                },
                "relPosition": {
                  "x": 80,
                  "y": 16
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source"
              }
            ],
            "inputHandles": [],
            "outputHandles": [
              {
                "glbPosition": {
                  "x": 193,
                  "y": 490
                },
                "relPosition": {
                  "x": 80,
                  "y": 16
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source"
              }
            ],
            "outputConnector": {
              "glbPosition": {
                "x": 193,
                "y": 490
              },
              "relPosition": {
                "x": 80,
                "y": 16
              },
              "id": "output",
              "position": "right",
              "isConnectable": false,
              "type": "source"
            },
            "numericId": "3644728",
            "variable": {
              "name": "ANALOGOUTPUT1",
              "class": "local",
              "type": {
                "definition": "base-type",
                "value": "uint"
              },
              "location": "%QW0",
              "initialValue": null,
              "documentation": "",
              "debug": false,
              "id": "broken-VARIABLE_48b4b034-a342-4a3a-b18c-cbead430bc13"
            },
            "executionOrder": 0,
            "variant": "input",
            "block": {
              "id": "BLOCK_6319af59-59eb-4db0-8a0f-d546a14466e2",
              "handleId": "AO1",
              "variableType": {
                "name": "AO1",
                "class": "input",
                "type": {
                  "value": "UINT",
                  "definition": "base-type"
                },
                "location": "",
                "initialValue": null,
                "documentation": "",
                "debug": false
              }
            },
            "draggable": false,
            "selectable": true,
            "deletable": false,
            "wrongVariable": true
          }
        },
        {
          "id": "VARIABLE_88679a13-6368-4cba-8139-8f4064deedbb",
          "type": "variable",
          "position": {
            "x": 33,
            "y": 514
          },
          "height": 32,
          "width": 80,
          "measured": {
            "width": 80,
            "height": 32
          },
          "draggable": false,
          "selectable": true,
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 193,
                  "y": 530
                },
                "relPosition": {
                  "x": 80,
                  "y": 16
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source"
              }
            ],
            "inputHandles": [],
            "outputHandles": [
              {
                "glbPosition": {
                  "x": 193,
                  "y": 530
                },
                "relPosition": {
                  "x": 80,
                  "y": 16
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source"
              }
            ],
            "outputConnector": {
              "glbPosition": {
                "x": 193,
                "y": 530
              },
              "relPosition": {
                "x": 80,
                "y": 16
              },
              "id": "output",
              "position": "right",
              "isConnectable": false,
              "type": "source"
            },
            "numericId": "9501270",
            "variable": {
              "name": "ANALOGOUTPUT2",
              "class": "local",
              "type": {
                "definition": "base-type",
                "value": "uint"
              },
              "location": "%QW1",
              "initialValue": null,
              "documentation": "",
              "debug": false,
              "id": "broken-VARIABLE_88679a13-6368-4cba-8139-8f4064deedbb"
            },
            "executionOrder": 0,
            "variant": "input",
            "block": {
              "id": "BLOCK_6319af59-59eb-4db0-8a0f-d546a14466e2",
              "handleId": "AO2",
              "variableType": {
                "name": "AO2",
                "class": "input",
                "type": {
                  "value": "UINT",
                  "definition": "base-type"
                },
                "location": "",
                "initialValue": null,
                "documentation": "",
                "debug": false
              }
            },
            "draggable": false,
            "selectable": true,
            "deletable": false,
            "wrongVariable": true
          }
        },
        {
          "id": "VARIABLE_784fb98c-10ed-4c2b-b7e2-501b044c96f8",
          "type": "variable",
          "position": {
            "x": 33,
            "y": 554
          },
          "height": 32,
          "width": 80,
          "measured": {
            "width": 80,
            "height": 32
          },
          "draggable": false,
          "selectable": true,
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 193,
                  "y": 570
                },
                "relPosition": {
                  "x": 80,
                  "y": 16
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source"
              }
            ],
            "inputHandles": [],
            "outputHandles": [
              {
                "glbPosition": {
                  "x": 193,
                  "y": 570
                },
                "relPosition": {
                  "x": 80,
                  "y": 16
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source"
              }
            ],
            "outputConnector": {
              "glbPosition": {
                "x": 193,
                "y": 570
              },
              "relPosition": {
                "x": 80,
                "y": 16
              },
              "id": "output",
              "position": "right",
              "isConnectable": false,
              "type": "source"
            },
            "numericId": "2172994",
            "variable": {
              "name": "EC11_BUTTON",
              "class": "local",
              "type": {
                "definition": "base-type",
                "value": "bool"
              },
              "location": "%IX0.4",
              "initialValue": null,
              "documentation": "",
              "debug": false,
              "id": "broken-VARIABLE_784fb98c-10ed-4c2b-b7e2-501b044c96f8"
            },
            "executionOrder": 0,
            "variant": "input",
            "block": {
              "id": "BLOCK_6319af59-59eb-4db0-8a0f-d546a14466e2",
              "handleId": "EC11_BUTTON",
              "variableType": {
                "name": "EC11_BUTTON",
                "class": "input",
                "type": {
                  "value": "BOOL",
                  "definition": "base-type"
                },
                "location": "",
                "initialValue": null,
                "documentation": "",
                "debug": false
              }
            },
            "draggable": false,
            "selectable": true,
            "deletable": false,
            "wrongVariable": true
          }
        },
        {
          "id": "VARIABLE_b4a0fa70-f068-483c-829d-91e378be9c08",
          "type": "variable",
          "position": {
            "x": 33,
            "y": 594
          },
          "height": 32,
          "width": 80,
          "measured": {
            "width": 80,
            "height": 32
          },
          "draggable": false,
          "selectable": true,
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 193,
                  "y": 610
                },
                "relPosition": {
                  "x": 80,
                  "y": 16
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source"
              }
            ],
            "inputHandles": [],
            "outputHandles": [
              {
                "glbPosition": {
                  "x": 193,
                  "y": 610
                },
                "relPosition": {
                  "x": 80,
                  "y": 16
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source"
              }
            ],
            "outputConnector": {
              "glbPosition": {
                "x": 193,
                "y": 610
              },
              "relPosition": {
                "x": 80,
                "y": 16
              },
              "id": "output",
              "position": "right",
              "isConnectable": false,
              "type": "source"
            },
            "numericId": "9238290",
            "variable": {
              "name": "EC11_A",
              "class": "local",
              "type": {
                "definition": "base-type",
                "value": "bool"
              },
              "location": "%IX0.5",
              "initialValue": null,
              "documentation": "",
              "debug": false,
              "id": "broken-VARIABLE_b4a0fa70-f068-483c-829d-91e378be9c08"
            },
            "executionOrder": 0,
            "variant": "input",
            "block": {
              "id": "BLOCK_6319af59-59eb-4db0-8a0f-d546a14466e2",
              "handleId": "EC11_A",
              "variableType": {
                "name": "EC11_A",
                "class": "input",
                "type": {
                  "value": "BOOL",
                  "definition": "base-type"
                },
                "location": "",
                "initialValue": null,
                "documentation": "",
                "debug": false
              }
            },
            "draggable": false,
            "selectable": true,
            "deletable": false,
            "wrongVariable": true
          }
        },
        {
          "id": "VARIABLE_300c08d6-c7d6-4c6e-9433-60c75a834116",
          "type": "variable",
          "position": {
            "x": 33,
            "y": 634
          },
          "height": 32,
          "width": 80,
          "measured": {
            "width": 80,
            "height": 32
          },
          "draggable": false,
          "selectable": true,
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 193,
                  "y": 650
                },
                "relPosition": {
                  "x": 80,
                  "y": 16
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source"
              }
            ],
            "inputHandles": [],
            "outputHandles": [
              {
                "glbPosition": {
                  "x": 193,
                  "y": 650
                },
                "relPosition": {
                  "x": 80,
                  "y": 16
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source"
              }
            ],
            "outputConnector": {
              "glbPosition": {
                "x": 193,
                "y": 650
              },
              "relPosition": {
                "x": 80,
                "y": 16
              },
              "id": "output",
              "position": "right",
              "isConnectable": false,
              "type": "source"
            },
            "numericId": "8983729",
            "variable": {
              "name": "EC11_B",
              "class": "local",
              "type": {
                "definition": "base-type",
                "value": "bool"
              },
              "location": "%IX0.6",
              "initialValue": null,
              "documentation": "",
              "debug": false,
              "id": "broken-VARIABLE_300c08d6-c7d6-4c6e-9433-60c75a834116"
            },
            "executionOrder": 0,
            "variant": "input",
            "block": {
              "id": "BLOCK_6319af59-59eb-4db0-8a0f-d546a14466e2",
              "handleId": "EC11_B",
              "variableType": {
                "name": "EC11_B",
                "class": "input",
                "type": {
                  "value": "BOOL",
                  "definition": "base-type"
                },
                "location": "",
                "initialValue": null,
                "documentation": "",
                "debug": false
              }
            },
            "draggable": false,
            "selectable": true,
            "deletable": false,
            "wrongVariable": true
          }
        },
        {
          "id": "VARIABLE_585147a6-e4e1-4b07-9e2b-2124314279cc",
          "type": "variable",
          "position": {
            "x": 33,
            "y": 674
          },
          "height": 32,
          "width": 80,
          "measured": {
            "width": 80,
            "height": 32
          },
          "draggable": false,
          "selectable": true,
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 193,
                  "y": 690
                },
                "relPosition": {
                  "x": 80,
                  "y": 16
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source"
              }
            ],
            "inputHandles": [],
            "outputHandles": [
              {
                "glbPosition": {
                  "x": 193,
                  "y": 690
                },
                "relPosition": {
                  "x": 80,
                  "y": 16
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source"
              }
            ],
            "outputConnector": {
              "glbPosition": {
                "x": 193,
                "y": 690
              },
              "relPosition": {
                "x": 80,
                "y": 16
              },
              "id": "output",
              "position": "right",
              "isConnectable": false,
              "type": "source"
            },
            "numericId": "5257240",
            "variable": {
              "name": "BOOT",
              "class": "local",
              "type": {
                "definition": "base-type",
                "value": "bool"
              },
              "location": "%IX0.7",
              "initialValue": null,
              "documentation": "",
              "debug": false,
              "id": "broken-VARIABLE_585147a6-e4e1-4b07-9e2b-2124314279cc"
            },
            "executionOrder": 0,
            "variant": "input",
            "block": {
              "id": "BLOCK_6319af59-59eb-4db0-8a0f-d546a14466e2",
              "handleId": "BOOT",
              "variableType": {
                "name": "BOOT",
                "class": "input",
                "type": {
                  "value": "BOOL",
                  "definition": "base-type"
                },
                "location": "",
                "initialValue": null,
                "documentation": "",
                "debug": false
              }
            },
            "draggable": false,
            "selectable": true,
            "deletable": false,
            "wrongVariable": true
          }
        },
        {
          "id": "VARIABLE_49088516-637e-4739-a6c3-0bb2e5430566",
          "type": "variable",
          "position": {
            "x": 33,
            "y": 714
          },
          "height": 32,
          "width": 80,
          "measured": {
            "width": 80,
            "height": 32
          },
          "draggable": false,
          "selectable": true,
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 193,
                  "y": 730
                },
                "relPosition": {
                  "x": 80,
                  "y": 16
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source"
              }
            ],
            "inputHandles": [],
            "outputHandles": [
              {
                "glbPosition": {
                  "x": 193,
                  "y": 730
                },
                "relPosition": {
                  "x": 80,
                  "y": 16
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source"
              }
            ],
            "outputConnector": {
              "glbPosition": {
                "x": 193,
                "y": 730
              },
              "relPosition": {
                "x": 80,
                "y": 16
              },
              "id": "output",
              "position": "right",
              "isConnectable": false,
              "type": "source"
            },
            "numericId": "8573978",
            "variable": {
              "name": "ALARM1",
              "class": "local",
              "type": {
                "definition": "base-type",
                "value": "bool"
              },
              "location": "%IX1.0",
              "initialValue": null,
              "documentation": "",
              "debug": false,
              "id": "broken-VARIABLE_49088516-637e-4739-a6c3-0bb2e5430566"
            },
            "executionOrder": 0,
            "variant": "input",
            "block": {
              "id": "BLOCK_6319af59-59eb-4db0-8a0f-d546a14466e2",
              "handleId": "ALARM1",
              "variableType": {
                "name": "ALARM1",
                "class": "input",
                "type": {
                  "value": "BOOL",
                  "definition": "base-type"
                },
                "location": "",
                "initialValue": null,
                "documentation": "",
                "debug": false
              }
            },
            "draggable": false,
            "selectable": true,
            "deletable": false,
            "wrongVariable": true
          }
        },
        {
          "id": "VARIABLE_ec96d20e-ac6e-48ce-ab91-6edf603f8cf9",
          "type": "variable",
          "position": {
            "x": 33,
            "y": 754
          },
          "height": 32,
          "width": 80,
          "measured": {
            "width": 80,
            "height": 32
          },
          "draggable": false,
          "selectable": true,
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 193,
                  "y": 770
                },
                "relPosition": {
                  "x": 80,
                  "y": 16
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source"
              }
            ],
            "inputHandles": [],
            "outputHandles": [
              {
                "glbPosition": {
                  "x": 193,
                  "y": 770
                },
                "relPosition": {
                  "x": 80,
                  "y": 16
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source"
              }
            ],
            "outputConnector": {
              "glbPosition": {
                "x": 193,
                "y": 770
              },
              "relPosition": {
                "x": 80,
                "y": 16
              },
              "id": "output",
              "position": "right",
              "isConnectable": false,
              "type": "source"
            },
            "numericId": "3260823",
            "variable": {
              "name": "ALARM2",
              "class": "local",
              "type": {
                "definition": "base-type",
                "value": "bool"
              },
              "location": "%IX1.1",
              "initialValue": null,
              "documentation": "",
              "debug": false,
              "id": "broken-VARIABLE_ec96d20e-ac6e-48ce-ab91-6edf603f8cf9"
            },
            "executionOrder": 0,
            "variant": "input",
            "block": {
              "id": "BLOCK_6319af59-59eb-4db0-8a0f-d546a14466e2",
              "handleId": "ALARM2",
              "variableType": {
                "name": "ALARM2",
                "class": "input",
                "type": {
                  "value": "BOOL",
                  "definition": "base-type"
                },
                "location": "",
                "initialValue": null,
                "documentation": "",
                "debug": false
              }
            },
            "draggable": false,
            "selectable": true,
            "deletable": false,
            "wrongVariable": true
          }
        },
        {
          "id": "VARIABLE_04d08680-4868-42c9-a033-a85a5a0c02e3",
          "type": "variable",
          "position": {
            "x": 33,
            "y": 794
          },
          "height": 32,
          "width": 80,
          "measured": {
            "width": 80,
            "height": 32
          },
          "draggable": false,
          "selectable": true,
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 193,
                  "y": 810
                },
                "relPosition": {
                  "x": 80,
                  "y": 16
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source"
              }
            ],
            "inputHandles": [],
            "outputHandles": [
              {
                "glbPosition": {
                  "x": 193,
                  "y": 810
                },
                "relPosition": {
                  "x": 80,
                  "y": 16
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source"
              }
            ],
            "outputConnector": {
              "glbPosition": {
                "x": 193,
                "y": 810
              },
              "relPosition": {
                "x": 80,
                "y": 16
              },
              "id": "output",
              "position": "right",
              "isConnectable": false,
              "type": "source"
            },
            "numericId": "6435666",
            "variable": {
              "name": "ALARM3",
              "class": "local",
              "type": {
                "definition": "base-type",
                "value": "bool"
              },
              "location": "%IX1.2",
              "initialValue": null,
              "documentation": "",
              "debug": false,
              "id": "broken-VARIABLE_04d08680-4868-42c9-a033-a85a5a0c02e3"
            },
            "executionOrder": 0,
            "variant": "input",
            "block": {
              "id": "BLOCK_6319af59-59eb-4db0-8a0f-d546a14466e2",
              "handleId": "ALARM3",
              "variableType": {
                "name": "ALARM3",
                "class": "input",
                "type": {
                  "value": "BOOL",
                  "definition": "base-type"
                },
                "location": "",
                "initialValue": null,
                "documentation": "",
                "debug": false
              }
            },
            "draggable": false,
            "selectable": true,
            "deletable": false,
            "wrongVariable": true
          }
        },
        {
          "id": "VARIABLE_f9ea6443-925e-4d3a-96ac-94587c697363",
          "type": "variable",
          "position": {
            "x": 33,
            "y": 834
          },
          "height": 32,
          "width": 80,
          "measured": {
            "width": 80,
            "height": 32
          },
          "draggable": false,
          "selectable": true,
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 193,
                  "y": 850
                },
                "relPosition": {
                  "x": 80,
                  "y": 16
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source"
              }
            ],
            "inputHandles": [],
            "outputHandles": [
              {
                "glbPosition": {
                  "x": 193,
                  "y": 850
                },
                "relPosition": {
                  "x": 80,
                  "y": 16
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source"
              }
            ],
            "outputConnector": {
              "glbPosition": {
                "x": 193,
                "y": 850
              },
              "relPosition": {
                "x": 80,
                "y": 16
              },
              "id": "output",
              "position": "right",
              "isConnectable": false,
              "type": "source"
            },
            "numericId": "8032614",
            "variable": {
              "name": "WARNING1",
              "class": "local",
              "type": {
                "definition": "base-type",
                "value": "bool"
              },
              "location": "%IX1.3",
              "initialValue": null,
              "documentation": "",
              "debug": false,
              "id": "broken-VARIABLE_f9ea6443-925e-4d3a-96ac-94587c697363"
            },
            "executionOrder": 0,
            "variant": "input",
            "block": {
              "id": "BLOCK_6319af59-59eb-4db0-8a0f-d546a14466e2",
              "handleId": "WARNING1",
              "variableType": {
                "name": "WARNING1",
                "class": "input",
                "type": {
                  "value": "BOOL",
                  "definition": "base-type"
                },
                "location": "",
                "initialValue": null,
                "documentation": "",
                "debug": false
              }
            },
            "draggable": false,
            "selectable": true,
            "deletable": false,
            "wrongVariable": true
          }
        },
        {
          "id": "VARIABLE_f4257a2f-b6d0-4865-89a7-e4418861a138",
          "type": "variable",
          "position": {
            "x": 33,
            "y": 874
          },
          "height": 32,
          "width": 80,
          "measured": {
            "width": 80,
            "height": 32
          },
          "draggable": false,
          "selectable": true,
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 193,
                  "y": 890
                },
                "relPosition": {
                  "x": 80,
                  "y": 16
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source"
              }
            ],
            "inputHandles": [],
            "outputHandles": [
              {
                "glbPosition": {
                  "x": 193,
                  "y": 890
                },
                "relPosition": {
                  "x": 80,
                  "y": 16
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source"
              }
            ],
            "outputConnector": {
              "glbPosition": {
                "x": 193,
                "y": 890
              },
              "relPosition": {
                "x": 80,
                "y": 16
              },
              "id": "output",
              "position": "right",
              "isConnectable": false,
              "type": "source"
            },
            "numericId": "5799007",
            "variable": {
              "name": "WARNING2",
              "class": "local",
              "type": {
                "definition": "base-type",
                "value": "bool"
              },
              "location": "%IX1.4",
              "initialValue": null,
              "documentation": "",
              "debug": false,
              "id": "broken-VARIABLE_f4257a2f-b6d0-4865-89a7-e4418861a138"
            },
            "executionOrder": 0,
            "variant": "input",
            "block": {
              "id": "BLOCK_6319af59-59eb-4db0-8a0f-d546a14466e2",
              "handleId": "WARNING2",
              "variableType": {
                "name": "WARNING2",
                "class": "input",
                "type": {
                  "value": "BOOL",
                  "definition": "base-type"
                },
                "location": "",
                "initialValue": null,
                "documentation": "",
                "debug": false
              }
            },
            "draggable": false,
            "selectable": true,
            "deletable": false,
            "wrongVariable": true
          }
        },
        {
          "id": "VARIABLE_1b494d90-596c-4a4f-b6c9-7aa77ae80149",
          "type": "variable",
          "position": {
            "x": 33,
            "y": 914
          },
          "height": 32,
          "width": 80,
          "measured": {
            "width": 80,
            "height": 32
          },
          "draggable": false,
          "selectable": true,
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 193,
                  "y": 930
                },
                "relPosition": {
                  "x": 80,
                  "y": 16
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source"
              }
            ],
            "inputHandles": [],
            "outputHandles": [
              {
                "glbPosition": {
                  "x": 193,
                  "y": 930
                },
                "relPosition": {
                  "x": 80,
                  "y": 16
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source"
              }
            ],
            "outputConnector": {
              "glbPosition": {
                "x": 193,
                "y": 930
              },
              "relPosition": {
                "x": 80,
                "y": 16
              },
              "id": "output",
              "position": "right",
              "isConnectable": false,
              "type": "source"
            },
            "numericId": "8073329",
            "variable": {
              "name": "WARNING3",
              "class": "local",
              "type": {
                "definition": "base-type",
                "value": "bool"
              },
              "location": "%IX1.5",
              "initialValue": null,
              "documentation": "",
              "debug": false,
              "id": "broken-VARIABLE_1b494d90-596c-4a4f-b6c9-7aa77ae80149"
            },
            "executionOrder": 0,
            "variant": "input",
            "block": {
              "id": "BLOCK_6319af59-59eb-4db0-8a0f-d546a14466e2",
              "handleId": "WARNING3",
              "variableType": {
                "name": "WARNING3",
                "class": "input",
                "type": {
                  "value": "BOOL",
                  "definition": "base-type"
                },
                "location": "",
                "initialValue": null,
                "documentation": "",
                "debug": false
              }
            },
            "draggable": false,
            "selectable": true,
            "deletable": false,
            "wrongVariable": true
          }
        },
        {
          "id": "VARIABLE_5dfe1372-caef-4339-af79-a71774205191",
          "type": "variable",
          "position": {
            "x": 33,
            "y": 954
          },
          "height": 32,
          "width": 80,
          "measured": {
            "width": 80,
            "height": 32
          },
          "draggable": false,
          "selectable": true,
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 193,
                  "y": 970
                },
                "relPosition": {
                  "x": 80,
                  "y": 16
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source"
              }
            ],
            "inputHandles": [],
            "outputHandles": [
              {
                "glbPosition": {
                  "x": 193,
                  "y": 970
                },
                "relPosition": {
                  "x": 80,
                  "y": 16
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source"
              }
            ],
            "outputConnector": {
              "glbPosition": {
                "x": 193,
                "y": 970
              },
              "relPosition": {
                "x": 80,
                "y": 16
              },
              "id": "output",
              "position": "right",
              "isConnectable": false,
              "type": "source"
            },
            "numericId": "9260058",
            "variable": {
              "name": "TEMPERATURE",
              "class": "local",
              "type": {
                "definition": "base-type",
                "value": "real"
              },
              "location": "%MD0",
              "initialValue": null,
              "documentation": "",
              "debug": false,
              "id": "broken-VARIABLE_5dfe1372-caef-4339-af79-a71774205191"
            },
            "executionOrder": 0,
            "variant": "input",
            "block": {
              "id": "BLOCK_6319af59-59eb-4db0-8a0f-d546a14466e2",
              "handleId": "TEMPERATURE",
              "variableType": {
                "name": "TEMPERATURE",
                "class": "input",
                "type": {
                  "value": "REAL",
                  "definition": "base-type"
                },
                "location": "",
                "initialValue": null,
                "documentation": "",
                "debug": false
              }
            },
            "draggable": false,
            "selectable": true,
            "deletable": false,
            "wrongVariable": true
          }
        },
        {
          "id": "VARIABLE_61a6b1b8-3d20-4f63-bfae-a5275c7be1c4",
          "type": "variable",
          "position": {
            "x": 33,
            "y": 994
          },
          "height": 32,
          "width": 80,
          "measured": {
            "width": 80,
            "height": 32
          },
          "draggable": false,
          "selectable": true,
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 193,
                  "y": 1010
                },
                "relPosition": {
                  "x": 80,
                  "y": 16
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source"
              }
            ],
            "inputHandles": [],
            "outputHandles": [
              {
                "glbPosition": {
                  "x": 193,
                  "y": 1010
                },
                "relPosition": {
                  "x": 80,
                  "y": 16
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source"
              }
            ],
            "outputConnector": {
              "glbPosition": {
                "x": 193,
                "y": 1010
              },
              "relPosition": {
                "x": 80,
                "y": 16
              },
              "id": "output",
              "position": "right",
              "isConnectable": false,
              "type": "source"
            },
            "numericId": "3515069",
            "variable": {
              "name": "PRESSURE",
              "class": "local",
              "type": {
                "definition": "base-type",
                "value": "real"
              },
              "location": "%MD2",
              "initialValue": null,
              "documentation": "",
              "debug": false,
              "id": "broken-VARIABLE_61a6b1b8-3d20-4f63-bfae-a5275c7be1c4"
            },
            "executionOrder": 0,
            "variant": "input",
            "block": {
              "id": "BLOCK_6319af59-59eb-4db0-8a0f-d546a14466e2",
              "handleId": "PRESSURE",
              "variableType": {
                "name": "PRESSURE",
                "class": "input",
                "type": {
                  "value": "REAL",
                  "definition": "base-type"
                },
                "location": "",
                "initialValue": null,
                "documentation": "",
                "debug": false
              }
            },
            "draggable": false,
            "selectable": true,
            "deletable": false,
            "wrongVariable": true
          }
        }
      ],
      "edges": [
        {
          "id": "e_left-rail-rung_main_67f36d52-8664-4367-863a-8cd20d62fe39_BLOCK_6319af59-59eb-4db0-8a0f-d546a14466e2__left-rail_EN",
          "source": "left-rail-rung_main_67f36d52-8664-4367-863a-8cd20d62fe39",
          "sourceHandle": "left-rail",
          "target": "BLOCK_6319af59-59eb-4db0-8a0f-d546a14466e2",
          "targetHandle": "EN"
        },
        {
          "id": "e_BLOCK_6319af59-59eb-4db0-8a0f-d546a14466e2_right-rail-rung_main_67f36d52-8664-4367-863a-8cd20d62fe39__ENO_right-rail",
          "source": "BLOCK_6319af59-59eb-4db0-8a0f-d546a14466e2",
          "sourceHandle": "ENO",
          "target": "right-rail-rung_main_67f36d52-8664-4367-863a-8cd20d62fe39",
          "targetHandle": "right-rail"
        },
        {
          "id": "e_VARIABLE_2370995e-91c9-4834-b386-e78552cf6422_BLOCK_6319af59-59eb-4db0-8a0f-d546a14466e2__output_DI1",
          "source": "VARIABLE_2370995e-91c9-4834-b386-e78552cf6422",
          "sourceHandle": "output",
          "target": "BLOCK_6319af59-59eb-4db0-8a0f-d546a14466e2",
          "targetHandle": "DI1"
        },
        {
          "id": "e_VARIABLE_9e03a923-8106-461b-99a6-5783e98ae98b_BLOCK_6319af59-59eb-4db0-8a0f-d546a14466e2__output_DI2",
          "source": "VARIABLE_9e03a923-8106-461b-99a6-5783e98ae98b",
          "sourceHandle": "output",
          "target": "BLOCK_6319af59-59eb-4db0-8a0f-d546a14466e2",
          "targetHandle": "DI2"
        },
        {
          "id": "e_VARIABLE_e32290db-0df4-4040-977d-78c5aa963ee0_BLOCK_6319af59-59eb-4db0-8a0f-d546a14466e2__output_DI3",
          "source": "VARIABLE_e32290db-0df4-4040-977d-78c5aa963ee0",
          "sourceHandle": "output",
          "target": "BLOCK_6319af59-59eb-4db0-8a0f-d546a14466e2",
          "targetHandle": "DI3"
        },
        {
          "id": "e_VARIABLE_287653f6-dd0d-44b1-a740-fd562e503663_BLOCK_6319af59-59eb-4db0-8a0f-d546a14466e2__output_DI4",
          "source": "VARIABLE_287653f6-dd0d-44b1-a740-fd562e503663",
          "sourceHandle": "output",
          "target": "BLOCK_6319af59-59eb-4db0-8a0f-d546a14466e2",
          "targetHandle": "DI4"
        },
        {
          "id": "e_VARIABLE_e9b6a398-0e50-4d01-a08d-263ef375e71f_BLOCK_6319af59-59eb-4db0-8a0f-d546a14466e2__output_DO1",
          "source": "VARIABLE_e9b6a398-0e50-4d01-a08d-263ef375e71f",
          "sourceHandle": "output",
          "target": "BLOCK_6319af59-59eb-4db0-8a0f-d546a14466e2",
          "targetHandle": "DO1"
        },
        {
          "id": "e_VARIABLE_a57eedb9-5f6c-4c80-abb4-5113ced535ea_BLOCK_6319af59-59eb-4db0-8a0f-d546a14466e2__output_DO2",
          "source": "VARIABLE_a57eedb9-5f6c-4c80-abb4-5113ced535ea",
          "sourceHandle": "output",
          "target": "BLOCK_6319af59-59eb-4db0-8a0f-d546a14466e2",
          "targetHandle": "DO2"
        },
        {
          "id": "e_VARIABLE_0a6ea569-b8ae-4b03-8b54-f92adfc346e0_BLOCK_6319af59-59eb-4db0-8a0f-d546a14466e2__output_DO3",
          "source": "VARIABLE_0a6ea569-b8ae-4b03-8b54-f92adfc346e0",
          "sourceHandle": "output",
          "target": "BLOCK_6319af59-59eb-4db0-8a0f-d546a14466e2",
          "targetHandle": "DO3"
        },
        {
          "id": "e_VARIABLE_d8746abb-716a-46f4-8f59-9402f6a639b5_BLOCK_6319af59-59eb-4db0-8a0f-d546a14466e2__output_DO4",
          "source": "VARIABLE_d8746abb-716a-46f4-8f59-9402f6a639b5",
          "sourceHandle": "output",
          "target": "BLOCK_6319af59-59eb-4db0-8a0f-d546a14466e2",
          "targetHandle": "DO4"
        },
        {
          "id": "e_VARIABLE_7da36e5c-e86f-4bed-9623-33056ace8b07_BLOCK_6319af59-59eb-4db0-8a0f-d546a14466e2__output_AI1",
          "source": "VARIABLE_7da36e5c-e86f-4bed-9623-33056ace8b07",
          "sourceHandle": "output",
          "target": "BLOCK_6319af59-59eb-4db0-8a0f-d546a14466e2",
          "targetHandle": "AI1"
        },
        {
          "id": "e_VARIABLE_59dc44bf-5f33-4d8d-97ee-280f20032536_BLOCK_6319af59-59eb-4db0-8a0f-d546a14466e2__output_AI2",
          "source": "VARIABLE_59dc44bf-5f33-4d8d-97ee-280f20032536",
          "sourceHandle": "output",
          "target": "BLOCK_6319af59-59eb-4db0-8a0f-d546a14466e2",
          "targetHandle": "AI2"
        },
        {
          "id": "e_VARIABLE_48b4b034-a342-4a3a-b18c-cbead430bc13_BLOCK_6319af59-59eb-4db0-8a0f-d546a14466e2__output_AO1",
          "source": "VARIABLE_48b4b034-a342-4a3a-b18c-cbead430bc13",
          "sourceHandle": "output",
          "target": "BLOCK_6319af59-59eb-4db0-8a0f-d546a14466e2",
          "targetHandle": "AO1"
        },
        {
          "id": "e_VARIABLE_88679a13-6368-4cba-8139-8f4064deedbb_BLOCK_6319af59-59eb-4db0-8a0f-d546a14466e2__output_AO2",
          "source": "VARIABLE_88679a13-6368-4cba-8139-8f4064deedbb",
          "sourceHandle": "output",
          "target": "BLOCK_6319af59-59eb-4db0-8a0f-d546a14466e2",
          "targetHandle": "AO2"
        },
        {
          "id": "e_VARIABLE_784fb98c-10ed-4c2b-b7e2-501b044c96f8_BLOCK_6319af59-59eb-4db0-8a0f-d546a14466e2__output_EC11_BUTTON",
          "source": "VARIABLE_784fb98c-10ed-4c2b-b7e2-501b044c96f8",
          "sourceHandle": "output",
          "target": "BLOCK_6319af59-59eb-4db0-8a0f-d546a14466e2",
          "targetHandle": "EC11_BUTTON"
        },
        {
          "id": "e_VARIABLE_b4a0fa70-f068-483c-829d-91e378be9c08_BLOCK_6319af59-59eb-4db0-8a0f-d546a14466e2__output_EC11_A",
          "source": "VARIABLE_b4a0fa70-f068-483c-829d-91e378be9c08",
          "sourceHandle": "output",
          "target": "BLOCK_6319af59-59eb-4db0-8a0f-d546a14466e2",
          "targetHandle": "EC11_A"
        },
        {
          "id": "e_VARIABLE_300c08d6-c7d6-4c6e-9433-60c75a834116_BLOCK_6319af59-59eb-4db0-8a0f-d546a14466e2__output_EC11_B",
          "source": "VARIABLE_300c08d6-c7d6-4c6e-9433-60c75a834116",
          "sourceHandle": "output",
          "target": "BLOCK_6319af59-59eb-4db0-8a0f-d546a14466e2",
          "targetHandle": "EC11_B"
        },
        {
          "id": "e_VARIABLE_585147a6-e4e1-4b07-9e2b-2124314279cc_BLOCK_6319af59-59eb-4db0-8a0f-d546a14466e2__output_BOOT",
          "source": "VARIABLE_585147a6-e4e1-4b07-9e2b-2124314279cc",
          "sourceHandle": "output",
          "target": "BLOCK_6319af59-59eb-4db0-8a0f-d546a14466e2",
          "targetHandle": "BOOT"
        },
        {
          "id": "e_VARIABLE_49088516-637e-4739-a6c3-0bb2e5430566_BLOCK_6319af59-59eb-4db0-8a0f-d546a14466e2__output_ALARM1",
          "source": "VARIABLE_49088516-637e-4739-a6c3-0bb2e5430566",
          "sourceHandle": "output",
          "target": "BLOCK_6319af59-59eb-4db0-8a0f-d546a14466e2",
          "targetHandle": "ALARM1"
        },
        {
          "id": "e_VARIABLE_ec96d20e-ac6e-48ce-ab91-6edf603f8cf9_BLOCK_6319af59-59eb-4db0-8a0f-d546a14466e2__output_ALARM2",
          "source": "VARIABLE_ec96d20e-ac6e-48ce-ab91-6edf603f8cf9",
          "sourceHandle": "output",
          "target": "BLOCK_6319af59-59eb-4db0-8a0f-d546a14466e2",
          "targetHandle": "ALARM2"
        },
        {
          "id": "e_VARIABLE_04d08680-4868-42c9-a033-a85a5a0c02e3_BLOCK_6319af59-59eb-4db0-8a0f-d546a14466e2__output_ALARM3",
          "source": "VARIABLE_04d08680-4868-42c9-a033-a85a5a0c02e3",
          "sourceHandle": "output",
          "target": "BLOCK_6319af59-59eb-4db0-8a0f-d546a14466e2",
          "targetHandle": "ALARM3"
        },
        {
          "id": "e_VARIABLE_f9ea6443-925e-4d3a-96ac-94587c697363_BLOCK_6319af59-59eb-4db0-8a0f-d546a14466e2__output_WARNING1",
          "source": "VARIABLE_f9ea6443-925e-4d3a-96ac-94587c697363",
          "sourceHandle": "output",
          "target": "BLOCK_6319af59-59eb-4db0-8a0f-d546a14466e2",
          "targetHandle": "WARNING1"
        },
        {
          "id": "e_VARIABLE_f4257a2f-b6d0-4865-89a7-e4418861a138_BLOCK_6319af59-59eb-4db0-8a0f-d546a14466e2__output_WARNING2",
          "source": "VARIABLE_f4257a2f-b6d0-4865-89a7-e4418861a138",
          "sourceHandle": "output",
          "target": "BLOCK_6319af59-59eb-4db0-8a0f-d546a14466e2",
          "targetHandle": "WARNING2"
        },
        {
          "id": "e_VARIABLE_1b494d90-596c-4a4f-b6c9-7aa77ae80149_BLOCK_6319af59-59eb-4db0-8a0f-d546a14466e2__output_WARNING3",
          "source": "VARIABLE_1b494d90-596c-4a4f-b6c9-7aa77ae80149",
          "sourceHandle": "output",
          "target": "BLOCK_6319af59-59eb-4db0-8a0f-d546a14466e2",
          "targetHandle": "WARNING3"
        },
        {
          "id": "e_VARIABLE_5dfe1372-caef-4339-af79-a71774205191_BLOCK_6319af59-59eb-4db0-8a0f-d546a14466e2__output_TEMPERATURE",
          "source": "VARIABLE_5dfe1372-caef-4339-af79-a71774205191",
          "sourceHandle": "output",
          "target": "BLOCK_6319af59-59eb-4db0-8a0f-d546a14466e2",
          "targetHandle": "TEMPERATURE"
        },
        {
          "id": "e_VARIABLE_61a6b1b8-3d20-4f63-bfae-a5275c7be1c4_BLOCK_6319af59-59eb-4db0-8a0f-d546a14466e2__output_PRESSURE",
          "source": "VARIABLE_61a6b1b8-3d20-4f63-bfae-a5275c7be1c4",
          "sourceHandle": "output",
          "target": "BLOCK_6319af59-59eb-4db0-8a0f-d546a14466e2",
          "targetHandle": "PRESSURE"
        }
      ]
    }
  ]
}
END_PROGRAM