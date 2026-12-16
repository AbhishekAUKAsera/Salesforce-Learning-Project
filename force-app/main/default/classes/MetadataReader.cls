public class MetadataReader {
    public static APIConfiguration__mdt getAPIConfig(string name){
        APIConfiguration__mdt objURLShortner = APIConfiguration__mdt.getInstance(name);
        return objURLShortner;
    }
}