({
    addCSS: function(cmp, event) {
        var cmpDiv = cmp.find('button1');
        $A.util.addClass(cmpDiv, 'changeStyle');
    },
    removeCSS: function(cmp, event) {
        var cmpDiv = cmp.find('button2');
        $A.util.removeClass(cmpDiv, 'changeStyle');
    }  
})