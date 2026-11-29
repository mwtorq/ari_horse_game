import SceneKit
import UIKit

/// Soft HT SoftShavingsBagMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftShavingsBagMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAULBlooms(on: root)
        addAULStems(on: root)
        addAULLeaves(on: root)
        addAULBees(on: root)
        addAULDew(on: root)
        addAULGrass(on: root)
        addAULButterfly(on: root)
        addAULStone(on: root)
        addAULSoil(on: root)
        addAULCloth(on: root)
        addAULBase(on: root)
        addAULShadow(on: root)
        polishSoftShavingsBagMossCrestMaterials(on: root)
    }

    private static func addAULBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAULBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAULBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softShavingsBagMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAULStems(on root: SCNNode) {
        if root.childNode(withName: "htAULStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAULStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softShavingsBagMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAULLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAULLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAULLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softShavingsBagMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAULBees(on root: SCNNode) {
        if root.childNode(withName: "htAULBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAULBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softShavingsBagMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAULDew(on root: SCNNode) {
        if root.childNode(withName: "htAULDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAULDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softShavingsBagMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAULGrass(on root: SCNNode) {
        if root.childNode(withName: "htAULGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAULGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softShavingsBagMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAULButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAULButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAULButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softShavingsBagMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAULStone(on root: SCNNode) {
        if root.childNode(withName: "htAULStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAULStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softShavingsBagMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAULSoil(on root: SCNNode) {
        if root.childNode(withName: "htAULSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAULSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softShavingsBagMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAULCloth(on root: SCNNode) {
        if root.childNode(withName: "htAULCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAULCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softShavingsBagMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAULBase(on root: SCNNode) {
        if root.childNode(withName: "htAULBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAULBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softShavingsBagMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAULShadow(on root: SCNNode) {
        if root.childNode(withName: "htAULShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAULShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softShavingsBagMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftShavingsBagMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
