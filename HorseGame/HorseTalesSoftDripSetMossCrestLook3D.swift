import SceneKit
import UIKit

/// Soft HT SoftDripSetMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDripSetMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCKFBlooms(on: root)
        addCKFStems(on: root)
        addCKFLeaves(on: root)
        addCKFBees(on: root)
        addCKFDew(on: root)
        addCKFGrass(on: root)
        addCKFButterfly(on: root)
        addCKFStone(on: root)
        addCKFSoil(on: root)
        addCKFCloth(on: root)
        addCKFBase(on: root)
        addCKFShadow(on: root)
        polishSoftDripSetMossCrestMaterials(on: root)
    }

    private static func addCKFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCKFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKFBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softDripSetMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCKFStems(on root: SCNNode) {
        if root.childNode(withName: "htCKFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKFStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softDripSetMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCKFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCKFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKFLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softDripSetMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCKFBees(on root: SCNNode) {
        if root.childNode(withName: "htCKFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKFBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softDripSetMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCKFDew(on root: SCNNode) {
        if root.childNode(withName: "htCKFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKFDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softDripSetMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCKFGrass(on root: SCNNode) {
        if root.childNode(withName: "htCKFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKFGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softDripSetMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCKFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCKFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKFButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softDripSetMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCKFStone(on root: SCNNode) {
        if root.childNode(withName: "htCKFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKFStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softDripSetMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCKFSoil(on root: SCNNode) {
        if root.childNode(withName: "htCKFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKFSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softDripSetMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCKFCloth(on root: SCNNode) {
        if root.childNode(withName: "htCKFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKFCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softDripSetMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCKFBase(on root: SCNNode) {
        if root.childNode(withName: "htCKFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKFBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softDripSetMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCKFShadow(on root: SCNNode) {
        if root.childNode(withName: "htCKFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKFShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softDripSetMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDripSetMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
