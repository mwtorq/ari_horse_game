import SceneKit
import UIKit

/// Soft HT SoftButtonquailPenMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftButtonquailPenMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBOABlooms(on: root)
        addBOAStems(on: root)
        addBOALeaves(on: root)
        addBOABees(on: root)
        addBOADew(on: root)
        addBOAGrass(on: root)
        addBOAButterfly(on: root)
        addBOAStone(on: root)
        addBOASoil(on: root)
        addBOACloth(on: root)
        addBOABase(on: root)
        addBOAShadow(on: root)
        polishSoftButtonquailPenMossCrestMaterials(on: root)
    }

    private static func addBOABlooms(on root: SCNNode) {
        if root.childNode(withName: "htBOABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOABlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softButtonquailPenMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBOAStems(on root: SCNNode) {
        if root.childNode(withName: "htBOAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOAStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softButtonquailPenMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBOALeaves(on root: SCNNode) {
        if root.childNode(withName: "htBOALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOALeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softButtonquailPenMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBOABees(on root: SCNNode) {
        if root.childNode(withName: "htBOABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOABees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softButtonquailPenMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBOADew(on root: SCNNode) {
        if root.childNode(withName: "htBOADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOADew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softButtonquailPenMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBOAGrass(on root: SCNNode) {
        if root.childNode(withName: "htBOAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOAGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softButtonquailPenMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBOAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBOAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOAButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softButtonquailPenMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBOAStone(on root: SCNNode) {
        if root.childNode(withName: "htBOAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOAStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softButtonquailPenMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBOASoil(on root: SCNNode) {
        if root.childNode(withName: "htBOASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOASoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softButtonquailPenMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBOACloth(on root: SCNNode) {
        if root.childNode(withName: "htBOACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOACloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softButtonquailPenMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBOABase(on root: SCNNode) {
        if root.childNode(withName: "htBOABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOABase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softButtonquailPenMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBOAShadow(on root: SCNNode) {
        if root.childNode(withName: "htBOAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOAShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softButtonquailPenMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftButtonquailPenMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
