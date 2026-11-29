import SceneKit
import UIKit

/// Soft HT SoftBitHookBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBitHookBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHZKBlooms(on: root)
        addHZKStems(on: root)
        addHZKLeaves(on: root)
        addHZKBees(on: root)
        addHZKDew(on: root)
        addHZKGrass(on: root)
        addHZKButterfly(on: root)
        addHZKStone(on: root)
        addHZKSoil(on: root)
        addHZKCloth(on: root)
        addHZKBase(on: root)
        addHZKShadow(on: root)
        polishSoftBitHookBarnMossCrestMaterials(on: root)
    }

    private static func addHZKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHZKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZKBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softBitHookBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHZKStems(on root: SCNNode) {
        if root.childNode(withName: "htHZKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZKStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softBitHookBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHZKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHZKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZKLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softBitHookBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHZKBees(on root: SCNNode) {
        if root.childNode(withName: "htHZKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZKBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softBitHookBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHZKDew(on root: SCNNode) {
        if root.childNode(withName: "htHZKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZKDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softBitHookBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHZKGrass(on root: SCNNode) {
        if root.childNode(withName: "htHZKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZKGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softBitHookBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHZKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHZKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZKButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softBitHookBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHZKStone(on root: SCNNode) {
        if root.childNode(withName: "htHZKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZKStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softBitHookBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHZKSoil(on root: SCNNode) {
        if root.childNode(withName: "htHZKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZKSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBitHookBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHZKCloth(on root: SCNNode) {
        if root.childNode(withName: "htHZKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZKCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBitHookBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHZKBase(on root: SCNNode) {
        if root.childNode(withName: "htHZKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZKBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBitHookBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHZKShadow(on root: SCNNode) {
        if root.childNode(withName: "htHZKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZKShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBitHookBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBitHookBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
