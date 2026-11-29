import SceneKit
import UIKit

/// Soft HT SoftCoralFungusCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCoralFungusCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEcdBlooms(on: root)
        addEcdStems(on: root)
        addEcdLeaves(on: root)
        addEcdBees(on: root)
        addEcdDew(on: root)
        addEcdGrass(on: root)
        addEcdButterfly(on: root)
        addEcdStone(on: root)
        addEcdSoil(on: root)
        addEcdCloth(on: root)
        addEcdBase(on: root)
        addEcdShadow(on: root)
        polishSoftCoralFungusCrestMaterials(on: root)
    }

    private static func addEcdBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEcdBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEcdBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softCoralFungusCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEcdStems(on root: SCNNode) {
        if root.childNode(withName: "htEcdStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEcdStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softCoralFungusCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEcdLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEcdLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEcdLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softCoralFungusCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEcdBees(on root: SCNNode) {
        if root.childNode(withName: "htEcdBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEcdBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softCoralFungusCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEcdDew(on root: SCNNode) {
        if root.childNode(withName: "htEcdDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEcdDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softCoralFungusCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEcdGrass(on root: SCNNode) {
        if root.childNode(withName: "htEcdGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEcdGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softCoralFungusCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEcdButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEcdButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEcdButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softCoralFungusCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEcdStone(on root: SCNNode) {
        if root.childNode(withName: "htEcdStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEcdStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softCoralFungusCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEcdSoil(on root: SCNNode) {
        if root.childNode(withName: "htEcdSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEcdSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCoralFungusCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEcdCloth(on root: SCNNode) {
        if root.childNode(withName: "htEcdCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEcdCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCoralFungusCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEcdBase(on root: SCNNode) {
        if root.childNode(withName: "htEcdBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEcdBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCoralFungusCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEcdShadow(on root: SCNNode) {
        if root.childNode(withName: "htEcdShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEcdShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCoralFungusCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCoralFungusCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
