package Desease;

import java.util.*;
public class IteratorAlgo
{
    private char[] S; // INSTANCE VARIABLE
    private int count;
    String a1="";
    String a2="";
    String a3="";
    String a4="";
    String a5="";
    String a6="";
    String a7="";
    String a8="";
    String a9="";
    String a10="";
    
    public void PermutationIterative(String Word1, String Word2, String Word3, String Word4,String Word5, String Word6, String Word7, String Word8,String Word9,String Word10 ){ // CONSTRUCTOR
    	this.a1=Word1;
    	this.a2=Word2;
    	this.a3=Word3;
    	this.a4=Word4;
    	this.a5=Word5;
    	this.a6=Word6;
    	this.a7=Word7;
    	this.a8=Word8;
    	this.a9=Word9;
    	this.a10=Word10;
    	
    	permuteNext(Word1);
    	permuteNext(Word2);
    	permuteNext(Word3);
    	permuteNext(Word4);
    	//permuteNext(Word5);
    	permuteNext(Word6);
    	permuteNext(Word7);
    	permuteNext(Word8);
    	permuteNext(Word9);
    	permuteNext(Word10);
    	
    }
    
    public IteratorAlgo() {
    	
    	permuteNext(a1);
    
    }
    
    private void bubbleSort() {
		// TODO Auto-generated method stub
		
	}

	private String removeInvalid(String word) {
		// TODO Auto-generated method stub
		return null;
	}
	String bb="";
	private boolean permuteNext( String aa)
    {
		
		
		this.bb=aa;
        int i,j;
        i=bb.length()-2; // 1. STARTING FROM END FINDING i SUCH THAT S[i]<S[i+1]
        //while(i>=0 && S[i]>S[i+1])
            i--;
        if(i<0) // NO MORE PERMUTATIONS POSSIBLE
            return false;
        j=S.length-1; // 2. ITERATING BACK FINDING j S[j]>S[i]
        while((int)S[j]<(int)S[i])
            j--;
        char temp=S[i]; // 3. SWAPPING arr[i] AND arr[j]
        S[i]=S[j];
        S[j]=temp;
        int f=i+1,b=S.length-1; // 4. REVERSING ELEMENTS AFTER i
        while(f<b){
            temp=S[f];
            S[f++]=S[b];
            S[b--]=temp;
        }
        return true;
    }
}
