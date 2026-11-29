import SceneKit
import UIKit

/// Soft HT SoftLinerMIGMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLinerMIGMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEISBlooms(on: root)
        addEISStems(on: root)
        addEISLeaves(on: root)
        addEISBees(on: root)
        addEISDew(on: root)
        addEISGrass(on: root)
        addEISButterfly(on: root)
        addEISStone(on: root)
        addEISSoil(on: root)
        addEISCloth(on: root)
        addEISBase(on: root)
        addEISShadow(on: root)
        polishSoftLinerMIGMossCrestMaterials(on: root)
    }

    private static func addEISBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEISBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEISBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softLinerMIGMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEISStems(on root: SCNNode) {
        if root.childNode(withName: "htEISStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEISStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softLinerMIGMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEISLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEISLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEISLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softLinerMIGMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEISBees(on root: SCNNode) {
        if root.childNode(withName: "htEISBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEISBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softLinerMIGMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEISDew(on root: SCNNode) {
        if root.childNode(withName: "htEISDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEISDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softLinerMIGMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEISGrass(on root: SCNNode) {
        if root.childNode(withName: "htEISGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEISGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softLinerMIGMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEISButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEISButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEISButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softLinerMIGMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEISStone(on root: SCNNode) {
        if root.childNode(withName: "htEISStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEISStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softLinerMIGMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEISSoil(on root: SCNNode) {
        if root.childNode(withName: "htEISSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEISSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softLinerMIGMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEISCloth(on root: SCNNode) {
        if root.childNode(withName: "htEISCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEISCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softLinerMIGMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEISBase(on root: SCNNode) {
        if root.childNode(withName: "htEISBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEISBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softLinerMIGMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEISShadow(on root: SCNNode) {
        if root.childNode(withName: "htEISShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEISShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softLinerMIGMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLinerMIGMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
