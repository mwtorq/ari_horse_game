import SceneKit
import UIKit

/// Soft HT SoftNeedleSizeBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftNeedleSizeBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKCRBlooms(on: root)
        addKCRStems(on: root)
        addKCRLeaves(on: root)
        addKCRBees(on: root)
        addKCRDew(on: root)
        addKCRGrass(on: root)
        addKCRButterfly(on: root)
        addKCRStone(on: root)
        addKCRSoil(on: root)
        addKCRCloth(on: root)
        addKCRBase(on: root)
        addKCRShadow(on: root)
        polishSoftNeedleSizeBarnMossCrestMaterials(on: root)
    }

    private static func addKCRBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKCRBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCRBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softNeedleSizeBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKCRStems(on root: SCNNode) {
        if root.childNode(withName: "htKCRStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCRStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softNeedleSizeBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKCRLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKCRLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCRLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softNeedleSizeBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKCRBees(on root: SCNNode) {
        if root.childNode(withName: "htKCRBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCRBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softNeedleSizeBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKCRDew(on root: SCNNode) {
        if root.childNode(withName: "htKCRDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCRDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softNeedleSizeBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKCRGrass(on root: SCNNode) {
        if root.childNode(withName: "htKCRGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCRGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softNeedleSizeBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKCRButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKCRButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCRButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softNeedleSizeBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKCRStone(on root: SCNNode) {
        if root.childNode(withName: "htKCRStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCRStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softNeedleSizeBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKCRSoil(on root: SCNNode) {
        if root.childNode(withName: "htKCRSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCRSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softNeedleSizeBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKCRCloth(on root: SCNNode) {
        if root.childNode(withName: "htKCRCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCRCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softNeedleSizeBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKCRBase(on root: SCNNode) {
        if root.childNode(withName: "htKCRBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCRBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softNeedleSizeBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKCRShadow(on root: SCNNode) {
        if root.childNode(withName: "htKCRShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCRShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softNeedleSizeBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftNeedleSizeBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
