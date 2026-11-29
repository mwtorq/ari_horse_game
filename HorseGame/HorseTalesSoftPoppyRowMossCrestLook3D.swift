import SceneKit
import UIKit

/// Soft HT SoftPoppyRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPoppyRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAFSBlooms(on: root)
        addAFSStems(on: root)
        addAFSLeaves(on: root)
        addAFSBees(on: root)
        addAFSDew(on: root)
        addAFSGrass(on: root)
        addAFSButterfly(on: root)
        addAFSStone(on: root)
        addAFSSoil(on: root)
        addAFSCloth(on: root)
        addAFSBase(on: root)
        addAFSShadow(on: root)
        polishSoftPoppyRowMossCrestMaterials(on: root)
    }

    private static func addAFSBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAFSBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFSBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softPoppyRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAFSStems(on root: SCNNode) {
        if root.childNode(withName: "htAFSStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFSStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softPoppyRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAFSLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAFSLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFSLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softPoppyRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAFSBees(on root: SCNNode) {
        if root.childNode(withName: "htAFSBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFSBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softPoppyRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAFSDew(on root: SCNNode) {
        if root.childNode(withName: "htAFSDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFSDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softPoppyRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAFSGrass(on root: SCNNode) {
        if root.childNode(withName: "htAFSGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFSGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softPoppyRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAFSButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAFSButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFSButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softPoppyRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAFSStone(on root: SCNNode) {
        if root.childNode(withName: "htAFSStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFSStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softPoppyRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAFSSoil(on root: SCNNode) {
        if root.childNode(withName: "htAFSSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFSSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPoppyRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAFSCloth(on root: SCNNode) {
        if root.childNode(withName: "htAFSCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFSCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPoppyRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAFSBase(on root: SCNNode) {
        if root.childNode(withName: "htAFSBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFSBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPoppyRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAFSShadow(on root: SCNNode) {
        if root.childNode(withName: "htAFSShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFSShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPoppyRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPoppyRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
