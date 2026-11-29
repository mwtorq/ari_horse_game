import SceneKit
import UIKit

/// Soft HT SoftCrossbedMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCrossbedMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHyeBlooms(on: root)
        addHyeStems(on: root)
        addHyeLeaves(on: root)
        addHyeBees(on: root)
        addHyeDew(on: root)
        addHyeGrass(on: root)
        addHyeButterfly(on: root)
        addHyeStone(on: root)
        addHyeSoil(on: root)
        addHyeCloth(on: root)
        addHyeBase(on: root)
        addHyeShadow(on: root)
        polishSoftCrossbedMossCrestMaterials(on: root)
    }

    private static func addHyeBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHyeBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHyeBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softCrossbedMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHyeStems(on root: SCNNode) {
        if root.childNode(withName: "htHyeStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHyeStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softCrossbedMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHyeLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHyeLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHyeLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softCrossbedMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHyeBees(on root: SCNNode) {
        if root.childNode(withName: "htHyeBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHyeBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softCrossbedMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHyeDew(on root: SCNNode) {
        if root.childNode(withName: "htHyeDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHyeDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softCrossbedMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHyeGrass(on root: SCNNode) {
        if root.childNode(withName: "htHyeGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHyeGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softCrossbedMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHyeButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHyeButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHyeButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softCrossbedMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHyeStone(on root: SCNNode) {
        if root.childNode(withName: "htHyeStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHyeStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softCrossbedMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHyeSoil(on root: SCNNode) {
        if root.childNode(withName: "htHyeSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHyeSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softCrossbedMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHyeCloth(on root: SCNNode) {
        if root.childNode(withName: "htHyeCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHyeCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softCrossbedMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHyeBase(on root: SCNNode) {
        if root.childNode(withName: "htHyeBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHyeBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softCrossbedMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHyeShadow(on root: SCNNode) {
        if root.childNode(withName: "htHyeShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHyeShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softCrossbedMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCrossbedMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
