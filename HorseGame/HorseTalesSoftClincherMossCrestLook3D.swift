import SceneKit
import UIKit

/// Soft HT SoftClincherMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftClincherMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHiaBlooms(on: root)
        addHiaStems(on: root)
        addHiaLeaves(on: root)
        addHiaBees(on: root)
        addHiaDew(on: root)
        addHiaGrass(on: root)
        addHiaButterfly(on: root)
        addHiaStone(on: root)
        addHiaSoil(on: root)
        addHiaCloth(on: root)
        addHiaBase(on: root)
        addHiaShadow(on: root)
        polishSoftClincherMossCrestMaterials(on: root)
    }

    private static func addHiaBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHiaBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHiaBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softClincherMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHiaStems(on root: SCNNode) {
        if root.childNode(withName: "htHiaStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHiaStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softClincherMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHiaLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHiaLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHiaLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softClincherMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHiaBees(on root: SCNNode) {
        if root.childNode(withName: "htHiaBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHiaBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softClincherMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHiaDew(on root: SCNNode) {
        if root.childNode(withName: "htHiaDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHiaDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softClincherMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHiaGrass(on root: SCNNode) {
        if root.childNode(withName: "htHiaGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHiaGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softClincherMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHiaButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHiaButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHiaButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softClincherMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHiaStone(on root: SCNNode) {
        if root.childNode(withName: "htHiaStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHiaStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softClincherMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHiaSoil(on root: SCNNode) {
        if root.childNode(withName: "htHiaSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHiaSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softClincherMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHiaCloth(on root: SCNNode) {
        if root.childNode(withName: "htHiaCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHiaCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softClincherMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHiaBase(on root: SCNNode) {
        if root.childNode(withName: "htHiaBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHiaBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softClincherMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHiaShadow(on root: SCNNode) {
        if root.childNode(withName: "htHiaShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHiaShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softClincherMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftClincherMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
