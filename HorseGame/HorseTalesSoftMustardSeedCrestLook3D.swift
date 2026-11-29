import SceneKit
import UIKit

/// Soft HT SoftMustardSeedCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMustardSeedCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addMseBlooms(on: root)
        addMseStems(on: root)
        addMseLeaves(on: root)
        addMseBees(on: root)
        addMseDew(on: root)
        addMseGrass(on: root)
        addMseButterfly(on: root)
        addMseStone(on: root)
        addMseSoil(on: root)
        addMseCloth(on: root)
        addMseBase(on: root)
        addMseShadow(on: root)
        polishSoftMustardSeedCrestMaterials(on: root)
    }

    private static func addMseBlooms(on root: SCNNode) {
        if root.childNode(withName: "htMseBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMseBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softMustardSeedCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMseStems(on root: SCNNode) {
        if root.childNode(withName: "htMseStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMseStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softMustardSeedCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMseLeaves(on root: SCNNode) {
        if root.childNode(withName: "htMseLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMseLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softMustardSeedCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addMseBees(on root: SCNNode) {
        if root.childNode(withName: "htMseBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMseBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softMustardSeedCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMseDew(on root: SCNNode) {
        if root.childNode(withName: "htMseDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMseDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softMustardSeedCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addMseGrass(on root: SCNNode) {
        if root.childNode(withName: "htMseGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMseGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softMustardSeedCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addMseButterfly(on root: SCNNode) {
        if root.childNode(withName: "htMseButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMseButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softMustardSeedCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMseStone(on root: SCNNode) {
        if root.childNode(withName: "htMseStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMseStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softMustardSeedCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMseSoil(on root: SCNNode) {
        if root.childNode(withName: "htMseSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMseSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMustardSeedCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMseCloth(on root: SCNNode) {
        if root.childNode(withName: "htMseCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMseCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMustardSeedCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMseBase(on root: SCNNode) {
        if root.childNode(withName: "htMseBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMseBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMustardSeedCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMseShadow(on root: SCNNode) {
        if root.childNode(withName: "htMseShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMseShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMustardSeedCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMustardSeedCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
