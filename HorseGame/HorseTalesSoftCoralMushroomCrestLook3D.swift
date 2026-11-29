import SceneKit
import UIKit

/// Soft HT SoftCoralMushroomCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCoralMushroomCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCrlBlooms(on: root)
        addCrlStems(on: root)
        addCrlLeaves(on: root)
        addCrlBees(on: root)
        addCrlDew(on: root)
        addCrlGrass(on: root)
        addCrlButterfly(on: root)
        addCrlStone(on: root)
        addCrlSoil(on: root)
        addCrlCloth(on: root)
        addCrlBase(on: root)
        addCrlShadow(on: root)
        polishSoftCoralMushroomCrestMaterials(on: root)
    }

    private static func addCrlBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCrlBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCrlBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softCoralMushroomCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCrlStems(on root: SCNNode) {
        if root.childNode(withName: "htCrlStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCrlStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softCoralMushroomCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCrlLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCrlLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCrlLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softCoralMushroomCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCrlBees(on root: SCNNode) {
        if root.childNode(withName: "htCrlBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCrlBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softCoralMushroomCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCrlDew(on root: SCNNode) {
        if root.childNode(withName: "htCrlDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCrlDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softCoralMushroomCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCrlGrass(on root: SCNNode) {
        if root.childNode(withName: "htCrlGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCrlGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softCoralMushroomCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCrlButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCrlButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCrlButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softCoralMushroomCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCrlStone(on root: SCNNode) {
        if root.childNode(withName: "htCrlStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCrlStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softCoralMushroomCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCrlSoil(on root: SCNNode) {
        if root.childNode(withName: "htCrlSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCrlSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCoralMushroomCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCrlCloth(on root: SCNNode) {
        if root.childNode(withName: "htCrlCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCrlCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCoralMushroomCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCrlBase(on root: SCNNode) {
        if root.childNode(withName: "htCrlBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCrlBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCoralMushroomCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCrlShadow(on root: SCNNode) {
        if root.childNode(withName: "htCrlShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCrlShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCoralMushroomCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCoralMushroomCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
