

module SpamFilter
{
    features Types
    {
        object SpamFilter;

        abstract type Classification : Enumeration;
            object Classification::Spam : Classification;
            object Classification::Ham : Classification;
            object Classification::Unsure : Classification;

        type Scope = Float;

        type WordFeature;
    }

    features Fields
    {
        field MaxHamScore( SpamFilter ) : Score = .4;
        field MinSpamScore( SpamFilter ) : Score = .6;
        field TotalSpams( SpamFilter ) : Count;
        field TotalHams( SpamFilter ) : Count;
        field FeatureDatabase( SpamFilter ) : Map< String, WordFeature >;

        field Word( WordFeature ) : String;
        field SpamCount( WordFeature ) : Count;
        field HamCount( WordFeature ) : Count;
    }

    features Methods
    {
        method Classify( InputStream< Character > ) : Classification
        {
            return ExtractFeatures( InputStream ).Score.Classification; 
        }

        method Classification( Score ) : Classification
        {
            if ( Score <= SpamFilter.MaxHamScore )
                return Classification::Ham;

            if ( Score >= SpamFilter.MinSpamScore )
                return Classification::Spam;

            return Classification::Unsure;
        }

        method ExtractFeatures( Text ) : 
    }
}



public enum Classification
{
    Unsure,
    Spam,
    Ham
}

public interface ISpamFilter
{
    Classification Classify( Stream stream );
}

public class SpamFilter
    : ISpamFilter
{
    public Classification Classify( Stream stream )
    {

    }
}
