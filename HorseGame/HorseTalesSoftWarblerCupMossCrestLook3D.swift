import SceneKit
import UIKit

/// Soft HT SoftWarblerCupMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWarblerCupMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBIMBlooms(on: root)
        addBIMStems(on: root)
        addBIMLeaves(on: root)
        addBIMBees(on: root)
        addBIMDew(on: root)
        addBIMGrass(on: root)
        addBIMButterfly(on: root)
        addBIMStone(on: root)
        addBIMSoil(on: root)
        addBIMCloth(on: root)
        addBIMBase(on: root)
        addBIMShadow(on: root)
        polishSoftWarblerCupMossCrestMaterials(on: root)
    }

    private static func addBIMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBIMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIMBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softWarblerCupMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBIMStems(on root: SCNNode) {
        if root.childNode(withName: "htBIMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIMStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softWarblerCupMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBIMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBIMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIMLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softWarblerCupMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBIMBees(on root: SCNNode) {
        if root.childNode(withName: "htBIMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIMBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softWarblerCupMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBIMDew(on root: SCNNode) {
        if root.childNode(withName: "htBIMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIMDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softWarblerCupMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBIMGrass(on root: SCNNode) {
        if root.childNode(withName: "htBIMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIMGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softWarblerCupMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBIMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBIMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIMButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softWarblerCupMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBIMStone(on root: SCNNode) {
        if root.childNode(withName: "htBIMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIMStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softWarblerCupMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBIMSoil(on root: SCNNode) {
        if root.childNode(withName: "htBIMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIMSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softWarblerCupMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBIMCloth(on root: SCNNode) {
        if root.childNode(withName: "htBIMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIMCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softWarblerCupMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBIMBase(on root: SCNNode) {
        if root.childNode(withName: "htBIMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIMBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softWarblerCupMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBIMShadow(on root: SCNNode) {
        if root.childNode(withName: "htBIMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIMShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softWarblerCupMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWarblerCupMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
