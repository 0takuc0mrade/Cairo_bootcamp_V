#[cfg(test)]
mod tests{
    //implement a basic subtraction algorithm
    //so I decided to uses unsigned integers and arrays
    fn subtract(x: u32, y: u32) -> u32 {
        x - y
    }
    fn add(x: u32, y: u32) -> u32 {
        x + y
    }
    fn sub_array(arr: @Array<u32>) -> u32 {

        if arr.is_empty() {
            return 0;
        }
        let mut diff: u32= *arr[0];
        let mut sum = 0;

        for  i in 1..arr.len(){
           sum = add(sum , *arr[i]);
        }

        let ans = diff - sum;
        ans
    }
    #[test]
    fn test_sub_array(){
        let arr: Array<u32> = array![100, 10, 20, 5];
        let diff = sub_array(@arr);

        assert!(diff == 65, "Bad logic");
    }
}