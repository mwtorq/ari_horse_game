import SceneKit
import UIKit

/// Soft HT SoftNarrowWebShoeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftNarrowWebShoeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCFSBlooms(on: root)
        addCFSStems(on: root)
        addCFSLeaves(on: root)
        addCFSBees(on: root)
        addCFSDew(on: root)
        addCFSGrass(on: root)
        addCFSButterfly(on: root)
        addCFSStone(on: root)
        addCFSSoil(on: root)
        addCFSCloth(on: root)
        addCFSBase(on: root)
        addCFSShadow(on: root)
        polishSoftNarrowWebShoeMossCrestMaterials(on: root)
    }

    private static func addCFSBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCFSBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFSBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softNarrowWebShoeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCFSStems(on root: SCNNode) {
        if root.childNode(withName: "htCFSStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFSStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softNarrowWebShoeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCFSLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCFSLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFSLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softNarrowWebShoeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCFSBees(on root: SCNNode) {
        if root.childNode(withName: "htCFSBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFSBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softNarrowWebShoeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCFSDew(on root: SCNNode) {
        if root.childNode(withName: "htCFSDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFSDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softNarrowWebShoeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCFSGrass(on root: SCNNode) {
        if root.childNode(withName: "htCFSGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFSGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softNarrowWebShoeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCFSButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCFSButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFSButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softNarrowWebShoeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCFSStone(on root: SCNNode) {
        if root.childNode(withName: "htCFSStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFSStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softNarrowWebShoeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCFSSoil(on root: SCNNode) {
        if root.childNode(withName: "htCFSSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFSSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softNarrowWebShoeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCFSCloth(on root: SCNNode) {
        if root.childNode(withName: "htCFSCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFSCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softNarrowWebShoeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCFSBase(on root: SCNNode) {
        if root.childNode(withName: "htCFSBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFSBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softNarrowWebShoeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCFSShadow(on root: SCNNode) {
        if root.childNode(withName: "htCFSShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFSShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softNarrowWebShoeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftNarrowWebShoeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
