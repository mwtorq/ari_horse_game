import SceneKit
import UIKit

/// Soft HT SoftAngleGrinderWeldMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAngleGrinderWeldMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEKUBlooms(on: root)
        addEKUStems(on: root)
        addEKULeaves(on: root)
        addEKUBees(on: root)
        addEKUDew(on: root)
        addEKUGrass(on: root)
        addEKUButterfly(on: root)
        addEKUStone(on: root)
        addEKUSoil(on: root)
        addEKUCloth(on: root)
        addEKUBase(on: root)
        addEKUShadow(on: root)
        polishSoftAngleGrinderWeldMossCrestMaterials(on: root)
    }

    private static func addEKUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEKUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKUBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softAngleGrinderWeldMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEKUStems(on root: SCNNode) {
        if root.childNode(withName: "htEKUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKUStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softAngleGrinderWeldMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEKULeaves(on root: SCNNode) {
        if root.childNode(withName: "htEKULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKULeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softAngleGrinderWeldMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEKUBees(on root: SCNNode) {
        if root.childNode(withName: "htEKUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKUBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softAngleGrinderWeldMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEKUDew(on root: SCNNode) {
        if root.childNode(withName: "htEKUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKUDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softAngleGrinderWeldMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEKUGrass(on root: SCNNode) {
        if root.childNode(withName: "htEKUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKUGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softAngleGrinderWeldMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEKUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEKUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKUButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softAngleGrinderWeldMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEKUStone(on root: SCNNode) {
        if root.childNode(withName: "htEKUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKUStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softAngleGrinderWeldMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEKUSoil(on root: SCNNode) {
        if root.childNode(withName: "htEKUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKUSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softAngleGrinderWeldMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEKUCloth(on root: SCNNode) {
        if root.childNode(withName: "htEKUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKUCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softAngleGrinderWeldMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEKUBase(on root: SCNNode) {
        if root.childNode(withName: "htEKUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKUBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softAngleGrinderWeldMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEKUShadow(on root: SCNNode) {
        if root.childNode(withName: "htEKUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKUShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softAngleGrinderWeldMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAngleGrinderWeldMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
