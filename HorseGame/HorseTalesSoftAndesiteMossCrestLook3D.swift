import SceneKit
import UIKit

/// Soft HT SoftAndesiteMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAndesiteMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAouBlooms(on: root)
        addAouStems(on: root)
        addAouLeaves(on: root)
        addAouBees(on: root)
        addAouDew(on: root)
        addAouGrass(on: root)
        addAouButterfly(on: root)
        addAouStone(on: root)
        addAouSoil(on: root)
        addAouCloth(on: root)
        addAouBase(on: root)
        addAouShadow(on: root)
        polishSoftAndesiteMossCrestMaterials(on: root)
    }

    private static func addAouBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAouBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAouBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softAndesiteMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAouStems(on root: SCNNode) {
        if root.childNode(withName: "htAouStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAouStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softAndesiteMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAouLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAouLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAouLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softAndesiteMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAouBees(on root: SCNNode) {
        if root.childNode(withName: "htAouBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAouBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softAndesiteMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAouDew(on root: SCNNode) {
        if root.childNode(withName: "htAouDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAouDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softAndesiteMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAouGrass(on root: SCNNode) {
        if root.childNode(withName: "htAouGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAouGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softAndesiteMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAouButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAouButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAouButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softAndesiteMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAouStone(on root: SCNNode) {
        if root.childNode(withName: "htAouStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAouStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softAndesiteMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAouSoil(on root: SCNNode) {
        if root.childNode(withName: "htAouSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAouSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softAndesiteMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAouCloth(on root: SCNNode) {
        if root.childNode(withName: "htAouCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAouCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softAndesiteMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAouBase(on root: SCNNode) {
        if root.childNode(withName: "htAouBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAouBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softAndesiteMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAouShadow(on root: SCNNode) {
        if root.childNode(withName: "htAouShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAouShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softAndesiteMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAndesiteMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
