import SceneKit
import UIKit

/// Soft HT SoftPoleWhiteBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPoleWhiteBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFNKBlooms(on: root)
        addFNKStems(on: root)
        addFNKLeaves(on: root)
        addFNKBees(on: root)
        addFNKDew(on: root)
        addFNKGrass(on: root)
        addFNKButterfly(on: root)
        addFNKStone(on: root)
        addFNKSoil(on: root)
        addFNKCloth(on: root)
        addFNKBase(on: root)
        addFNKShadow(on: root)
        polishSoftPoleWhiteBarnMossCrestMaterials(on: root)
    }

    private static func addFNKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFNKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNKBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softPoleWhiteBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFNKStems(on root: SCNNode) {
        if root.childNode(withName: "htFNKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNKStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softPoleWhiteBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFNKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFNKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNKLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softPoleWhiteBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFNKBees(on root: SCNNode) {
        if root.childNode(withName: "htFNKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNKBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softPoleWhiteBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFNKDew(on root: SCNNode) {
        if root.childNode(withName: "htFNKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNKDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softPoleWhiteBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFNKGrass(on root: SCNNode) {
        if root.childNode(withName: "htFNKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNKGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softPoleWhiteBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFNKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFNKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNKButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softPoleWhiteBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFNKStone(on root: SCNNode) {
        if root.childNode(withName: "htFNKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNKStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softPoleWhiteBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFNKSoil(on root: SCNNode) {
        if root.childNode(withName: "htFNKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNKSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softPoleWhiteBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFNKCloth(on root: SCNNode) {
        if root.childNode(withName: "htFNKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNKCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softPoleWhiteBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFNKBase(on root: SCNNode) {
        if root.childNode(withName: "htFNKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNKBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softPoleWhiteBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFNKShadow(on root: SCNNode) {
        if root.childNode(withName: "htFNKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNKShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softPoleWhiteBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPoleWhiteBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
