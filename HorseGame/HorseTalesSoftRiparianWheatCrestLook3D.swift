import SceneKit
import UIKit

/// Soft HT SoftRiparianWheatCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRiparianWheatCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addRpwBlooms(on: root)
        addRpwStems(on: root)
        addRpwLeaves(on: root)
        addRpwBees(on: root)
        addRpwDew(on: root)
        addRpwGrass(on: root)
        addRpwButterfly(on: root)
        addRpwStone(on: root)
        addRpwSoil(on: root)
        addRpwCloth(on: root)
        addRpwBase(on: root)
        addRpwShadow(on: root)
        polishSoftRiparianWheatCrestMaterials(on: root)
    }

    private static func addRpwBlooms(on root: SCNNode) {
        if root.childNode(withName: "htRpwBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRpwBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softRiparianWheatCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRpwStems(on root: SCNNode) {
        if root.childNode(withName: "htRpwStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRpwStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softRiparianWheatCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addRpwLeaves(on root: SCNNode) {
        if root.childNode(withName: "htRpwLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRpwLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softRiparianWheatCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addRpwBees(on root: SCNNode) {
        if root.childNode(withName: "htRpwBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRpwBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softRiparianWheatCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRpwDew(on root: SCNNode) {
        if root.childNode(withName: "htRpwDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRpwDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softRiparianWheatCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addRpwGrass(on root: SCNNode) {
        if root.childNode(withName: "htRpwGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRpwGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softRiparianWheatCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addRpwButterfly(on root: SCNNode) {
        if root.childNode(withName: "htRpwButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRpwButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softRiparianWheatCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRpwStone(on root: SCNNode) {
        if root.childNode(withName: "htRpwStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRpwStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softRiparianWheatCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addRpwSoil(on root: SCNNode) {
        if root.childNode(withName: "htRpwSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRpwSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softRiparianWheatCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRpwCloth(on root: SCNNode) {
        if root.childNode(withName: "htRpwCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRpwCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softRiparianWheatCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRpwBase(on root: SCNNode) {
        if root.childNode(withName: "htRpwBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRpwBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softRiparianWheatCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRpwShadow(on root: SCNNode) {
        if root.childNode(withName: "htRpwShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRpwShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softRiparianWheatCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRiparianWheatCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
