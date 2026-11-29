import SceneKit
import UIKit

/// Soft HT SoftPelicanNestMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPelicanNestMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBLOBlooms(on: root)
        addBLOStems(on: root)
        addBLOLeaves(on: root)
        addBLOBees(on: root)
        addBLODew(on: root)
        addBLOGrass(on: root)
        addBLOButterfly(on: root)
        addBLOStone(on: root)
        addBLOSoil(on: root)
        addBLOCloth(on: root)
        addBLOBase(on: root)
        addBLOShadow(on: root)
        polishSoftPelicanNestMossCrestMaterials(on: root)
    }

    private static func addBLOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBLOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLOBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softPelicanNestMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBLOStems(on root: SCNNode) {
        if root.childNode(withName: "htBLOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLOStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softPelicanNestMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBLOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBLOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLOLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softPelicanNestMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBLOBees(on root: SCNNode) {
        if root.childNode(withName: "htBLOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLOBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softPelicanNestMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBLODew(on root: SCNNode) {
        if root.childNode(withName: "htBLODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLODew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softPelicanNestMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBLOGrass(on root: SCNNode) {
        if root.childNode(withName: "htBLOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLOGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softPelicanNestMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBLOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBLOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLOButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softPelicanNestMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBLOStone(on root: SCNNode) {
        if root.childNode(withName: "htBLOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLOStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softPelicanNestMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBLOSoil(on root: SCNNode) {
        if root.childNode(withName: "htBLOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLOSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softPelicanNestMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBLOCloth(on root: SCNNode) {
        if root.childNode(withName: "htBLOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLOCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softPelicanNestMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBLOBase(on root: SCNNode) {
        if root.childNode(withName: "htBLOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLOBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softPelicanNestMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBLOShadow(on root: SCNNode) {
        if root.childNode(withName: "htBLOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLOShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softPelicanNestMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPelicanNestMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
