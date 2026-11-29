import SceneKit
import UIKit

/// Soft HT birdbath accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesBirdBathLook3D {

    static func applyAll(on root: SCNNode) {
        addBasin(on: root)
        addPedestal(on: root)
        addRipples(on: root)
        addPerch(on: root)
        addSeedTray(on: root)
        addSuetCage(on: root)
        addNestBox(on: root)
        addMossRing(on: root)
        addFeather(on: root)
        addDripper(on: root)
        addStepping(on: root)
        addShadeFern(on: root)
        polishBirdBathMaterials(on: root)
    }

    private static func addBasin(on root: SCNNode) {
        if root.childNode(withName: "htBirdBath", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htBirdBath"
        let p = WorldCoords3D.place(.gardenPlots)
        let bath = GeometryKit3D.birdBathBasin()
        bath.position = SCNVector3(p.x + 3.0, 0, p.z - 2.0)
        group.addChildNode(bath)
        root.addChildNode(group)
    }

    private static func addPedestal(on root: SCNNode) {
        if root.childNode(withName: "htBathPedestal", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htBathPedestal"
        let p = WorldCoords3D.place(.gardenPlots)
        let ped = GeometryKit3D.birdBathPedestal()
        ped.position = SCNVector3(p.x + 3.0, 0, p.z - 2.0)
        group.addChildNode(ped)
        root.addChildNode(group)
    }

    private static func addRipples(on root: SCNNode) {
        if root.childNode(withName: "htBathRipples", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htBathRipples"
        let p = WorldCoords3D.place(.gardenPlots)
        let rip = GeometryKit3D.birdBathRipples()
        rip.position = SCNVector3(p.x + 3.0, 0.95, p.z - 2.0)
        group.addChildNode(rip)
        root.addChildNode(group)
    }

    private static func addPerch(on root: SCNNode) {
        if root.childNode(withName: "htBathPerch", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htBathPerch"
        let p = WorldCoords3D.place(.gardenPlots)
        let perch = GeometryKit3D.birdBathPerch()
        perch.position = SCNVector3(p.x + 3.3, 1.0, p.z - 2.0)
        group.addChildNode(perch)
        root.addChildNode(group)
    }

    private static func addSeedTray(on root: SCNNode) {
        if root.childNode(withName: "htBirdSeed", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htBirdSeed"
        let p = WorldCoords3D.place(.gardenPlots)
        let tray = GeometryKit3D.birdSeedTray()
        tray.position = SCNVector3(p.x + 2.3, 0, p.z - 1.5)
        group.addChildNode(tray)
        root.addChildNode(group)
    }

    private static func addSuetCage(on root: SCNNode) {
        if root.childNode(withName: "htSuetCage", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htSuetCage"
        let p = WorldCoords3D.place(.gardenPlots)
        let cage = GeometryKit3D.suetCage()
        cage.position = SCNVector3(p.x + 3.8, 1.5, p.z - 1.5)
        group.addChildNode(cage)
        root.addChildNode(group)
    }

    private static func addNestBox(on root: SCNNode) {
        if root.childNode(withName: "htNestBox", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htNestBox"
        let p = WorldCoords3D.place(.gardenPlots)
        let box = GeometryKit3D.gardenNestBox()
        box.position = SCNVector3(p.x + 4.0, 0, p.z - 2.5)
        group.addChildNode(box)
        root.addChildNode(group)
    }

    private static func addMossRing(on root: SCNNode) {
        if root.childNode(withName: "htBathMoss", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htBathMoss"
        let p = WorldCoords3D.place(.gardenPlots)
        let moss = GeometryKit3D.birdBathMossRing()
        moss.position = SCNVector3(p.x + 3.0, 0.05, p.z - 2.0)
        group.addChildNode(moss)
        root.addChildNode(group)
    }

    private static func addFeather(on root: SCNNode) {
        if root.childNode(withName: "htBathFeather", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htBathFeather"
        let p = WorldCoords3D.place(.gardenPlots)
        let f = GeometryKit3D.birdFeatherAccent()
        f.position = SCNVector3(p.x + 2.7, 0.02, p.z - 1.7)
        group.addChildNode(f)
        root.addChildNode(group)
    }

    private static func addDripper(on root: SCNNode) {
        if root.childNode(withName: "htBathDrip", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htBathDrip"
        let p = WorldCoords3D.place(.gardenPlots)
        let d = GeometryKit3D.birdBathDripper()
        d.position = SCNVector3(p.x + 3.2, 1.3, p.z - 2.2)
        group.addChildNode(d)
        root.addChildNode(group)
    }

    private static func addStepping(on root: SCNNode) {
        if root.childNode(withName: "htBathSteps", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htBathSteps"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let s = GeometryKit3D.birdBathSteppingStone(index: i)
            s.position = SCNVector3(p.x + 2.0 + Float(i) * 0.4, 0.02, p.z - 1.2)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }

    private static func addShadeFern(on root: SCNNode) {
        if root.childNode(withName: "htBathFern", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htBathFern"
        let p = WorldCoords3D.place(.gardenPlots)
        let fern = GeometryKit3D.birdBathFern()
        fern.position = SCNVector3(p.x + 3.6, 0, p.z - 2.5)
        group.addChildNode(fern)
        root.addChildNode(group)
    }

    private static func polishBirdBathMaterials(on root: SCNNode) {
        let names = [
            "htBirdBath", "htBathPedestal", "htBathRipples", "htBathPerch",
            "htBirdSeed", "htSuetCage", "htNestBox", "htBathMoss",
            "htBathFeather", "htBathDrip", "htBathSteps", "htBathFern",
        ]
        for name in names {
            guard let node = root.childNode(withName: name, recursively: false) else { continue }
            node.enumerateChildNodes { child, _ in
                guard let geo = child.geometry else { return }
                for mat in geo.materials {
                    mat.roughness.contents = NSNumber(value: 0.88)
                    mat.metalness.contents = NSNumber(value: 0.05)
                }
            }
        }
    }
}
