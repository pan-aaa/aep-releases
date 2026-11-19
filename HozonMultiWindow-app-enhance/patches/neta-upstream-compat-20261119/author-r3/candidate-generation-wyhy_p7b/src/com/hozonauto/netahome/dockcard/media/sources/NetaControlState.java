package com.hozonauto.netahome.dockcard.media.sources;

import android.media.MediaMetadata;
import android.media.Rating;
import android.os.Bundle;
import android.os.Parcel;

/** One trusted system MediaMetadata snapshot. Broadcast payloads never enter this type. */
final class NetaControlState {
    static final String PREFIX = "io.neta.music.metadata.";
    static final NetaControlState UNKNOWN = new NetaControlState(false, null, -1, -1, -1, null, false);
    final boolean protocol, busy;
    final String track, mode;
    final int favorite, repeat, shuffle;
    private NetaControlState(boolean protocol, String track, int favorite, int repeat, int shuffle,
                             String mode, boolean busy) {
        this.protocol=protocol; this.track=track; this.favorite=favorite; this.repeat=repeat;
        this.shuffle=shuffle; this.mode=mode; this.busy=busy;
    }
    NetaControlState busy(boolean value) { return new NetaControlState(protocol,track,favorite,repeat,shuffle,mode,value); }
    boolean canMode() { return protocol && mode!=null && !busy; }
    boolean canFavorite() { return protocol && track!=null && favorite>=0 && !busy; }
    static String nextMode(String value) {
        return "off".equals(value)?"all":"all".equals(value)?"one":"one".equals(value)?"shuffle":"shuffle".equals(value)?"off":null;
    }
    static boolean same(String a,String b) { return a==null?b==null:a.equals(b); }
    boolean sameValues(NetaControlState other) {
        return protocol==other.protocol && same(track,other.track) && favorite==other.favorite
                && repeat==other.repeat && shuffle==other.shuffle && same(mode,other.mode);
    }
    static NetaControlState read(MediaMetadata metadata) {
        if(metadata==null)return UNKNOWN;
        Parcel parcel=Parcel.obtain();
        try {
            // MediaMetadata has no public raw-value getter. Verify the Parcelable Bundle envelope
            // before using getLong: a wrong-typed numeric key otherwise silently becomes zero.
            metadata.writeToParcel(parcel,0);
            if(parcel.dataSize()>1048576)return UNKNOWN;
            parcel.setDataPosition(0);
            Bundle raw=parcel.readBundle(MediaMetadata.class.getClassLoader());
            if(raw==null || parcel.dataAvail()!=0 || number(metadata,raw,"VERSION",1,1)!=1)return UNKNOWN;
            int repeat=number(metadata,raw,"REPEAT_MODE",0,2);
            int shuffle=number(metadata,raw,"SHUFFLE_ENABLED",0,1);
            Object value=raw.get(PREFIX+"PLAYBACK_MODE");
            String mode=value instanceof String?metadata.getString(PREFIX+"PLAYBACK_MODE"):null;
            String expected=shuffle==1?"shuffle":repeat==0?"off":repeat==1?"one":repeat==2?"all":null;
            if(repeat<0 || shuffle<0 || !same(expected,mode))mode=null;
            String track=metadata.getString(MediaMetadata.METADATA_KEY_MEDIA_ID);
            if(track==null || track.length()==0 || track.length()>512 || !track.equals(track.trim()))track=null;
            // Code9's actual Song.b -> MediaItem.mediaId -> legacy MEDIA_ID is provider:id.
            // Require both parts; do not fall back to display text or a broadcast-supplied identity.
            if(track!=null && (track.indexOf(':')<=0 || track.indexOf(':')==track.length()-1))track=null;
            if(track!=null)for(int i=0;i<track.length();i++)if(Character.isISOControl(track.charAt(i))){track=null;break;}
            int favorite=number(metadata,raw,"FAVORITE",0,1);
            boolean explicit=metadata.containsKey(PREFIX+"FAVORITE");
            Rating rating=metadata.getRating(MediaMetadata.METADATA_KEY_USER_RATING);
            int heart=rating!=null && rating.isRated() && rating.getRatingStyle()==Rating.RATING_HEART?(rating.hasHeart()?1:0):-1;
            if(explicit) { if(favorite<0 || heart>=0 && heart!=favorite)favorite=-1; }
            else favorite=heart;
            if(track==null)favorite=-1;
            return new NetaControlState(true,track,favorite,repeat,shuffle,mode,false);
        } catch(RuntimeException malformed) { return UNKNOWN; }
        finally { parcel.recycle(); }
    }
    private static int number(MediaMetadata metadata,Bundle raw,String suffix,int min,int max) {
        String key=PREFIX+suffix;
        if(!metadata.containsKey(key) || !(raw.get(key) instanceof Long))return -1;
        long value=metadata.getLong(key);
        return value>=min && value<=max?(int)value:-1;
    }
}
