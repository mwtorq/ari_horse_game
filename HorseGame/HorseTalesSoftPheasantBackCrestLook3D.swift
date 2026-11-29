import SceneKit
import UIKit

/// Soft HT SoftPheasantBackCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPheasantBackCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBopBlooms(on: root)
        addBopStems(on: root)
        addBopLeaves(on: root)
        addBopBees(on: root)
        addBopDew(on: root)
        addBopGrass(on: root)
        addBopButterfly(on: root)
        addBopStone(on: root)
        addBopSoil(on: root)
        addBopCloth(on: root)
        addBopBase(on: root)
        addBopShadow(on: root)
        polishSoftPheasantBackCrestMaterials(on: root)
    }

    private static func addBopBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBopBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBopBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softPheasantBackCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBopStems(on root: SCNNode) {
        if root.childNode(withName: "htBopStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBopStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softPheasantBackCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBopLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBopLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBopLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softPheasantBackCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBopBees(on root: SCNNode) {
        if root.childNode(withName: "htBopBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBopBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softPheasantBackCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBopDew(on root: SCNNode) {
        if root.childNode(withName: "htBopDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBopDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softPheasantBackCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBopGrass(on root: SCNNode) {
        if root.childNode(withName: "htBopGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBopGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softPheasantBackCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBopButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBopButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBopButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softPheasantBackCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBopStone(on root: SCNNode) {
        if root.childNode(withName: "htBopStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBopStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softPheasantBackCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBopSoil(on root: SCNNode) {
        if root.childNode(withName: "htBopSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBopSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPheasantBackCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBopCloth(on root: SCNNode) {
        if root.childNode(withName: "htBopCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBopCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPheasantBackCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBopBase(on root: SCNNode) {
        if root.childNode(withName: "htBopBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBopBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPheasantBackCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBopShadow(on root: SCNNode) {
        if root.childNode(withName: "htBopShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBopShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPheasantBackCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPheasantBackCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
