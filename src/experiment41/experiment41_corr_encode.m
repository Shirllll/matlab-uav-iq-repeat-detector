function tokens=experiment41_corr_encode(parameters,x)
%EXPERIMENT41_CORR_ENCODE Shared Conv1D encoder, reusable per unique window.

x=dlarray(x,'SCB');
x=relu(dlconv(x,parameters.conv1_w,parameters.conv1_b, ...
    'Stride',4,'Padding','same'));
tokens=relu(dlconv(x,parameters.conv2_w,parameters.conv2_b, ...
    'Stride',4,'Padding','same'));
end
