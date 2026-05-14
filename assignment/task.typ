#import "region.typ": translate


#let task_counter_representation = 1
#let _task_counter = counter("template-task-counter")

#let task(
  // Task Number, if not set uses a counter start by default with 0, (see assignment.typ)
  // int
  no: none,
  // Task description
  // content
  description: none,
  content
) = context {
  let name = translate("Task") 
  let task_title = name + " " + _template_task_counter.display(task_counter_representation)
  text(size: 22pt, weight: "medium", task_title) 
  content
}