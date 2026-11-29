import SceneKit
import UIKit

/// Soft HT SoftBatteryDrawerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBatteryDrawerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEAKBlooms(on: root)
        addEAKStems(on: root)
        addEAKLeaves(on: root)
        addEAKBees(on: root)
        addEAKDew(on: root)
        addEAKGrass(on: root)
        addEAKButterfly(on: root)
        addEAKStone(on: root)
        addEAKSoil(on: root)
        addEAKCloth(on: root)
        addEAKBase(on: root)
        addEAKShadow(on: root)
        polishSoftBatteryDrawerMossCrestMaterials(on: root)
    }

    private static func addEAKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEAKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEAKBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softBatteryDrawerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEAKStems(on root: SCNNode) {
        if root.childNode(withName: "htEAKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEAKStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softBatteryDrawerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEAKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEAKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEAKLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softBatteryDrawerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEAKBees(on root: SCNNode) {
        if root.childNode(withName: "htEAKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEAKBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softBatteryDrawerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEAKDew(on root: SCNNode) {
        if root.childNode(withName: "htEAKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEAKDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softBatteryDrawerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEAKGrass(on root: SCNNode) {
        if root.childNode(withName: "htEAKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEAKGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softBatteryDrawerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEAKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEAKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEAKButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softBatteryDrawerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEAKStone(on root: SCNNode) {
        if root.childNode(withName: "htEAKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEAKStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softBatteryDrawerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEAKSoil(on root: SCNNode) {
        if root.childNode(withName: "htEAKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEAKSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBatteryDrawerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEAKCloth(on root: SCNNode) {
        if root.childNode(withName: "htEAKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEAKCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBatteryDrawerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEAKBase(on root: SCNNode) {
        if root.childNode(withName: "htEAKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEAKBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBatteryDrawerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEAKShadow(on root: SCNNode) {
        if root.childNode(withName: "htEAKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEAKShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBatteryDrawerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBatteryDrawerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
