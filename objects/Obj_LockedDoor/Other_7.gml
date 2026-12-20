finished_unlocking = true;

    if (instance_exists(key_id))
    {
        with (key_id)
        {
            instance_destroy();
        }
    }
		
instance_destroy();	
