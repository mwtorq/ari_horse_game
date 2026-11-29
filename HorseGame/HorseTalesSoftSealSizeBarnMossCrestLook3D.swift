import SceneKit
import UIKit

/// Soft HT SoftSealSizeBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSealSizeBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJKFBlooms(on: root)
        addJKFStems(on: root)
        addJKFLeaves(on: root)
        addJKFBees(on: root)
        addJKFDew(on: root)
        addJKFGrass(on: root)
        addJKFButterfly(on: root)
        addJKFStone(on: root)
        addJKFSoil(on: root)
        addJKFCloth(on: root)
        addJKFBase(on: root)
        addJKFShadow(on: root)
        polishSoftSealSizeBarnMossCrestMaterials(on: root)
    }

    private static func addJKFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJKFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKFBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softSealSizeBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJKFStems(on root: SCNNode) {
        if root.childNode(withName: "htJKFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKFStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softSealSizeBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJKFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJKFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKFLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softSealSizeBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJKFBees(on root: SCNNode) {
        if root.childNode(withName: "htJKFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKFBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softSealSizeBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJKFDew(on root: SCNNode) {
        if root.childNode(withName: "htJKFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKFDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softSealSizeBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJKFGrass(on root: SCNNode) {
        if root.childNode(withName: "htJKFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKFGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softSealSizeBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJKFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJKFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKFButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softSealSizeBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJKFStone(on root: SCNNode) {
        if root.childNode(withName: "htJKFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKFStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softSealSizeBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJKFSoil(on root: SCNNode) {
        if root.childNode(withName: "htJKFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKFSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softSealSizeBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJKFCloth(on root: SCNNode) {
        if root.childNode(withName: "htJKFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKFCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softSealSizeBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJKFBase(on root: SCNNode) {
        if root.childNode(withName: "htJKFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKFBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softSealSizeBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJKFShadow(on root: SCNNode) {
        if root.childNode(withName: "htJKFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKFShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softSealSizeBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSealSizeBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
