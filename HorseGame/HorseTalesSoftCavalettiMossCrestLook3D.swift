import SceneKit
import UIKit

/// Soft HT SoftCavalettiMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCavalettiMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addXbfBlooms(on: root)
        addXbfStems(on: root)
        addXbfLeaves(on: root)
        addXbfBees(on: root)
        addXbfDew(on: root)
        addXbfGrass(on: root)
        addXbfButterfly(on: root)
        addXbfStone(on: root)
        addXbfSoil(on: root)
        addXbfCloth(on: root)
        addXbfBase(on: root)
        addXbfShadow(on: root)
        polishSoftCavalettiMossCrestMaterials(on: root)
    }

    private static func addXbfBlooms(on root: SCNNode) {
        if root.childNode(withName: "htXbfBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXbfBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softCavalettiMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addXbfStems(on root: SCNNode) {
        if root.childNode(withName: "htXbfStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXbfStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softCavalettiMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addXbfLeaves(on root: SCNNode) {
        if root.childNode(withName: "htXbfLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXbfLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softCavalettiMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addXbfBees(on root: SCNNode) {
        if root.childNode(withName: "htXbfBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXbfBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softCavalettiMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addXbfDew(on root: SCNNode) {
        if root.childNode(withName: "htXbfDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXbfDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softCavalettiMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addXbfGrass(on root: SCNNode) {
        if root.childNode(withName: "htXbfGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXbfGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softCavalettiMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addXbfButterfly(on root: SCNNode) {
        if root.childNode(withName: "htXbfButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXbfButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softCavalettiMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addXbfStone(on root: SCNNode) {
        if root.childNode(withName: "htXbfStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXbfStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softCavalettiMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addXbfSoil(on root: SCNNode) {
        if root.childNode(withName: "htXbfSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXbfSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCavalettiMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addXbfCloth(on root: SCNNode) {
        if root.childNode(withName: "htXbfCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXbfCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCavalettiMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addXbfBase(on root: SCNNode) {
        if root.childNode(withName: "htXbfBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXbfBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCavalettiMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addXbfShadow(on root: SCNNode) {
        if root.childNode(withName: "htXbfShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXbfShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCavalettiMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCavalettiMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
