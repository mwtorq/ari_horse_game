import SceneKit
import UIKit

/// Soft HT SoftBootPolishMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBootPolishMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIGBBlooms(on: root)
        addIGBStems(on: root)
        addIGBLeaves(on: root)
        addIGBBees(on: root)
        addIGBDew(on: root)
        addIGBGrass(on: root)
        addIGBButterfly(on: root)
        addIGBStone(on: root)
        addIGBSoil(on: root)
        addIGBCloth(on: root)
        addIGBBase(on: root)
        addIGBShadow(on: root)
        polishSoftBootPolishMossCrestMaterials(on: root)
    }

    private static func addIGBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIGBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGBBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softBootPolishMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIGBStems(on root: SCNNode) {
        if root.childNode(withName: "htIGBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGBStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softBootPolishMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIGBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIGBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGBLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softBootPolishMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIGBBees(on root: SCNNode) {
        if root.childNode(withName: "htIGBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGBBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softBootPolishMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIGBDew(on root: SCNNode) {
        if root.childNode(withName: "htIGBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGBDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softBootPolishMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIGBGrass(on root: SCNNode) {
        if root.childNode(withName: "htIGBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGBGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softBootPolishMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIGBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIGBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGBButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softBootPolishMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIGBStone(on root: SCNNode) {
        if root.childNode(withName: "htIGBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGBStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softBootPolishMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIGBSoil(on root: SCNNode) {
        if root.childNode(withName: "htIGBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGBSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBootPolishMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIGBCloth(on root: SCNNode) {
        if root.childNode(withName: "htIGBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGBCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBootPolishMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIGBBase(on root: SCNNode) {
        if root.childNode(withName: "htIGBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGBBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBootPolishMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIGBShadow(on root: SCNNode) {
        if root.childNode(withName: "htIGBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGBShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBootPolishMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBootPolishMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
