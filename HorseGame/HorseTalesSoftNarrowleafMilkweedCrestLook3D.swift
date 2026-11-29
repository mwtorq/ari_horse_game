import SceneKit
import UIKit

/// Soft HT SoftNarrowleafMilkweedCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftNarrowleafMilkweedCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addNmcBlooms(on: root)
        addNmcStems(on: root)
        addNmcLeaves(on: root)
        addNmcBees(on: root)
        addNmcDew(on: root)
        addNmcGrass(on: root)
        addNmcButterfly(on: root)
        addNmcStone(on: root)
        addNmcSoil(on: root)
        addNmcCloth(on: root)
        addNmcBase(on: root)
        addNmcShadow(on: root)
        polishSoftNarrowleafMilkweedCrestMaterials(on: root)
    }

    private static func addNmcBlooms(on root: SCNNode) {
        if root.childNode(withName: "htNmcBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNmcBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softNarrowleafMilkweedCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNmcStems(on root: SCNNode) {
        if root.childNode(withName: "htNmcStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNmcStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softNarrowleafMilkweedCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addNmcLeaves(on root: SCNNode) {
        if root.childNode(withName: "htNmcLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNmcLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softNarrowleafMilkweedCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addNmcBees(on root: SCNNode) {
        if root.childNode(withName: "htNmcBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNmcBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softNarrowleafMilkweedCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNmcDew(on root: SCNNode) {
        if root.childNode(withName: "htNmcDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNmcDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softNarrowleafMilkweedCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addNmcGrass(on root: SCNNode) {
        if root.childNode(withName: "htNmcGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNmcGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softNarrowleafMilkweedCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addNmcButterfly(on root: SCNNode) {
        if root.childNode(withName: "htNmcButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNmcButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softNarrowleafMilkweedCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNmcStone(on root: SCNNode) {
        if root.childNode(withName: "htNmcStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNmcStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softNarrowleafMilkweedCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addNmcSoil(on root: SCNNode) {
        if root.childNode(withName: "htNmcSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNmcSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softNarrowleafMilkweedCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNmcCloth(on root: SCNNode) {
        if root.childNode(withName: "htNmcCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNmcCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softNarrowleafMilkweedCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNmcBase(on root: SCNNode) {
        if root.childNode(withName: "htNmcBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNmcBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softNarrowleafMilkweedCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNmcShadow(on root: SCNNode) {
        if root.childNode(withName: "htNmcShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNmcShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softNarrowleafMilkweedCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftNarrowleafMilkweedCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
