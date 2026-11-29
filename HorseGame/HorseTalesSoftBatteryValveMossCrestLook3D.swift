import SceneKit
import UIKit

/// Soft HT SoftBatteryValveMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBatteryValveMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDQGBlooms(on: root)
        addDQGStems(on: root)
        addDQGLeaves(on: root)
        addDQGBees(on: root)
        addDQGDew(on: root)
        addDQGGrass(on: root)
        addDQGButterfly(on: root)
        addDQGStone(on: root)
        addDQGSoil(on: root)
        addDQGCloth(on: root)
        addDQGBase(on: root)
        addDQGShadow(on: root)
        polishSoftBatteryValveMossCrestMaterials(on: root)
    }

    private static func addDQGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDQGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQGBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softBatteryValveMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDQGStems(on root: SCNNode) {
        if root.childNode(withName: "htDQGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQGStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softBatteryValveMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDQGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDQGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQGLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softBatteryValveMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDQGBees(on root: SCNNode) {
        if root.childNode(withName: "htDQGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQGBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softBatteryValveMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDQGDew(on root: SCNNode) {
        if root.childNode(withName: "htDQGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQGDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softBatteryValveMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDQGGrass(on root: SCNNode) {
        if root.childNode(withName: "htDQGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQGGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softBatteryValveMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDQGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDQGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQGButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softBatteryValveMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDQGStone(on root: SCNNode) {
        if root.childNode(withName: "htDQGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQGStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softBatteryValveMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDQGSoil(on root: SCNNode) {
        if root.childNode(withName: "htDQGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQGSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBatteryValveMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDQGCloth(on root: SCNNode) {
        if root.childNode(withName: "htDQGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQGCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBatteryValveMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDQGBase(on root: SCNNode) {
        if root.childNode(withName: "htDQGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQGBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBatteryValveMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDQGShadow(on root: SCNNode) {
        if root.childNode(withName: "htDQGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQGShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBatteryValveMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBatteryValveMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
