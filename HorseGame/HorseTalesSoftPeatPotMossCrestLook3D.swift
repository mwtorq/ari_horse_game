import SceneKit
import UIKit

/// Soft HT SoftPeatPotMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPeatPotMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDPHBlooms(on: root)
        addDPHStems(on: root)
        addDPHLeaves(on: root)
        addDPHBees(on: root)
        addDPHDew(on: root)
        addDPHGrass(on: root)
        addDPHButterfly(on: root)
        addDPHStone(on: root)
        addDPHSoil(on: root)
        addDPHCloth(on: root)
        addDPHBase(on: root)
        addDPHShadow(on: root)
        polishSoftPeatPotMossCrestMaterials(on: root)
    }

    private static func addDPHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDPHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPHBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softPeatPotMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDPHStems(on root: SCNNode) {
        if root.childNode(withName: "htDPHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPHStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softPeatPotMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDPHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDPHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPHLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softPeatPotMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDPHBees(on root: SCNNode) {
        if root.childNode(withName: "htDPHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPHBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softPeatPotMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDPHDew(on root: SCNNode) {
        if root.childNode(withName: "htDPHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPHDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softPeatPotMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDPHGrass(on root: SCNNode) {
        if root.childNode(withName: "htDPHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPHGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softPeatPotMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDPHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDPHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPHButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softPeatPotMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDPHStone(on root: SCNNode) {
        if root.childNode(withName: "htDPHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPHStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softPeatPotMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDPHSoil(on root: SCNNode) {
        if root.childNode(withName: "htDPHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPHSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPeatPotMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDPHCloth(on root: SCNNode) {
        if root.childNode(withName: "htDPHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPHCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPeatPotMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDPHBase(on root: SCNNode) {
        if root.childNode(withName: "htDPHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPHBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPeatPotMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDPHShadow(on root: SCNNode) {
        if root.childNode(withName: "htDPHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPHShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPeatPotMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPeatPotMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
