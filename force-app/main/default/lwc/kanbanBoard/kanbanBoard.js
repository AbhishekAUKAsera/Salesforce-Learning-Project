import { LightningElement, wire, track } from "lwc";
import getTasks from "@salesforce/apex/ProjectTaskController.getTasks";
import UpdateTaskStage from "@salesforce/apex/ProjectTaskController.UpdateTaskStage";
export default class KanbanBoard extends LightningElement {
  wiredTaskResult;
  @track stagesWithTasks = [];
  draggedTaskId;
  stages = ["To Do", "In Progress", "Done"];

  @wire(getTasks)
  wiredTasks(result) {
    this.wiredTaskResult = result;
    console.log("Project Task Result " + JSON.stringify(this.wiredTaskResult));
    const { data, error } = result;
    if (data) {
      /**
       *  [{"Id":"a2JdM0000002VR7UAM","Name":"Customize the Lightning web component","Stage__c":"To Do","Due_Date__c":"2026-02-26","OwnerId":"0055g00000DxyZPAAZ","Owner":{"Name":"Abhishek Kasera","Id":"0055g00000DxyZPAAZ"}}]
       */
      console.log("DATA " + JSON.stringify(data));
      this.groupTasks(data);
    } else if (error) {
      console.error(error);
    }
  }

  groupTasks(tasks) {
    //[{"Id":"a2JdM0000002VR7UAM","Name":"Customize the Lightning web component","Stage__c":"To Do","Due_Date__c":"2026-02-26","OwnerId":"0055g00000DxyZPAAZ","Owner":{"Name":"Abhishek Kasera","Id":"0055g00000DxyZPAAZ"}}]
    console.log("TASKS IN groupTasks " + JSON.stringify(tasks));
    this.stagesWithTasks = this.stages.map((stage) => {
      return {
        stage,
        tasks: tasks.filter((task) => task.Stage__c === stage)
      };
    });
    // [{"stage":"To Do","tasks":[{"Id":"a2JdM0000002VR7UAM","Name":"Customize the Lightning web component","Stage__c":"To Do","Due_Date__c":"2026-02-26","OwnerId":"0055g00000DxyZPAAZ","Owner":{"Name":"Abhishek Kasera","Id":"0055g00000DxyZPAAZ"}},{"Id":"a2JdM0000002rppUAA","Name":"Development","Stage__c":"To Do","Due_Date__c":"2026-06-25","OwnerId":"0055g00000DxyZPAAZ","Owner":{"Name":"Abhishek Kasera","Id":"0055g00000DxyZPAAZ"}},{"Id":"a2JdM0000002roDUAQ","Name":"Project Planning","Stage__c":"To Do","Due_Date__c":"2026-06-26","OwnerId":"0055g00000DxyZPAAZ","Owner":{"Name":"Abhishek Kasera","Id":"0055g00000DxyZPAAZ"}},{"Id":"a2JdM0000002rmbUAA","Name":"Analysis & Design","Stage__c":"To Do","Due_Date__c":"2026-06-30","OwnerId":"0055g00000DxyZPAAZ","Owner":{"Name":"Abhishek Kasera","Id":"0055g00000DxyZPAAZ"}},{"Id":"a2JdM0000002rt3UAA","Name":"Testing","Stage__c":"To Do","Due_Date__c":"2026-07-11","OwnerId":"0055g00000DxyZPAAZ","Owner":{"Name":"Abhishek Kasera","Id":"0055g00000DxyZPAAZ"}}]},{"stage":"In Progress","tasks":[{"Id":"a2JdM0000002rkzUAA","Name":"Requirement Gathering","Stage__c":"In Progress","Due_Date__c":"2026-06-26","OwnerId":"0055g00000DxyZPAAZ","Owner":{"Name":"Abhishek Kasera","Id":"0055g00000DxyZPAAZ"}}]},{"stage":"Done","tasks":[{"Id":"a2JdM0000002rrRUAQ","Name":"Data Management","Stage__c":"Done","Due_Date__c":"2026-06-24","OwnerId":"0055g00000DxyZPAAZ","Owner":{"Name":"Abhishek Kasera","Id":"0055g00000DxyZPAAZ"}}]}]
    console.log("STAGES WITH TASKS " + JSON.stringify(this.stagesWithTasks));
  }
  handleDragStart(event) {
    this.draggedTaskId = event.currentTarget.dataset.id;
    console.log("Dragged Task Id " + this.draggedTaskId);
  }
  handleDragOver(event) {
    event.preventDefault(); // allow drop
  }
  handleDrop(event) {
    event.preventDefault();
    const newStage = event.currentTarget.dataset.stage;
    console.log('NEW STAGE ' + newStage);
    if (this.draggedTaskId && newStage) {
      UpdateTaskStage({ TaskId: this.draggedTaskId, newStage: newStage })
        .then(() => {
          return refreshApex(this.wiredTaskResult);
        })
        .then(() => {
          console.log(`Task moved to ${newStage}`);
        })
        .catch((error) => {
          console.error("Error updating Task: " + error);
        });
    }
  }
}