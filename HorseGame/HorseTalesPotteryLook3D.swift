import SceneKit
import UIKit

/// Soft HT pottery-shed accents at Frank’s garden — kiln, wheel, clay bins, glaze jars, drying shelf.
/// Sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesPotteryLook3D {

    static func applyAll(on root: SCNNode) {
        addKiln(on: root)
        addPotterWheel(on: root)
        addClayBins(on: root)
        addGlazeJars(on: root)
        addDryingShelf(on: root)
        addGreenware(on: root)
        addWedgingTable(on: root)
        addAshGlazeBucket(on: root)
        addSlipCups(on: root)
        addWheelBats(on: root)
        addClayTools(on: root)
        addBisqueWare(on: root)
        addThrowingWater(on: root)
        addPugMill(on: root)
        polishPotteryMaterials(on: root)
    }

    // MARK: - Kiln

    /// Soft beehive kiln.
    private static func addKiln(on root: SCNNode) {
        if root.childNode(withName: "htKiln", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htKiln"
        let p = WorldCoords3D.place(.frankGarden)
        let kiln = GeometryKit3D.potteryKiln()
        kiln.position = SCNVector3(p.x + 4.0, 0, p.z - 3.0)
        group.addChildNode(kiln)
        root.addChildNode(group)
    }

    // MARK: - Wheel

    /// Soft potter’s wheel.
    private static func addPotterWheel(on root: SCNNode) {
        if root.childNode(withName: "htPotterWheel", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htPotterWheel"
        let p = WorldCoords3D.place(.frankGarden)
        let wheel = GeometryKit3D.potterWheel()
        wheel.position = SCNVector3(p.x + 2.5, 0, p.z - 1.5)
        group.addChildNode(wheel)
        root.addChildNode(group)
    }

    // MARK: - Clay bins

    /// Soft clay slip bins.
    private static func addClayBins(on root: SCNNode) {
        if root.childNode(withName: "htClayBins", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htClayBins"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let bin = GeometryKit3D.clayBin(index: i)
            bin.position = SCNVector3(p.x + 5.5 + Float(i) * 0.9, 0, p.z - 1.0)
            group.addChildNode(bin)
        }
        root.addChildNode(group)
    }

    // MARK: - Glaze jars

    /// Soft glaze jar shelf.
    private static func addGlazeJars(on root: SCNNode) {
        if root.childNode(withName: "htGlazeJars", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htGlazeJars"
        let p = WorldCoords3D.place(.frankGarden)
        let shelf = GeometryKit3D.glazeJarShelf()
        shelf.position = SCNVector3(p.x + 1.5, 1.2, p.z - 3.0)
        group.addChildNode(shelf)
        root.addChildNode(group)
    }

    // MARK: - Drying shelf

    /// Soft ware drying shelf.
    private static func addDryingShelf(on root: SCNNode) {
        if root.childNode(withName: "htDryingShelf", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htDryingShelf"
        let p = WorldCoords3D.place(.frankGarden)
        let shelf = GeometryKit3D.wareDryingShelf()
        shelf.position = SCNVector3(p.x + 3.5, 0, p.z - 4.0)
        group.addChildNode(shelf)
        root.addChildNode(group)
    }

    // MARK: - Greenware

    /// Soft greenware pots on ground.
    private static func addGreenware(on root: SCNNode) {
        if root.childNode(withName: "htGreenware", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htGreenware"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let pot = GeometryKit3D.greenwarePot(index: i)
            pot.position = SCNVector3(p.x + 2.0 + Float(i) * 0.45, 0, p.z - 2.5)
            group.addChildNode(pot)
        }
        root.addChildNode(group)
    }

    // MARK: - Wedging table

    /// Soft clay wedging table.
    private static func addWedgingTable(on root: SCNNode) {
        if root.childNode(withName: "htWedgingTable", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htWedgingTable"
        let p = WorldCoords3D.place(.frankGarden)
        let table = GeometryKit3D.pottingBench()
        table.position = SCNVector3(p.x + 1.0, 0, p.z - 1.0)
        group.addChildNode(table)
        root.addChildNode(group)
    }

    // MARK: - Ash glaze

    /// Soft ash-glaze bucket.
    private static func addAshGlazeBucket(on root: SCNNode) {
        if root.childNode(withName: "htAshGlaze", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htAshGlaze"
        let p = WorldCoords3D.place(.frankGarden)
        let bucket = GeometryKit3D.ranchBucket(
            color: UIColor(red: 0.4, green: 0.42, blue: 0.38, alpha: 1)
        )
        bucket.position = SCNVector3(p.x + 4.5, 0, p.z - 0.5)
        group.addChildNode(bucket)
        root.addChildNode(group)
    }


    // MARK: - Slip cups

    /// Soft slip-decorating cups on bench.
    private static func addSlipCups(on root: SCNNode) {
        if root.childNode(withName: "htSlipCups", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htSlipCups"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let cup = GeometryKit3D.slipCup(index: i)
            cup.position = SCNVector3(p.x + 0.7 + Float(i) * 0.28, 0.85, p.z - 1.1)
            group.addChildNode(cup)
        }
        root.addChildNode(group)
    }

    // MARK: - Bat pins

    /// Soft wheel bat / pins.
    private static func addWheelBats(on root: SCNNode) {
        if root.childNode(withName: "htWheelBats", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htWheelBats"
        let p = WorldCoords3D.place(.frankGarden)
        let stack = GeometryKit3D.wheelBatStack()
        stack.position = SCNVector3(p.x + 2.8, 0, p.z - 0.8)
        group.addChildNode(stack)
        root.addChildNode(group)
    }

    // MARK: - Clay tools

    /// Soft rib / wire / needle tool rack.
    private static func addClayTools(on root: SCNNode) {
        if root.childNode(withName: "htClayTools", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htClayTools"
        let p = WorldCoords3D.place(.frankGarden)
        let rack = GeometryKit3D.clayToolRack()
        rack.position = SCNVector3(p.x + 1.2, 0.9, p.z - 0.7)
        group.addChildNode(rack)
        root.addChildNode(group)
    }

    // MARK: - Bisque ware

    /// Soft bisque-fired pots waiting for glaze.
    private static func addBisqueWare(on root: SCNNode) {
        if root.childNode(withName: "htBisqueWare", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htBisqueWare"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let pot = GeometryKit3D.bisquePot(index: i)
            pot.position = SCNVector3(p.x + 3.2 + Float(i) * 0.4, 0, p.z - 3.4)
            group.addChildNode(pot)
        }
        root.addChildNode(group)
    }

    // MARK: - Water bucket

    /// Soft throwing-water bucket.
    private static func addThrowingWater(on root: SCNNode) {
        if root.childNode(withName: "htThrowingWater", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htThrowingWater"
        let p = WorldCoords3D.place(.frankGarden)
        let bucket = GeometryKit3D.ranchBucket(
            color: UIColor(red: 0.45, green: 0.5, blue: 0.55, alpha: 1)
        )
        bucket.position = SCNVector3(p.x + 2.2, 0, p.z - 1.2)
        group.addChildNode(bucket)
        root.addChildNode(group)
    }

    // MARK: - Pug mill

    /// Soft hand pug-mill / clay mixer.
    private static func addPugMill(on root: SCNNode) {
        if root.childNode(withName: "htPugMill", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htPugMill"
        let p = WorldCoords3D.place(.frankGarden)
        let mill = GeometryKit3D.pugMill()
        mill.position = SCNVector3(p.x + 5.8, 0, p.z - 2.5)
        group.addChildNode(mill)
        root.addChildNode(group)
    }

    // MARK: - Polish

    /// Soft clay matte + warm kiln — ranch neutrals, no chrome.
    private static func polishPotteryMaterials(on root: SCNNode) {
        let names = [
            "htKiln", "htPotterWheel", "htClayBins", "htGlazeJars",
            "htDryingShelf", "htGreenware", "htWedgingTable", "htAshGlaze",
            "htSlipCups", "htWheelBats", "htClayTools", "htBisqueWare",
            "htThrowingWater", "htPugMill",
        ]
        for name in names {
            guard let node = root.childNode(withName: name, recursively: false) else { continue }
            node.enumerateChildNodes { child, _ in
                guard let geo = child.geometry else { return }
                for mat in geo.materials {
                    let n = (child.name ?? "").lowercased()
                    if n.contains("clay") || n.contains("ware") || n.contains("pot") {
                        mat.roughness.contents = NSNumber(value: 0.95)
                        mat.metalness.contents = NSNumber(value: 0.0)
                    } else if n.contains("kiln") || n.contains("glow") {
                        mat.roughness.contents = NSNumber(value: 0.85)
                    } else {
                        mat.roughness.contents = NSNumber(value: 0.9)
                        mat.metalness.contents = NSNumber(value: 0.02)
                    }
                }
            }
        }
    }
}
