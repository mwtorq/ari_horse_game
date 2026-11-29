import SceneKit
import UIKit

/// Soft HT SoftOncoliteMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftOncoliteMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addOsjBlooms(on: root)
        addOsjStems(on: root)
        addOsjLeaves(on: root)
        addOsjBees(on: root)
        addOsjDew(on: root)
        addOsjGrass(on: root)
        addOsjButterfly(on: root)
        addOsjStone(on: root)
        addOsjSoil(on: root)
        addOsjCloth(on: root)
        addOsjBase(on: root)
        addOsjShadow(on: root)
        polishSoftOncoliteMossCrestMaterials(on: root)
    }

    private static func addOsjBlooms(on root: SCNNode) {
        if root.childNode(withName: "htOsjBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOsjBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softOncoliteMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addOsjStems(on root: SCNNode) {
        if root.childNode(withName: "htOsjStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOsjStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softOncoliteMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addOsjLeaves(on root: SCNNode) {
        if root.childNode(withName: "htOsjLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOsjLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softOncoliteMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addOsjBees(on root: SCNNode) {
        if root.childNode(withName: "htOsjBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOsjBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softOncoliteMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addOsjDew(on root: SCNNode) {
        if root.childNode(withName: "htOsjDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOsjDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softOncoliteMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addOsjGrass(on root: SCNNode) {
        if root.childNode(withName: "htOsjGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOsjGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softOncoliteMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addOsjButterfly(on root: SCNNode) {
        if root.childNode(withName: "htOsjButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOsjButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softOncoliteMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addOsjStone(on root: SCNNode) {
        if root.childNode(withName: "htOsjStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOsjStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softOncoliteMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addOsjSoil(on root: SCNNode) {
        if root.childNode(withName: "htOsjSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOsjSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softOncoliteMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addOsjCloth(on root: SCNNode) {
        if root.childNode(withName: "htOsjCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOsjCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softOncoliteMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addOsjBase(on root: SCNNode) {
        if root.childNode(withName: "htOsjBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOsjBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softOncoliteMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addOsjShadow(on root: SCNNode) {
        if root.childNode(withName: "htOsjShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOsjShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softOncoliteMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftOncoliteMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
