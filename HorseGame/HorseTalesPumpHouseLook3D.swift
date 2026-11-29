import SceneKit
import UIKit

/// Soft HT pump-house accents near well — pump jack, cistern, pipes, valves, tools.
/// Sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesPumpHouseLook3D {

    static func applyAll(on root: SCNNode) {
        addPumpJack(on: root)
        addCistern(on: root)
        addPipeRun(on: root)
        addValveWheel(on: root)
        addPressureGauge(on: root)
        addToolBoard(on: root)
        addHoseReel(on: root)
        addWellCap(on: root)
        addSpillBasin(on: root)
        addMotorHousing(on: root)
        addFilterCanister(on: root)
        addPrimerCup(on: root)
        polishPumpHouseMaterials(on: root)
    }

    private static func addPumpJack(on root: SCNNode) {
        if root.childNode(withName: "htPumpJack", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPumpJack"
        let p = WorldCoords3D.place(.well)
        let jack = GeometryKit3D.ranchPumpJack()
        jack.position = SCNVector3(p.x + 3.0, 0, p.z + 2.0)
        group.addChildNode(jack); root.addChildNode(group)
    }

    private static func addCistern(on root: SCNNode) {
        if root.childNode(withName: "htCistern", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCistern"
        let p = WorldCoords3D.place(.well)
        let cistern = GeometryKit3D.ranchCistern()
        cistern.position = SCNVector3(p.x + 4.5, 0, p.z + 1.0)
        group.addChildNode(cistern); root.addChildNode(group)
    }

    private static func addPipeRun(on root: SCNNode) {
        if root.childNode(withName: "htPipeRun", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPipeRun"
        let p = WorldCoords3D.place(.well)
        let pipes = GeometryKit3D.pumpPipeRun()
        pipes.position = SCNVector3(p.x + 3.5, 0.4, p.z + 1.5)
        group.addChildNode(pipes); root.addChildNode(group)
    }

    private static func addValveWheel(on root: SCNNode) {
        if root.childNode(withName: "htValveWheel", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htValveWheel"
        let p = WorldCoords3D.place(.well)
        let valve = GeometryKit3D.pumpValveWheel()
        valve.position = SCNVector3(p.x + 3.2, 0.6, p.z + 1.8)
        group.addChildNode(valve); root.addChildNode(group)
    }

    private static func addPressureGauge(on root: SCNNode) {
        if root.childNode(withName: "htPressureGauge", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPressureGauge"
        let p = WorldCoords3D.place(.well)
        let gauge = GeometryKit3D.pumpPressureGauge()
        gauge.position = SCNVector3(p.x + 3.0, 0.9, p.z + 2.2)
        group.addChildNode(gauge); root.addChildNode(group)
    }

    private static func addToolBoard(on root: SCNNode) {
        if root.childNode(withName: "htPumpTools", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPumpTools"
        let p = WorldCoords3D.place(.well)
        let board = GeometryKit3D.pumpToolBoard()
        board.position = SCNVector3(p.x + 2.0, 1.0, p.z + 2.5)
        group.addChildNode(board); root.addChildNode(group)
    }

    private static func addHoseReel(on root: SCNNode) {
        if root.childNode(withName: "htHoseReel", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHoseReel"
        let p = WorldCoords3D.place(.well)
        let reel = GeometryKit3D.pumpHoseReel()
        reel.position = SCNVector3(p.x + 5.0, 0, p.z + 2.5)
        group.addChildNode(reel); root.addChildNode(group)
    }

    private static func addWellCap(on root: SCNNode) {
        if root.childNode(withName: "htWellCap", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWellCap"
        let p = WorldCoords3D.place(.well)
        let cap = GeometryKit3D.wellHeadCap()
        cap.position = SCNVector3(p.x + 2.5, 0, p.z + 1.2)
        group.addChildNode(cap); root.addChildNode(group)
    }

    private static func addSpillBasin(on root: SCNNode) {
        if root.childNode(withName: "htSpillBasin", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSpillBasin"
        let p = WorldCoords3D.place(.well)
        let basin = GeometryKit3D.pumpSpillBasin()
        basin.position = SCNVector3(p.x + 3.5, 0, p.z + 2.8)
        group.addChildNode(basin); root.addChildNode(group)
    }

    private static func addMotorHousing(on root: SCNNode) {
        if root.childNode(withName: "htPumpMotor", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPumpMotor"
        let p = WorldCoords3D.place(.well)
        let motor = GeometryKit3D.pumpMotorHousing()
        motor.position = SCNVector3(p.x + 3.8, 0, p.z + 2.0)
        group.addChildNode(motor); root.addChildNode(group)
    }

    private static func addFilterCanister(on root: SCNNode) {
        if root.childNode(withName: "htFilterCan", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFilterCan"
        let p = WorldCoords3D.place(.well)
        let can = GeometryKit3D.pumpFilterCanister()
        can.position = SCNVector3(p.x + 4.2, 0, p.z + 2.8)
        group.addChildNode(can); root.addChildNode(group)
    }

    private static func addPrimerCup(on root: SCNNode) {
        if root.childNode(withName: "htPrimerCup", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPrimerCup"
        let p = WorldCoords3D.place(.well)
        let cup = GeometryKit3D.pumpPrimerCup()
        cup.position = SCNVector3(p.x + 2.8, 0.5, p.z + 2.0)
        group.addChildNode(cup); root.addChildNode(group)
    }

    private static func polishPumpHouseMaterials(on root: SCNNode) {
        let names = [
            "htPumpJack", "htCistern", "htPipeRun", "htValveWheel",
            "htPressureGauge", "htPumpTools", "htHoseReel", "htWellCap",
            "htSpillBasin", "htPumpMotor", "htFilterCan", "htPrimerCup",
        ]
        for name in names {
            guard let node = root.childNode(withName: name, recursively: false) else { continue }
            node.enumerateChildNodes { child, _ in
                guard let geo = child.geometry else { return }
                for mat in geo.materials {
                    let n = (child.name ?? "").lowercased()
                    if n.contains("pipe") || n.contains("valve") || n.contains("metal") {
                        mat.roughness.contents = NSNumber(value: 0.55)
                        mat.metalness.contents = NSNumber(value: 0.3)
                    } else {
                        mat.roughness.contents = NSNumber(value: 0.88)
                        mat.metalness.contents = NSNumber(value: 0.05)
                    }
                }
            }
        }
    }
}
