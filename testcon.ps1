test-connection 8.8.8.8 -buffersize 64 -repeat | 
  % {add-member -membertype noteproperty -name Time -value (get-date) -inputobject $_ -PassThru} | 
  select ping,time,source,address,latency,buffersize,status | format-table
