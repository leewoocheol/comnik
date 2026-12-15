{
  "file": {
    "version": "1.0",
    "package": "attend",
    "name": "svcAttendSave",
    "alias": "svcAttendSave",
    "description": "[프로토타입] 출근/퇴근 기록 - DB 없이 서버의 지금 날짜·시각을 돌려준다. 저장은 하지 않는다"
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
      "alias": "기록 결과",
      "description": "[프로토타입] 저장 대신 지금 시각을 결과로 돌려준다",
      "target": "dsOutput",
      "actiontype": "addRow",
      "mapping": [
        { "column": "WORK_DATE", "value": "dateToText(currDate())" },
        { "column": "ATTEND_TYPE", "value": "#{dsInput.ATTEND_TYPE}" },
        { "column": "ATTEND_TIME", "value": "timeToText(currTime())" }
      ],
      "next": "End1",
      "position": { "x": 190, "y": 100 },
      "nodesize": { "width": 550, "height": 0 }
    },
    {
      "name": "End1",
      "type": "end",
      "alias": "End1",
      "description": "",
      "position": { "x": 800, "y": 215 }
    }
  ],
  "comments": [],
  "localvariables": { "variables": [], "datasets": [] },
  "request": {
    "variables": [],
    "datasets": [
      {
        "name": "dsInput",
        "description": "출근/퇴근 구분",
        "columns": [
          { "name": "ATTEND_TYPE", "type": "STRING", "datasize": 3, "tablename": "", "isconstant": false, "label": "구분" }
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
        "description": "기록 결과",
        "columns": [
          { "name": "WORK_DATE", "type": "STRING", "datasize": 10, "tablename": "", "isconstant": false, "label": "근무일" },
          { "name": "ATTEND_TYPE", "type": "STRING", "datasize": 3, "tablename": "", "isconstant": false, "label": "구분" },
          { "name": "ATTEND_TIME", "type": "STRING", "datasize": 8, "tablename": "", "isconstant": false, "label": "기록 시각" }
        ],
        "datasource": ""
      }
    ]
  },
  "_test": {
    "datasets": [
      { "name": "dsInput", "columns": [ { "name": "ATTEND_TYPE", "type": "STRING", "datasize": 3 } ], "rows": [ { "_RowType_": "N", "ATTEND_TYPE": "IN" } ] }
    ]
  }
}
