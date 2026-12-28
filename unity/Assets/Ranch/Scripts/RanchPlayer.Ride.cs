using System.Collections.Generic;
using UnityEngine;

namespace Ranch
{
    /// <summary>The City Wheel and the Carousel (user, Dec 27, 2026, B1816: "can't get tickets to get on Ferris wheel", "Carousel should
    /// also sell tickets and spin and be able to get on"). Buy a ticket at the counter, go to the deck or the carousel's floor and get
    /// on: the ride stops for you, you sit down in a car or astride a horse, and off it goes. It ends by itself after two turns of the
    /// wheel or six of the carousel; Get off ends it sooner, at the wheel's next time at the deck. The rides are World.WorldRide.</summary>
    public partial class RanchPlayer
    {
        public const int RideTicket = 5;
        const float WheelTurns = 2f, CarouselTurns = 6f;

        enum RideState { None, Waiting, GettingOn, Riding, Stopping, GettingOff }

        readonly List<World.WorldRide> tickets = new List<World.WorldRide>();
        World.WorldRide ride, rideNear;
        RideState rideState;
        int rideSeat;
        float rideLook, rideClock, rideUntil, rideFloor, carriedFrom;
        bool rideBooth, rideGate;
        World.WorldRide carriedBy;
        Vector3 rideFrom, rideLast, rideHips;

        /// <summary>In a car of the wheel or on a carousel horse (or on the way there and back).</summary>
        public bool OnRide => rideState >= RideState.GettingOn;
        bool RideWheel => OnRide && ride != null && ride.wheel;
        bool RideHorse => OnRide && ride != null && !ride.wheel;

        /// <summary>Looks for a ride a few times a second, and keeps the one you called waiting for you.</summary>
        void UpdateRide()
        {
            if (Time.time >= rideLook)
            {
                rideLook = Time.time + 0.2f;
                rideNear = World.WorldRide.Near(transform.position);
                rideBooth = rideNear != null && rideNear.AtCounter(transform.position);
                rideGate = rideNear != null && !rideBooth && rideNear.AtBoarding(transform.position);
            }
            // The carousel's floor takes you along.
            if (rideNear != null && body.enabled && !jumping && rideNear.Carries(transform.position))
            {
                if (carriedBy == rideNear && carriedFrom != rideNear.angle)
                {
                    float gone = rideNear.angle - carriedFrom;
                    if (Mathf.Abs(gone) < 30f)
                    {
                        body.Move(rideNear.Carried(transform.position, carriedFrom, rideNear.angle));
                        yaw -= gone;
                        ApplyLook();
                    }
                }
                carriedBy = rideNear;
                carriedFrom = rideNear.angle;
            }
            else carriedBy = null;
            if (rideState != RideState.Waiting) return;
            if (ride == null || !ride.isActiveAndEnabled || sitting || leading != null || !ride.AtBoarding(transform.position, 1.5f))
            {
                LeaveRide();                                          // walked away: it goes on without you, and you keep the ticket
                return;
            }
            if (!ride.Standing) return;
            if (!ride.wheel) rideSeat = ride.Nearest(transform.position);
            tickets.Remove(ride);
            rideState = RideState.GettingOn;
            rideClock = 0f;
            rideFrom = rideLast = transform.position;
            seatReady = false; jumping = false; hasMoved = true;
            velocity = Vector3.zero;
            fallSpeed = 0f;
            body.enabled = false;
            swingBehind = true; swingTo = 0f;
        }

        void AskRide()
        {
            if (!rideNear.Open) { Say(Economy.ShopHours.PlaceClosedLine(rideNear.model) ?? "It is closed now."); return; }
            if (!tickets.Contains(rideNear))
            {
                Say(rideNear.wheel ? "You need a ticket. Buy one at the counter in the ticket hall." : "You need a ticket. Buy one at the striped booth.");
                return;
            }
            ride = rideNear;
            ride.busy = true;
            rideSeat = ride.Stop();
            rideState = RideState.Waiting;
            Say(ride.wheel ? "Here comes your car. Wait on the deck." : "The carousel is stopping for you. Stand by the horse you like.");
        }

        void LeaveRide()
        {
            if (ride != null) { ride.busy = false; ride.Go(); }
            ride = null;
            rideState = RideState.None;
        }

        /// <summary>One moment of the ride: getting on, going round, getting off.</summary>
        void RideStep(float dt)
        {
            // Carried somewhere else in the middle of it (the map), or the city is no longer there.
            if (ride == null || !ride.isActiveAndEnabled || (transform.position - rideLast).sqrMagnitude > 1f)
            {
                LeaveRide();
                body.enabled = true;
                return;
            }
            rideClock += dt;
            Vector3 hips = ride.Seat(rideSeat, out rideFloor, out float face);
            // You sit over the floor the seat stands on; astride a horse your place is under the saddle.
            Vector3 at = new Vector3(hips.x, rideFloor, hips.z);
            const float On = 0.9f, Off = 0.8f;
            if (rideState == RideState.GettingOn)
            {
                float k = Mathf.SmoothStep(0f, 1f, rideClock / On);
                at = Vector3.Lerp(rideFrom, at, k) + Vector3.up * (Mathf.Sin(k * Mathf.PI) * (ride.wheel ? 0.12f : 0.35f));
                hips = Vector3.Lerp(rideFrom + Vector3.up * 0.9f, hips, k);
                yaw = Mathf.MoveTowardsAngle(yaw, face, 260f * dt);
                if (rideClock >= On && ride.Standing)
                {
                    rideState = RideState.Riding;
                    rideUntil = ride.angle + 360f * (ride.wheel ? WheelTurns : CarouselTurns);
                    ride.Go();
                    Say(ride.wheel ? "Up you go! The view is best at the top." : "Hold on to the pole!");
                }
            }
            else if (rideState == RideState.GettingOff)
            {
                float k = Mathf.SmoothStep(0f, 1f, rideClock / Off);
                at = Vector3.Lerp(rideFrom, ride.Off(rideSeat), k) + Vector3.up * (Mathf.Sin(k * Mathf.PI) * (ride.wheel ? 0.12f : 0.35f));
                if (rideClock >= Off)
                {
                    transform.position = at + Vector3.up * 0.05f;
                    LeaveRide();
                    body.enabled = true;
                    fallSpeed = -1f;
                    rideLook = 0f;
                    seatCheckAt = Time.time + 0.6f;
                    swingBehind = true; swingTo = 0f;
                    return;
                }
            }
            else
            {
                yaw = Mathf.MoveTowardsAngle(yaw, face, 240f * dt);
                // The angle starts again after twenty turns: the end of the ride goes back with it.
                if (rideUntil - ride.angle > 3600f) rideUntil -= 7200f;
                if (rideState == RideState.Riding && ride.angle >= rideUntil - (ride.wheel ? 40f : 0f)) EndRide();
                if (rideState == RideState.Stopping && ride.Standing)
                {
                    rideState = RideState.GettingOff;
                    rideClock = 0f;
                    rideFrom = at;
                }
            }
            ApplyLook();
            rideHips = hips;
            transform.position = rideLast = at;
        }

        void EndRide()
        {
            ride.Stop(ride.wheel ? rideSeat : -1);
            rideState = RideState.Stopping;
        }

        bool RideFree => mount == null && !sitting && !Swimming && !sliding && !OnRide && nearHorse == null && nearStation == null && !RanchMap.IsOpen;
        bool TicketButton => RideFree && rideBooth && !tickets.Contains(rideNear);
        bool BoardButton => RideFree && rideGate && rideState == RideState.None && leading == null;
        bool OffButton => rideState == RideState.Riding && !RanchMap.IsOpen;

        void DrawRide()
        {
            if (TicketButton)
            {
                if (!RanchHud.Button(ActionRect(0), "Buy ticket", buttonStyle)) return;
                string shut = rideNear.Open ? null : Economy.ShopHours.PlaceClosedLine(rideNear.model);
                if (shut != null) { Say(shut); return; }
                if (!RanchWallet.Spend(RideTicket)) { Say("A ticket is " + RideTicket + " coins. You have " + RanchWallet.Coins + "."); return; }
                tickets.Add(rideNear);
                Say(rideNear.wheel ? "One ticket, " + RideTicket + " coins. The deck is out the back door: get on there."
                    : "One ticket, " + RideTicket + " coins. Step up onto the carousel and get on.");
            }
            else if (BoardButton)
            {
                if (RanchHud.Button(ActionRect(0), "Get on", buttonStyle)) AskRide();
            }
            else if (OffButton && RanchHud.Button(ActionRect(0), "Get off", buttonStyle))
            {
                bool wheel = ride.wheel;
                EndRide();
                Say(wheel ? "You get off when your car is down at the deck." : "The carousel is stopping.");
            }
        }

        bool OverRide(Vector2 gui) => (TicketButton || BoardButton || OffButton) && ActionRect(0).Contains(gui);
    }
}
