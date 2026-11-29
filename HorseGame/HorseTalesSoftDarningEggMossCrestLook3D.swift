import SceneKit
import UIKit

/// Soft HT SoftDarningEggMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDarningEggMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addTniBlooms(on: root)
        addTniStems(on: root)
        addTniLeaves(on: root)
        addTniBees(on: root)
        addTniDew(on: root)
        addTniGrass(on: root)
        addTniButterfly(on: root)
        addTniStone(on: root)
        addTniSoil(on: root)
        addTniCloth(on: root)
        addTniBase(on: root)
        addTniShadow(on: root)
        polishSoftDarningEggMossCrestMaterials(on: root)
    }

    private static func addTniBlooms(on root: SCNNode) {
        if root.childNode(withName: "htTniBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTniBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softDarningEggMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTniStems(on root: SCNNode) {
        if root.childNode(withName: "htTniStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTniStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softDarningEggMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addTniLeaves(on root: SCNNode) {
        if root.childNode(withName: "htTniLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTniLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softDarningEggMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addTniBees(on root: SCNNode) {
        if root.childNode(withName: "htTniBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTniBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softDarningEggMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTniDew(on root: SCNNode) {
        if root.childNode(withName: "htTniDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTniDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softDarningEggMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addTniGrass(on root: SCNNode) {
        if root.childNode(withName: "htTniGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTniGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softDarningEggMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addTniButterfly(on root: SCNNode) {
        if root.childNode(withName: "htTniButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTniButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softDarningEggMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTniStone(on root: SCNNode) {
        if root.childNode(withName: "htTniStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTniStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softDarningEggMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addTniSoil(on root: SCNNode) {
        if root.childNode(withName: "htTniSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTniSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softDarningEggMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTniCloth(on root: SCNNode) {
        if root.childNode(withName: "htTniCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTniCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softDarningEggMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTniBase(on root: SCNNode) {
        if root.childNode(withName: "htTniBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTniBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softDarningEggMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTniShadow(on root: SCNNode) {
        if root.childNode(withName: "htTniShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTniShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softDarningEggMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDarningEggMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
