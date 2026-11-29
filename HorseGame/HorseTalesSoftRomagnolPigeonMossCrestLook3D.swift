import SceneKit
import UIKit

/// Soft HT SoftRomagnolPigeonMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRomagnolPigeonMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBQHBlooms(on: root)
        addBQHStems(on: root)
        addBQHLeaves(on: root)
        addBQHBees(on: root)
        addBQHDew(on: root)
        addBQHGrass(on: root)
        addBQHButterfly(on: root)
        addBQHStone(on: root)
        addBQHSoil(on: root)
        addBQHCloth(on: root)
        addBQHBase(on: root)
        addBQHShadow(on: root)
        polishSoftRomagnolPigeonMossCrestMaterials(on: root)
    }

    private static func addBQHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBQHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQHBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softRomagnolPigeonMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBQHStems(on root: SCNNode) {
        if root.childNode(withName: "htBQHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQHStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softRomagnolPigeonMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBQHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBQHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQHLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softRomagnolPigeonMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBQHBees(on root: SCNNode) {
        if root.childNode(withName: "htBQHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQHBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softRomagnolPigeonMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBQHDew(on root: SCNNode) {
        if root.childNode(withName: "htBQHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQHDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softRomagnolPigeonMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBQHGrass(on root: SCNNode) {
        if root.childNode(withName: "htBQHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQHGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softRomagnolPigeonMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBQHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBQHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQHButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softRomagnolPigeonMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBQHStone(on root: SCNNode) {
        if root.childNode(withName: "htBQHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQHStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softRomagnolPigeonMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBQHSoil(on root: SCNNode) {
        if root.childNode(withName: "htBQHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQHSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softRomagnolPigeonMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBQHCloth(on root: SCNNode) {
        if root.childNode(withName: "htBQHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQHCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softRomagnolPigeonMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBQHBase(on root: SCNNode) {
        if root.childNode(withName: "htBQHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQHBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softRomagnolPigeonMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBQHShadow(on root: SCNNode) {
        if root.childNode(withName: "htBQHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQHShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softRomagnolPigeonMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRomagnolPigeonMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
