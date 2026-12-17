const ProjectM = (() => {
  const state = {};
  const listeners = {};
  
  const on = (event, callback) => {
    if (!listeners[event]) listeners[event] = [];
    listeners[event].push(callback);
  };
  
  const emit = (event, data) => {
    if (listeners[event]) {
      listeners[event].forEach(cb => cb(data));
    }
  };
  
  const setState = (key, value) => {
    state[key] = value;
    emit('stateChanged', { key, value });
  };
  
  return { on, emit, setState, getState: (key) => state[key] };
})();
