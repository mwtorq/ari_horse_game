import SceneKit
import UIKit

/// Soft HT SoftRangeHoodLightMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRangeHoodLightMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDYKBlooms(on: root)
        addDYKStems(on: root)
        addDYKLeaves(on: root)
        addDYKBees(on: root)
        addDYKDew(on: root)
        addDYKGrass(on: root)
        addDYKButterfly(on: root)
        addDYKStone(on: root)
        addDYKSoil(on: root)
        addDYKCloth(on: root)
        addDYKBase(on: root)
        addDYKShadow(on: root)
        polishSoftRangeHoodLightMossCrestMaterials(on: root)
    }

    private static func addDYKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDYKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYKBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softRangeHoodLightMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDYKStems(on root: SCNNode) {
        if root.childNode(withName: "htDYKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYKStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softRangeHoodLightMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDYKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDYKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYKLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softRangeHoodLightMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDYKBees(on root: SCNNode) {
        if root.childNode(withName: "htDYKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYKBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softRangeHoodLightMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDYKDew(on root: SCNNode) {
        if root.childNode(withName: "htDYKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYKDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softRangeHoodLightMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDYKGrass(on root: SCNNode) {
        if root.childNode(withName: "htDYKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYKGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softRangeHoodLightMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDYKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDYKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYKButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softRangeHoodLightMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDYKStone(on root: SCNNode) {
        if root.childNode(withName: "htDYKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYKStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softRangeHoodLightMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDYKSoil(on root: SCNNode) {
        if root.childNode(withName: "htDYKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYKSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softRangeHoodLightMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDYKCloth(on root: SCNNode) {
        if root.childNode(withName: "htDYKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYKCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softRangeHoodLightMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDYKBase(on root: SCNNode) {
        if root.childNode(withName: "htDYKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYKBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softRangeHoodLightMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDYKShadow(on root: SCNNode) {
        if root.childNode(withName: "htDYKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYKShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softRangeHoodLightMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRangeHoodLightMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
