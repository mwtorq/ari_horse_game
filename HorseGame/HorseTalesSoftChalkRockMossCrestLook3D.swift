import SceneKit
import UIKit

/// Soft HT SoftChalkRockMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftChalkRockMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addSsjBlooms(on: root)
        addSsjStems(on: root)
        addSsjLeaves(on: root)
        addSsjBees(on: root)
        addSsjDew(on: root)
        addSsjGrass(on: root)
        addSsjButterfly(on: root)
        addSsjStone(on: root)
        addSsjSoil(on: root)
        addSsjCloth(on: root)
        addSsjBase(on: root)
        addSsjShadow(on: root)
        polishSoftChalkRockMossCrestMaterials(on: root)
    }

    private static func addSsjBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSsjBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSsjBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softChalkRockMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSsjStems(on root: SCNNode) {
        if root.childNode(withName: "htSsjStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSsjStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softChalkRockMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSsjLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSsjLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSsjLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softChalkRockMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSsjBees(on root: SCNNode) {
        if root.childNode(withName: "htSsjBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSsjBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softChalkRockMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSsjDew(on root: SCNNode) {
        if root.childNode(withName: "htSsjDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSsjDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softChalkRockMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSsjGrass(on root: SCNNode) {
        if root.childNode(withName: "htSsjGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSsjGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softChalkRockMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSsjButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSsjButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSsjButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softChalkRockMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSsjStone(on root: SCNNode) {
        if root.childNode(withName: "htSsjStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSsjStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softChalkRockMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSsjSoil(on root: SCNNode) {
        if root.childNode(withName: "htSsjSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSsjSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softChalkRockMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSsjCloth(on root: SCNNode) {
        if root.childNode(withName: "htSsjCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSsjCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softChalkRockMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSsjBase(on root: SCNNode) {
        if root.childNode(withName: "htSsjBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSsjBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softChalkRockMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSsjShadow(on root: SCNNode) {
        if root.childNode(withName: "htSsjShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSsjShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softChalkRockMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftChalkRockMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
