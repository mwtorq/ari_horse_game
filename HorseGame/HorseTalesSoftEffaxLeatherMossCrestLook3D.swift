import SceneKit
import UIKit

/// Soft HT SoftEffaxLeatherMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftEffaxLeatherMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFFCBlooms(on: root)
        addFFCStems(on: root)
        addFFCLeaves(on: root)
        addFFCBees(on: root)
        addFFCDew(on: root)
        addFFCGrass(on: root)
        addFFCButterfly(on: root)
        addFFCStone(on: root)
        addFFCSoil(on: root)
        addFFCCloth(on: root)
        addFFCBase(on: root)
        addFFCShadow(on: root)
        polishSoftEffaxLeatherMossCrestMaterials(on: root)
    }

    private static func addFFCBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFFCBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFCBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softEffaxLeatherMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFFCStems(on root: SCNNode) {
        if root.childNode(withName: "htFFCStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFCStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softEffaxLeatherMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFFCLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFFCLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFCLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softEffaxLeatherMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFFCBees(on root: SCNNode) {
        if root.childNode(withName: "htFFCBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFCBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softEffaxLeatherMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFFCDew(on root: SCNNode) {
        if root.childNode(withName: "htFFCDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFCDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softEffaxLeatherMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFFCGrass(on root: SCNNode) {
        if root.childNode(withName: "htFFCGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFCGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softEffaxLeatherMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFFCButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFFCButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFCButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softEffaxLeatherMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFFCStone(on root: SCNNode) {
        if root.childNode(withName: "htFFCStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFCStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softEffaxLeatherMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFFCSoil(on root: SCNNode) {
        if root.childNode(withName: "htFFCSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFCSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softEffaxLeatherMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFFCCloth(on root: SCNNode) {
        if root.childNode(withName: "htFFCCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFCCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softEffaxLeatherMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFFCBase(on root: SCNNode) {
        if root.childNode(withName: "htFFCBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFCBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softEffaxLeatherMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFFCShadow(on root: SCNNode) {
        if root.childNode(withName: "htFFCShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFCShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softEffaxLeatherMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftEffaxLeatherMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
