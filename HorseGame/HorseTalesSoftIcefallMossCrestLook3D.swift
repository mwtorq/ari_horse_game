import SceneKit
import UIKit

/// Soft HT SoftIcefallMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftIcefallMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addNswBlooms(on: root)
        addNswStems(on: root)
        addNswLeaves(on: root)
        addNswBees(on: root)
        addNswDew(on: root)
        addNswGrass(on: root)
        addNswButterfly(on: root)
        addNswStone(on: root)
        addNswSoil(on: root)
        addNswCloth(on: root)
        addNswBase(on: root)
        addNswShadow(on: root)
        polishSoftIcefallMossCrestMaterials(on: root)
    }

    private static func addNswBlooms(on root: SCNNode) {
        if root.childNode(withName: "htNswBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNswBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softIcefallMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNswStems(on root: SCNNode) {
        if root.childNode(withName: "htNswStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNswStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softIcefallMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addNswLeaves(on root: SCNNode) {
        if root.childNode(withName: "htNswLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNswLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softIcefallMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addNswBees(on root: SCNNode) {
        if root.childNode(withName: "htNswBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNswBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softIcefallMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNswDew(on root: SCNNode) {
        if root.childNode(withName: "htNswDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNswDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softIcefallMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addNswGrass(on root: SCNNode) {
        if root.childNode(withName: "htNswGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNswGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softIcefallMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addNswButterfly(on root: SCNNode) {
        if root.childNode(withName: "htNswButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNswButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softIcefallMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNswStone(on root: SCNNode) {
        if root.childNode(withName: "htNswStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNswStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softIcefallMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addNswSoil(on root: SCNNode) {
        if root.childNode(withName: "htNswSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNswSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softIcefallMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNswCloth(on root: SCNNode) {
        if root.childNode(withName: "htNswCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNswCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softIcefallMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNswBase(on root: SCNNode) {
        if root.childNode(withName: "htNswBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNswBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softIcefallMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNswShadow(on root: SCNNode) {
        if root.childNode(withName: "htNswShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNswShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softIcefallMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftIcefallMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
