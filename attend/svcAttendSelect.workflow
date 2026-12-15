{
  "file": {
    "version": "1.0",
    "package": "attend",
    "name": "svcAttendSelect",
    "alias": "svcAttendSelect",
    "description": "[프로토타입] 출퇴근 기록 조회 - DB 없이 가짜 행 3개를 돌려준다. 조회 조건은 아직 쓰지 않는다"
  },
  "workflow": [
    {
      "name": "start",
      "type": "start",
      "alias": "Start",
      "description": "",
      "next": "DatasetAction1",
      "position": { "x": 40, "y": 215 }
    },
    {
      "name": "DatasetAction1",
      "type": "dataset",
      "alias": "샘플 행 1 (오늘)",
      "description": "[프로토타입] 가짜 행",
      "target": "dsOutput",
      "actiontype": "addRow",
      "mapping": [
        { "column": "WORK_DATE", "value": "dateToText(currDate())" },
        { "column": "IN_TIME", "value": "'08:52:10'" },
        { "column": "OUT_TIME", "value": "" }
      ],
      "next": "DatasetAction2",
      "position": { "x": 190, "y": 100 },
      "nodesize": { "width": 550, "height": 0 }
    },
    {
      "name": "DatasetAction2",
      "type": "dataset",
      "alias": "샘플 행 2 (어제)",
      "description": "[프로토타입] 가짜 행",
      "target": "dsOutput",
      "actiontype": "addRow",
      "mapping": [
        { "column": "WORK_DATE", "value": "dateTimeToTextPattern(addDays(currDateTime(), -1), 'yyyy-MM-dd')" },
        { "column": "IN_TIME", "value": "'08:47:33'" },
        { "column": "OUT_TIME", "value": "'18:05:41'" }
      ],
      "next": "DatasetAction3",
      "position": { "x": 800, "y": 100 },
      "nodesize": { "width": 550, "height": 0 }
    },
    {
      "name": "DatasetAction3",
      "type": "dataset",
      "alias": "샘플 행 3 (그저께)",
      "description": "[프로토타입] 가짜 행",
      "target": "dsOutput",
      "actiontype": "addRow",
      "mapping": [
        { "column": "WORK_DATE", "value": "dateTimeToTextPattern(addDays(currDateTime(), -2), 'yyyy-MM-dd')" },
        { "column": "IN_TIME", "value": "'09:03:02'" },
        { "column": "OUT_TIME", "value": "'18:31:15'" }
      ],
      "next": "End1",
      "position": { "x": 1410, "y": 100 },
      "nodesize": { "width": 550, "height": 0 }
    },
    {
      "name": "End1",
      "type": "end",
      "alias": "End1",
      "description": "",
      "position": { "x": 2020, "y": 215 }
    }
  ],
  "comments": [],
  "localvariables": { "variables": [], "datasets": [] },
  "request": {
    "variables": [],
    "datasets": [
      {
        "name": "dsInput",
        "description": "조회 조건 (프로토타입에서는 쓰지 않음)",
        "columns": [
          { "name": "WORK_DATE_FROM", "type": "STRING", "datasize": 10, "tablename": "", "isconstant": false, "label": "근무일(부터)" },
          { "name": "WORK_DATE_TO", "type": "STRING", "datasize": 10, "tablename": "", "isconstant": false, "label": "근무일(까지)" }
        ],
        "datasource": ""
      }
    ]
  },
  "response": {
    "variables": [],
    "datasets": [
      {
        "name": "dsOutput",
        "description": "출퇴근 기록",
        "columns": [
          { "name": "WORK_DATE", "type": "STRING", "datasize": 10, "tablename": "", "isconstant": false, "label": "근무일" },
          { "name": "IN_TIME", "type": "STRING", "datasize": 8, "tablename": "", "isconstant": false, "label": "출근 시각" },
          { "name": "OUT_TIME", "type": "STRING", "datasize": 8, "tablename": "", "isconstant": false, "label": "퇴근 시각" }
        ],
        "datasource": ""
      }
    ]
  }
}
