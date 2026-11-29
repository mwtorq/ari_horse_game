import SceneKit
import UIKit

/// Soft HT SoftEchinaceaCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftEchinaceaCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEccBlooms(on: root)
        addEccStems(on: root)
        addEccLeaves(on: root)
        addEccBees(on: root)
        addEccDew(on: root)
        addEccGrass(on: root)
        addEccButterfly(on: root)
        addEccStone(on: root)
        addEccSoil(on: root)
        addEccCloth(on: root)
        addEccBase(on: root)
        addEccShadow(on: root)
        polishSoftEchinaceaCrestMaterials(on: root)
    }

    private static func addEccBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEccBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEccBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softEchinaceaCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEccStems(on root: SCNNode) {
        if root.childNode(withName: "htEccStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEccStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softEchinaceaCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEccLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEccLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEccLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softEchinaceaCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEccBees(on root: SCNNode) {
        if root.childNode(withName: "htEccBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEccBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softEchinaceaCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEccDew(on root: SCNNode) {
        if root.childNode(withName: "htEccDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEccDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softEchinaceaCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEccGrass(on root: SCNNode) {
        if root.childNode(withName: "htEccGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEccGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softEchinaceaCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEccButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEccButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEccButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softEchinaceaCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEccStone(on root: SCNNode) {
        if root.childNode(withName: "htEccStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEccStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softEchinaceaCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEccSoil(on root: SCNNode) {
        if root.childNode(withName: "htEccSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEccSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softEchinaceaCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEccCloth(on root: SCNNode) {
        if root.childNode(withName: "htEccCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEccCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softEchinaceaCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEccBase(on root: SCNNode) {
        if root.childNode(withName: "htEccBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEccBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softEchinaceaCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEccShadow(on root: SCNNode) {
        if root.childNode(withName: "htEccShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEccShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softEchinaceaCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftEchinaceaCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
