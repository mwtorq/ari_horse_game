import SceneKit
import UIKit

/// Soft HT SoftSwageBlockMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSwageBlockMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCCKBlooms(on: root)
        addCCKStems(on: root)
        addCCKLeaves(on: root)
        addCCKBees(on: root)
        addCCKDew(on: root)
        addCCKGrass(on: root)
        addCCKButterfly(on: root)
        addCCKStone(on: root)
        addCCKSoil(on: root)
        addCCKCloth(on: root)
        addCCKBase(on: root)
        addCCKShadow(on: root)
        polishSoftSwageBlockMossCrestMaterials(on: root)
    }

    private static func addCCKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCCKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCKBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softSwageBlockMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCCKStems(on root: SCNNode) {
        if root.childNode(withName: "htCCKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCKStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softSwageBlockMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCCKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCCKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCKLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softSwageBlockMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCCKBees(on root: SCNNode) {
        if root.childNode(withName: "htCCKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCKBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softSwageBlockMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCCKDew(on root: SCNNode) {
        if root.childNode(withName: "htCCKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCKDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softSwageBlockMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCCKGrass(on root: SCNNode) {
        if root.childNode(withName: "htCCKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCKGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softSwageBlockMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCCKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCCKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCKButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softSwageBlockMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCCKStone(on root: SCNNode) {
        if root.childNode(withName: "htCCKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCKStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softSwageBlockMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCCKSoil(on root: SCNNode) {
        if root.childNode(withName: "htCCKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCKSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSwageBlockMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCCKCloth(on root: SCNNode) {
        if root.childNode(withName: "htCCKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCKCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSwageBlockMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCCKBase(on root: SCNNode) {
        if root.childNode(withName: "htCCKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCKBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSwageBlockMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCCKShadow(on root: SCNNode) {
        if root.childNode(withName: "htCCKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCKShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSwageBlockMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSwageBlockMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
