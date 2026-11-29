import SceneKit
import UIKit

/// Soft HT SoftShirtCuffBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftShirtCuffBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIKBBlooms(on: root)
        addIKBStems(on: root)
        addIKBLeaves(on: root)
        addIKBBees(on: root)
        addIKBDew(on: root)
        addIKBGrass(on: root)
        addIKBButterfly(on: root)
        addIKBStone(on: root)
        addIKBSoil(on: root)
        addIKBCloth(on: root)
        addIKBBase(on: root)
        addIKBShadow(on: root)
        polishSoftShirtCuffBarnMossCrestMaterials(on: root)
    }

    private static func addIKBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIKBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKBBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softShirtCuffBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIKBStems(on root: SCNNode) {
        if root.childNode(withName: "htIKBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKBStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softShirtCuffBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIKBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIKBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKBLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softShirtCuffBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIKBBees(on root: SCNNode) {
        if root.childNode(withName: "htIKBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKBBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softShirtCuffBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIKBDew(on root: SCNNode) {
        if root.childNode(withName: "htIKBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKBDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softShirtCuffBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIKBGrass(on root: SCNNode) {
        if root.childNode(withName: "htIKBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKBGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softShirtCuffBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIKBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIKBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKBButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softShirtCuffBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIKBStone(on root: SCNNode) {
        if root.childNode(withName: "htIKBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKBStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softShirtCuffBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIKBSoil(on root: SCNNode) {
        if root.childNode(withName: "htIKBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKBSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softShirtCuffBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIKBCloth(on root: SCNNode) {
        if root.childNode(withName: "htIKBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKBCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softShirtCuffBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIKBBase(on root: SCNNode) {
        if root.childNode(withName: "htIKBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKBBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softShirtCuffBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIKBShadow(on root: SCNNode) {
        if root.childNode(withName: "htIKBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKBShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softShirtCuffBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftShirtCuffBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
