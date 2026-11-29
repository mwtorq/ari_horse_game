import SceneKit
import UIKit

/// Soft HT SoftBatteryPliersMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBatteryPliersMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCXEBlooms(on: root)
        addCXEStems(on: root)
        addCXELeaves(on: root)
        addCXEBees(on: root)
        addCXEDew(on: root)
        addCXEGrass(on: root)
        addCXEButterfly(on: root)
        addCXEStone(on: root)
        addCXESoil(on: root)
        addCXECloth(on: root)
        addCXEBase(on: root)
        addCXEShadow(on: root)
        polishSoftBatteryPliersMossCrestMaterials(on: root)
    }

    private static func addCXEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCXEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXEBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softBatteryPliersMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCXEStems(on root: SCNNode) {
        if root.childNode(withName: "htCXEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXEStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softBatteryPliersMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCXELeaves(on root: SCNNode) {
        if root.childNode(withName: "htCXELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXELeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softBatteryPliersMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCXEBees(on root: SCNNode) {
        if root.childNode(withName: "htCXEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXEBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softBatteryPliersMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCXEDew(on root: SCNNode) {
        if root.childNode(withName: "htCXEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXEDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softBatteryPliersMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCXEGrass(on root: SCNNode) {
        if root.childNode(withName: "htCXEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXEGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softBatteryPliersMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCXEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCXEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXEButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softBatteryPliersMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCXEStone(on root: SCNNode) {
        if root.childNode(withName: "htCXEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXEStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softBatteryPliersMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCXESoil(on root: SCNNode) {
        if root.childNode(withName: "htCXESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXESoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBatteryPliersMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCXECloth(on root: SCNNode) {
        if root.childNode(withName: "htCXECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXECloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBatteryPliersMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCXEBase(on root: SCNNode) {
        if root.childNode(withName: "htCXEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXEBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBatteryPliersMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCXEShadow(on root: SCNNode) {
        if root.childNode(withName: "htCXEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXEShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBatteryPliersMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBatteryPliersMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
