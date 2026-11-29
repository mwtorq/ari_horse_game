import SceneKit
import UIKit

/// Soft HT SoftStromatoliteMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStromatoliteMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addMsjBlooms(on: root)
        addMsjStems(on: root)
        addMsjLeaves(on: root)
        addMsjBees(on: root)
        addMsjDew(on: root)
        addMsjGrass(on: root)
        addMsjButterfly(on: root)
        addMsjStone(on: root)
        addMsjSoil(on: root)
        addMsjCloth(on: root)
        addMsjBase(on: root)
        addMsjShadow(on: root)
        polishSoftStromatoliteMossCrestMaterials(on: root)
    }

    private static func addMsjBlooms(on root: SCNNode) {
        if root.childNode(withName: "htMsjBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMsjBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softStromatoliteMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMsjStems(on root: SCNNode) {
        if root.childNode(withName: "htMsjStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMsjStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softStromatoliteMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMsjLeaves(on root: SCNNode) {
        if root.childNode(withName: "htMsjLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMsjLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softStromatoliteMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addMsjBees(on root: SCNNode) {
        if root.childNode(withName: "htMsjBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMsjBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softStromatoliteMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMsjDew(on root: SCNNode) {
        if root.childNode(withName: "htMsjDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMsjDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softStromatoliteMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addMsjGrass(on root: SCNNode) {
        if root.childNode(withName: "htMsjGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMsjGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softStromatoliteMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addMsjButterfly(on root: SCNNode) {
        if root.childNode(withName: "htMsjButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMsjButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softStromatoliteMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMsjStone(on root: SCNNode) {
        if root.childNode(withName: "htMsjStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMsjStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softStromatoliteMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMsjSoil(on root: SCNNode) {
        if root.childNode(withName: "htMsjSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMsjSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softStromatoliteMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMsjCloth(on root: SCNNode) {
        if root.childNode(withName: "htMsjCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMsjCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softStromatoliteMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMsjBase(on root: SCNNode) {
        if root.childNode(withName: "htMsjBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMsjBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softStromatoliteMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMsjShadow(on root: SCNNode) {
        if root.childNode(withName: "htMsjShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMsjShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softStromatoliteMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStromatoliteMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
