import SceneKit
import UIKit

/// Soft HT SoftToolShedMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftToolShedMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAPSBlooms(on: root)
        addAPSStems(on: root)
        addAPSLeaves(on: root)
        addAPSBees(on: root)
        addAPSDew(on: root)
        addAPSGrass(on: root)
        addAPSButterfly(on: root)
        addAPSStone(on: root)
        addAPSSoil(on: root)
        addAPSCloth(on: root)
        addAPSBase(on: root)
        addAPSShadow(on: root)
        polishSoftToolShedMossCrestMaterials(on: root)
    }

    private static func addAPSBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAPSBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPSBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softToolShedMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAPSStems(on root: SCNNode) {
        if root.childNode(withName: "htAPSStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPSStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softToolShedMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAPSLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAPSLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPSLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softToolShedMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAPSBees(on root: SCNNode) {
        if root.childNode(withName: "htAPSBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPSBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softToolShedMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAPSDew(on root: SCNNode) {
        if root.childNode(withName: "htAPSDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPSDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softToolShedMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAPSGrass(on root: SCNNode) {
        if root.childNode(withName: "htAPSGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPSGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softToolShedMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAPSButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAPSButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPSButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softToolShedMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAPSStone(on root: SCNNode) {
        if root.childNode(withName: "htAPSStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPSStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softToolShedMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAPSSoil(on root: SCNNode) {
        if root.childNode(withName: "htAPSSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPSSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softToolShedMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAPSCloth(on root: SCNNode) {
        if root.childNode(withName: "htAPSCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPSCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softToolShedMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAPSBase(on root: SCNNode) {
        if root.childNode(withName: "htAPSBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPSBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softToolShedMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAPSShadow(on root: SCNNode) {
        if root.childNode(withName: "htAPSShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPSShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softToolShedMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftToolShedMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
