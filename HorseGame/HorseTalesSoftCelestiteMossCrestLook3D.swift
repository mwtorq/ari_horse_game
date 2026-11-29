import SceneKit
import UIKit

/// Soft HT SoftCelestiteMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCelestiteMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addTiaBlooms(on: root)
        addTiaStems(on: root)
        addTiaLeaves(on: root)
        addTiaBees(on: root)
        addTiaDew(on: root)
        addTiaGrass(on: root)
        addTiaButterfly(on: root)
        addTiaStone(on: root)
        addTiaSoil(on: root)
        addTiaCloth(on: root)
        addTiaBase(on: root)
        addTiaShadow(on: root)
        polishSoftCelestiteMossCrestMaterials(on: root)
    }

    private static func addTiaBlooms(on root: SCNNode) {
        if root.childNode(withName: "htTiaBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTiaBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softCelestiteMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTiaStems(on root: SCNNode) {
        if root.childNode(withName: "htTiaStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTiaStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softCelestiteMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addTiaLeaves(on root: SCNNode) {
        if root.childNode(withName: "htTiaLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTiaLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softCelestiteMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addTiaBees(on root: SCNNode) {
        if root.childNode(withName: "htTiaBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTiaBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softCelestiteMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTiaDew(on root: SCNNode) {
        if root.childNode(withName: "htTiaDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTiaDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softCelestiteMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addTiaGrass(on root: SCNNode) {
        if root.childNode(withName: "htTiaGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTiaGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softCelestiteMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addTiaButterfly(on root: SCNNode) {
        if root.childNode(withName: "htTiaButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTiaButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softCelestiteMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTiaStone(on root: SCNNode) {
        if root.childNode(withName: "htTiaStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTiaStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softCelestiteMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addTiaSoil(on root: SCNNode) {
        if root.childNode(withName: "htTiaSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTiaSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCelestiteMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTiaCloth(on root: SCNNode) {
        if root.childNode(withName: "htTiaCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTiaCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCelestiteMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTiaBase(on root: SCNNode) {
        if root.childNode(withName: "htTiaBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTiaBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCelestiteMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTiaShadow(on root: SCNNode) {
        if root.childNode(withName: "htTiaShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTiaShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCelestiteMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCelestiteMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
