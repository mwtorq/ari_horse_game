import SceneKit
import UIKit

/// Soft HT SoftRotorArmMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRotorArmMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCRFBlooms(on: root)
        addCRFStems(on: root)
        addCRFLeaves(on: root)
        addCRFBees(on: root)
        addCRFDew(on: root)
        addCRFGrass(on: root)
        addCRFButterfly(on: root)
        addCRFStone(on: root)
        addCRFSoil(on: root)
        addCRFCloth(on: root)
        addCRFBase(on: root)
        addCRFShadow(on: root)
        polishSoftRotorArmMossCrestMaterials(on: root)
    }

    private static func addCRFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCRFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRFBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softRotorArmMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCRFStems(on root: SCNNode) {
        if root.childNode(withName: "htCRFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRFStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softRotorArmMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCRFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCRFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRFLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softRotorArmMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCRFBees(on root: SCNNode) {
        if root.childNode(withName: "htCRFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRFBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softRotorArmMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCRFDew(on root: SCNNode) {
        if root.childNode(withName: "htCRFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRFDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softRotorArmMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCRFGrass(on root: SCNNode) {
        if root.childNode(withName: "htCRFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRFGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softRotorArmMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCRFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCRFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRFButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softRotorArmMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCRFStone(on root: SCNNode) {
        if root.childNode(withName: "htCRFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRFStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softRotorArmMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCRFSoil(on root: SCNNode) {
        if root.childNode(withName: "htCRFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRFSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softRotorArmMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCRFCloth(on root: SCNNode) {
        if root.childNode(withName: "htCRFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRFCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softRotorArmMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCRFBase(on root: SCNNode) {
        if root.childNode(withName: "htCRFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRFBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softRotorArmMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCRFShadow(on root: SCNNode) {
        if root.childNode(withName: "htCRFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRFShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softRotorArmMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRotorArmMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
