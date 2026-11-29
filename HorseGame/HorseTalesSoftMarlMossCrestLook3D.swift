import SceneKit
import UIKit

/// Soft HT SoftMarlMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMarlMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addTsjBlooms(on: root)
        addTsjStems(on: root)
        addTsjLeaves(on: root)
        addTsjBees(on: root)
        addTsjDew(on: root)
        addTsjGrass(on: root)
        addTsjButterfly(on: root)
        addTsjStone(on: root)
        addTsjSoil(on: root)
        addTsjCloth(on: root)
        addTsjBase(on: root)
        addTsjShadow(on: root)
        polishSoftMarlMossCrestMaterials(on: root)
    }

    private static func addTsjBlooms(on root: SCNNode) {
        if root.childNode(withName: "htTsjBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTsjBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softMarlMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTsjStems(on root: SCNNode) {
        if root.childNode(withName: "htTsjStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTsjStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softMarlMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addTsjLeaves(on root: SCNNode) {
        if root.childNode(withName: "htTsjLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTsjLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softMarlMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addTsjBees(on root: SCNNode) {
        if root.childNode(withName: "htTsjBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTsjBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softMarlMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTsjDew(on root: SCNNode) {
        if root.childNode(withName: "htTsjDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTsjDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softMarlMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addTsjGrass(on root: SCNNode) {
        if root.childNode(withName: "htTsjGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTsjGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softMarlMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addTsjButterfly(on root: SCNNode) {
        if root.childNode(withName: "htTsjButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTsjButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softMarlMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTsjStone(on root: SCNNode) {
        if root.childNode(withName: "htTsjStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTsjStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softMarlMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addTsjSoil(on root: SCNNode) {
        if root.childNode(withName: "htTsjSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTsjSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softMarlMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTsjCloth(on root: SCNNode) {
        if root.childNode(withName: "htTsjCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTsjCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softMarlMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTsjBase(on root: SCNNode) {
        if root.childNode(withName: "htTsjBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTsjBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softMarlMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTsjShadow(on root: SCNNode) {
        if root.childNode(withName: "htTsjShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTsjShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softMarlMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMarlMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
