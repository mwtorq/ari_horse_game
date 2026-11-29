import SceneKit
import UIKit

/// Soft HT SoftSpeleothemMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSpeleothemMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addWsjBlooms(on: root)
        addWsjStems(on: root)
        addWsjLeaves(on: root)
        addWsjBees(on: root)
        addWsjDew(on: root)
        addWsjGrass(on: root)
        addWsjButterfly(on: root)
        addWsjStone(on: root)
        addWsjSoil(on: root)
        addWsjCloth(on: root)
        addWsjBase(on: root)
        addWsjShadow(on: root)
        polishSoftSpeleothemMossCrestMaterials(on: root)
    }

    private static func addWsjBlooms(on root: SCNNode) {
        if root.childNode(withName: "htWsjBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWsjBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softSpeleothemMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWsjStems(on root: SCNNode) {
        if root.childNode(withName: "htWsjStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWsjStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softSpeleothemMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addWsjLeaves(on root: SCNNode) {
        if root.childNode(withName: "htWsjLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWsjLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softSpeleothemMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addWsjBees(on root: SCNNode) {
        if root.childNode(withName: "htWsjBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWsjBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softSpeleothemMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWsjDew(on root: SCNNode) {
        if root.childNode(withName: "htWsjDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWsjDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softSpeleothemMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addWsjGrass(on root: SCNNode) {
        if root.childNode(withName: "htWsjGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWsjGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softSpeleothemMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addWsjButterfly(on root: SCNNode) {
        if root.childNode(withName: "htWsjButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWsjButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softSpeleothemMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWsjStone(on root: SCNNode) {
        if root.childNode(withName: "htWsjStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWsjStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softSpeleothemMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addWsjSoil(on root: SCNNode) {
        if root.childNode(withName: "htWsjSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWsjSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSpeleothemMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWsjCloth(on root: SCNNode) {
        if root.childNode(withName: "htWsjCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWsjCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSpeleothemMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWsjBase(on root: SCNNode) {
        if root.childNode(withName: "htWsjBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWsjBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSpeleothemMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWsjShadow(on root: SCNNode) {
        if root.childNode(withName: "htWsjShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWsjShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSpeleothemMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSpeleothemMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
