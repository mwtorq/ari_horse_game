import SceneKit
import UIKit

/// Soft HT SoftAniseHyssopHerbCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAniseHyssopHerbCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAhhBlooms(on: root)
        addAhhStems(on: root)
        addAhhLeaves(on: root)
        addAhhBees(on: root)
        addAhhDew(on: root)
        addAhhGrass(on: root)
        addAhhButterfly(on: root)
        addAhhStone(on: root)
        addAhhSoil(on: root)
        addAhhCloth(on: root)
        addAhhBase(on: root)
        addAhhShadow(on: root)
        polishSoftAniseHyssopHerbCrestMaterials(on: root)
    }

    private static func addAhhBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAhhBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAhhBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softAniseHyssopHerbCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAhhStems(on root: SCNNode) {
        if root.childNode(withName: "htAhhStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAhhStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softAniseHyssopHerbCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAhhLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAhhLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAhhLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softAniseHyssopHerbCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAhhBees(on root: SCNNode) {
        if root.childNode(withName: "htAhhBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAhhBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softAniseHyssopHerbCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAhhDew(on root: SCNNode) {
        if root.childNode(withName: "htAhhDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAhhDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softAniseHyssopHerbCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAhhGrass(on root: SCNNode) {
        if root.childNode(withName: "htAhhGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAhhGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softAniseHyssopHerbCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAhhButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAhhButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAhhButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softAniseHyssopHerbCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAhhStone(on root: SCNNode) {
        if root.childNode(withName: "htAhhStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAhhStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softAniseHyssopHerbCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAhhSoil(on root: SCNNode) {
        if root.childNode(withName: "htAhhSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAhhSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softAniseHyssopHerbCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAhhCloth(on root: SCNNode) {
        if root.childNode(withName: "htAhhCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAhhCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softAniseHyssopHerbCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAhhBase(on root: SCNNode) {
        if root.childNode(withName: "htAhhBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAhhBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softAniseHyssopHerbCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAhhShadow(on root: SCNNode) {
        if root.childNode(withName: "htAhhShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAhhShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softAniseHyssopHerbCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAniseHyssopHerbCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
