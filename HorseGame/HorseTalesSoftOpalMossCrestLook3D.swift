import SceneKit
import UIKit

/// Soft HT SoftOpalMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftOpalMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addVbqBlooms(on: root)
        addVbqStems(on: root)
        addVbqLeaves(on: root)
        addVbqBees(on: root)
        addVbqDew(on: root)
        addVbqGrass(on: root)
        addVbqButterfly(on: root)
        addVbqStone(on: root)
        addVbqSoil(on: root)
        addVbqCloth(on: root)
        addVbqBase(on: root)
        addVbqShadow(on: root)
        polishSoftOpalMossCrestMaterials(on: root)
    }

    private static func addVbqBlooms(on root: SCNNode) {
        if root.childNode(withName: "htVbqBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVbqBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softOpalMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addVbqStems(on root: SCNNode) {
        if root.childNode(withName: "htVbqStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVbqStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softOpalMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addVbqLeaves(on root: SCNNode) {
        if root.childNode(withName: "htVbqLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVbqLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softOpalMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addVbqBees(on root: SCNNode) {
        if root.childNode(withName: "htVbqBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVbqBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softOpalMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addVbqDew(on root: SCNNode) {
        if root.childNode(withName: "htVbqDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVbqDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softOpalMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addVbqGrass(on root: SCNNode) {
        if root.childNode(withName: "htVbqGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVbqGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softOpalMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addVbqButterfly(on root: SCNNode) {
        if root.childNode(withName: "htVbqButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVbqButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softOpalMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addVbqStone(on root: SCNNode) {
        if root.childNode(withName: "htVbqStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVbqStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softOpalMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addVbqSoil(on root: SCNNode) {
        if root.childNode(withName: "htVbqSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVbqSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softOpalMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addVbqCloth(on root: SCNNode) {
        if root.childNode(withName: "htVbqCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVbqCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softOpalMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addVbqBase(on root: SCNNode) {
        if root.childNode(withName: "htVbqBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVbqBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softOpalMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addVbqShadow(on root: SCNNode) {
        if root.childNode(withName: "htVbqShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVbqShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softOpalMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftOpalMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
