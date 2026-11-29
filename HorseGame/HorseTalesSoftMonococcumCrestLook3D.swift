import SceneKit
import UIKit

/// Soft HT SoftMonococcumCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMonococcumCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addXkkBlooms(on: root)
        addXkkStems(on: root)
        addXkkLeaves(on: root)
        addXkkBees(on: root)
        addXkkDew(on: root)
        addXkkGrass(on: root)
        addXkkButterfly(on: root)
        addXkkStone(on: root)
        addXkkSoil(on: root)
        addXkkCloth(on: root)
        addXkkBase(on: root)
        addXkkShadow(on: root)
        polishSoftMonococcumCrestMaterials(on: root)
    }

    private static func addXkkBlooms(on root: SCNNode) {
        if root.childNode(withName: "htXkkBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXkkBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softMonococcumCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addXkkStems(on root: SCNNode) {
        if root.childNode(withName: "htXkkStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXkkStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softMonococcumCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addXkkLeaves(on root: SCNNode) {
        if root.childNode(withName: "htXkkLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXkkLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softMonococcumCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addXkkBees(on root: SCNNode) {
        if root.childNode(withName: "htXkkBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXkkBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softMonococcumCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addXkkDew(on root: SCNNode) {
        if root.childNode(withName: "htXkkDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXkkDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softMonococcumCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addXkkGrass(on root: SCNNode) {
        if root.childNode(withName: "htXkkGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXkkGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softMonococcumCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addXkkButterfly(on root: SCNNode) {
        if root.childNode(withName: "htXkkButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXkkButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softMonococcumCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addXkkStone(on root: SCNNode) {
        if root.childNode(withName: "htXkkStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXkkStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softMonococcumCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addXkkSoil(on root: SCNNode) {
        if root.childNode(withName: "htXkkSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXkkSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softMonococcumCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addXkkCloth(on root: SCNNode) {
        if root.childNode(withName: "htXkkCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXkkCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softMonococcumCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addXkkBase(on root: SCNNode) {
        if root.childNode(withName: "htXkkBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXkkBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softMonococcumCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addXkkShadow(on root: SCNNode) {
        if root.childNode(withName: "htXkkShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXkkShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softMonococcumCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMonococcumCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
