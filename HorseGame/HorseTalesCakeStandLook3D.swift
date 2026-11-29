import SceneKit
import UIKit

/// Soft HT CakeStand accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesCakeStandLook3D {

    static func applyAll(on root: SCNNode) {
        addCakePlate(on: root)
        addCakeStem(on: root)
        addCakeBase(on: root)
        addCakeCake(on: root)
        addCakeFrosting(on: root)
        addCakeCherries(on: root)
        addCakeSlices(on: root)
        addCakeFork(on: root)
        addCakeCloth(on: root)
        addCakeCandles(on: root)
        addCakeFloor(on: root)
        addCakeShadow(on: root)
        polishCakeStandMaterials(on: root)
    }

    private static func addCakePlate(on root: SCNNode) {
        if root.childNode(withName: "htCakePlate", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCakePlate"
        let p = WorldCoords3D.place(.house)
        let p2 = GeometryKit3D.cakeStandPlate()
        p2.position = SCNVector3(p.x + 1.5, 0.35, p.z + 0.2)
        group.addChildNode(p2)
        root.addChildNode(group)
    }

    private static func addCakeStem(on root: SCNNode) {
        if root.childNode(withName: "htCakeStem", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCakeStem"
        let p = WorldCoords3D.place(.house)
        let s = GeometryKit3D.cakeStandStem()
        s.position = SCNVector3(p.x + 1.5, 0.2, p.z + 0.2)
        group.addChildNode(s)
        root.addChildNode(group)
    }

    private static func addCakeBase(on root: SCNNode) {
        if root.childNode(withName: "htCakeBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCakeBase"
        let p = WorldCoords3D.place(.house)
        let b = GeometryKit3D.cakeStandBase()
        b.position = SCNVector3(p.x + 1.5, 0.08, p.z + 0.2)
        group.addChildNode(b)
        root.addChildNode(group)
    }

    private static func addCakeCake(on root: SCNNode) {
        if root.childNode(withName: "htCakeCake", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCakeCake"
        let p = WorldCoords3D.place(.house)
        let c = GeometryKit3D.cakeStandCake()
        c.position = SCNVector3(p.x + 1.5, 0.42, p.z + 0.2)
        group.addChildNode(c)
        root.addChildNode(group)
    }

    private static func addCakeFrosting(on root: SCNNode) {
        if root.childNode(withName: "htCakeFrosting", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCakeFrosting"
        let p = WorldCoords3D.place(.house)
        let f = GeometryKit3D.cakeStandFrosting()
        f.position = SCNVector3(p.x + 1.5, 0.5, p.z + 0.2)
        group.addChildNode(f)
        root.addChildNode(group)
    }

    private static func addCakeCherries(on root: SCNNode) {
        if root.childNode(withName: "htCakeCherries", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCakeCherries"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let c = GeometryKit3D.cakeStandCherry(index: i)
            let a = Float(i) * 1.57
            c.position = SCNVector3(p.x + 1.5 + cos(a) * 0.1, 0.55, p.z + 0.2 + sin(a) * 0.1)
            group.addChildNode(c)
        }
        root.addChildNode(group)
    }

    private static func addCakeSlices(on root: SCNNode) {
        if root.childNode(withName: "htCakeSlices", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCakeSlices"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let s = GeometryKit3D.cakeStandSlice(index: i)
            s.position = SCNVector3(p.x + 1.8 + Float(i) * 0.15, 0.12, p.z + 0.3)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }

    private static func addCakeFork(on root: SCNNode) {
        if root.childNode(withName: "htCakeFork", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCakeFork"
        let p = WorldCoords3D.place(.house)
        let f = GeometryKit3D.cakeStandFork()
        f.position = SCNVector3(p.x + 1.85, 0.15, p.z + 0.4)
        group.addChildNode(f)
        root.addChildNode(group)
    }

    private static func addCakeCloth(on root: SCNNode) {
        if root.childNode(withName: "htCakeCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCakeCloth"
        let p = WorldCoords3D.place(.house)
        let c = GeometryKit3D.cakeStandCloth()
        c.position = SCNVector3(p.x + 1.5, 0.05, p.z + 0.2)
        group.addChildNode(c)
        root.addChildNode(group)
    }

    private static func addCakeCandles(on root: SCNNode) {
        if root.childNode(withName: "htCakeCandles", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCakeCandles"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let c = GeometryKit3D.cakeStandCandle(index: i)
            c.position = SCNVector3(p.x + 1.42 + Float(i) * 0.08, 0.58, p.z + 0.2)
            group.addChildNode(c)
        }
        root.addChildNode(group)
    }

    private static func addCakeFloor(on root: SCNNode) {
        if root.childNode(withName: "htCakeFloor", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCakeFloor"
        let p = WorldCoords3D.place(.house)
        let b = GeometryKit3D.cakeStandFloor()
        b.position = SCNVector3(p.x + 1.5, 0.01, p.z + 0.2)
        group.addChildNode(b)
        root.addChildNode(group)
    }

    private static func addCakeShadow(on root: SCNNode) {
        if root.childNode(withName: "htCakeShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCakeShadow"
        let p = WorldCoords3D.place(.house)
        let sh = GeometryKit3D.cakeStandShadow()
        sh.position = SCNVector3(p.x + 1.5, 0.005, p.z + 0.2)
        group.addChildNode(sh)
        root.addChildNode(group)
    }

    private static func polishCakeStandMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
