import SceneKit
import UIKit

/// Soft HT SoftGuineaHouseMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGuineaHouseMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addASDBlooms(on: root)
        addASDStems(on: root)
        addASDLeaves(on: root)
        addASDBees(on: root)
        addASDDew(on: root)
        addASDGrass(on: root)
        addASDButterfly(on: root)
        addASDStone(on: root)
        addASDSoil(on: root)
        addASDCloth(on: root)
        addASDBase(on: root)
        addASDShadow(on: root)
        polishSoftGuineaHouseMossCrestMaterials(on: root)
    }

    private static func addASDBlooms(on root: SCNNode) {
        if root.childNode(withName: "htASDBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASDBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softGuineaHouseMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addASDStems(on root: SCNNode) {
        if root.childNode(withName: "htASDStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASDStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softGuineaHouseMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addASDLeaves(on root: SCNNode) {
        if root.childNode(withName: "htASDLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASDLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softGuineaHouseMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addASDBees(on root: SCNNode) {
        if root.childNode(withName: "htASDBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASDBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softGuineaHouseMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addASDDew(on root: SCNNode) {
        if root.childNode(withName: "htASDDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASDDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softGuineaHouseMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addASDGrass(on root: SCNNode) {
        if root.childNode(withName: "htASDGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASDGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softGuineaHouseMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addASDButterfly(on root: SCNNode) {
        if root.childNode(withName: "htASDButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASDButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softGuineaHouseMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addASDStone(on root: SCNNode) {
        if root.childNode(withName: "htASDStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASDStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softGuineaHouseMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addASDSoil(on root: SCNNode) {
        if root.childNode(withName: "htASDSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASDSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softGuineaHouseMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addASDCloth(on root: SCNNode) {
        if root.childNode(withName: "htASDCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASDCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softGuineaHouseMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addASDBase(on root: SCNNode) {
        if root.childNode(withName: "htASDBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASDBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softGuineaHouseMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addASDShadow(on root: SCNNode) {
        if root.childNode(withName: "htASDShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASDShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softGuineaHouseMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGuineaHouseMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
