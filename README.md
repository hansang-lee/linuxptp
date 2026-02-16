# Install
Make sure all shell script files are executable
```
$ sudo chmod +x *.sh
```
Configure [config.json](config.json)
```
{
  "linuxptp": {
    "online": false,
    "version": "3.1.1",
    "interface": "eth0",
    "priority": 10
  }
}
```
Run [setup.sh](setup.sh)
```
$ ./setup.sh
```

## Configuration Parameters

<table>

<!-- header -->
<tr>
    <td>No.</td>
    <td>Configuration Parameter</td>
    <td>Default Value</td>
    <td>Description</td>
</tr>

<!-- contents -->
<tr>
    <td>1</td>
    <td>clientOnly</td>
    <td>0</td>
    <td>The local clock is a client-only clock if enabled (1).
    <br>The default is disabled (0).</br>
    </td>
</tr>

<tr>
    <td>2</td>
    <td>clockAccuracy</td>
    <td>0xFE</td>
    <td>Used in the PTP server selection algorithm.
    </td>
</tr>

<tr>
    <td>3</td>
    <td>clockClass</td>
    <td>248</td>
    <td>Denotes the traceability of the time distributed by the grandmaster clock.
    </td>
</tr>

<tr>
    <td>4</td>
    <td>dataset_comparison</td>
    <td>ieee1588</td>
    <td>Specifies the method used when comparing data sets during the Best Master Clock Algorithm. Possible values are ieee1588 andG.8275.x.
    </td>
</tr>

<tr>
    <td>5</td>
    <td>domainNumber</td>
    <td>0</td>
    <td>The domain attribute of the local clock.
    </td>
</tr>

<tr>
    <td>6</td>
    <td>dscp_event</td>
    <td>0</td>
    <td>Defines the Differentiated Services Codepoint (DSCP) to be used for PTP event messages. Must be a value between 0 and 63. There are several media streaming standards that require specific values for this option.
    </td>
</tr>

<tr>
    <td>7</td>
    <td>dscp_general</td>
    <td>0</td>
    <td>Defines the Differentiated Services Codepoint (DSCP) to be used for PTP general messages. Must be a value between 0 and 63. There are several media streaming standards that recommend specific values for this option.
    </td>
</tr>

<tr>
    <td>8</td>
    <td>free_running</td>
    <td>0</td>
    <td>1: Don’t adjust the local clock (enabled).
    <br>0: Disabled.</br>
    </td>
</tr>

<tr>
    <td>9</td>
    <td>freq_est_interval</td>
    <td>1</td>
    <td>The time interval over which is estimated the ratio of the local and peer clock frequencies. It is specified as a power of two in seconds. The default is 2 seconds (1).
    </td>
</tr>

<tr>
    <td>10</td>
    <td>G.8275.defaultDS.localPriority</td>
    <td>128</td>
    <td>The Telecom profiles (ITU-T G.8275.1 and G.8275.2) specify an alternate Best Master Clock Algorithm with a unique data set comparison algorithm. The value of this option is associated with the local clock and is used as a tie breaker whenever clockClass, clockAccuracy, offsetScaledLogVariance, and priority2 are equal. This option is only used when dataset_comparison is set to G.8275.x.
    </td>
</tr>

<tr>
    <td>11</td>
    <td>maxStepsRemoved</td>
    <td>255</td>
    <td>When using this option, if the value of stepsRemoved of an Announce message is greater than or equal to the value of maxStepsRemoved the Announce message is not considered in the operation of the BMCA.
    </td>
</tr>

<tr>
    <td>12</td>
    <td>offsetScaledLogVariance</td>
    <td>0xFFFF</td>
    <td>Characterizes the stability of the clock.
    </td>
</tr>

<tr>
    <td>13</td>
    <td>priority1</td>
    <td>128</td>
    <td>The priority1 attribute of the local clock used in the PTP server selection algorithm, lower values take precedence. Must be in the range 0 to 255.
    </td>
</tr>

<tr>
    <td>14</td>
    <td>priority2</td>
    <td>128</td>
    <td>The priority2 attribute of the local clock used in the PTP server selection algorithm, lower values take precedence. Must be in the range 0 to 255.
    </td>
</tr>

<tr>
    <td>15</td>
    <td>socket_priority</td>
    <td>0</td>
    <td>Configure the SO_PRIORITY of sockets to route ptp4l traffic using Linux qdiscs for traffic shaping. This option is only available with the IEEE 802.3 transport and is silently ignored when using UDP. Must be in the range of 0 to 15.
    </td>
</tr>

<tr>
    <td>16</td>
    <td>twoStepFlag</td>
    <td>1</td>
    <td>1: Enable two-step mode for sync messages.
    <br>0: One-step mode can be used only with hardware time stamping.</br>
    </td>
</tr>

<tr>
    <td>17</td>
    <td>utc_offset</td>
    <td>37</td>
    <td>The current offset between TAI and UTC.
    </td>
</tr>

</table>
