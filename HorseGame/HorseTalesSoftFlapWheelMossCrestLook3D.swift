import SceneKit
import UIKit

/// Soft HT SoftFlapWheelMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFlapWheelMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDJKBlooms(on: root)
        addDJKStems(on: root)
        addDJKLeaves(on: root)
        addDJKBees(on: root)
        addDJKDew(on: root)
        addDJKGrass(on: root)
        addDJKButterfly(on: root)
        addDJKStone(on: root)
        addDJKSoil(on: root)
        addDJKCloth(on: root)
        addDJKBase(on: root)
        addDJKShadow(on: root)
        polishSoftFlapWheelMossCrestMaterials(on: root)
    }

    private static func addDJKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDJKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJKBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softFlapWheelMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDJKStems(on root: SCNNode) {
        if root.childNode(withName: "htDJKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJKStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softFlapWheelMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDJKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDJKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJKLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softFlapWheelMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDJKBees(on root: SCNNode) {
        if root.childNode(withName: "htDJKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJKBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softFlapWheelMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDJKDew(on root: SCNNode) {
        if root.childNode(withName: "htDJKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJKDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softFlapWheelMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDJKGrass(on root: SCNNode) {
        if root.childNode(withName: "htDJKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJKGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softFlapWheelMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDJKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDJKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJKButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softFlapWheelMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDJKStone(on root: SCNNode) {
        if root.childNode(withName: "htDJKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJKStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softFlapWheelMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDJKSoil(on root: SCNNode) {
        if root.childNode(withName: "htDJKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJKSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softFlapWheelMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDJKCloth(on root: SCNNode) {
        if root.childNode(withName: "htDJKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJKCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softFlapWheelMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDJKBase(on root: SCNNode) {
        if root.childNode(withName: "htDJKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJKBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softFlapWheelMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDJKShadow(on root: SCNNode) {
        if root.childNode(withName: "htDJKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJKShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softFlapWheelMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFlapWheelMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
