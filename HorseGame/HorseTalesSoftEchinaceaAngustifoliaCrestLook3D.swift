import SceneKit
import UIKit

/// Soft HT SoftEchinaceaAngustifoliaCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftEchinaceaAngustifoliaCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEanBlooms(on: root)
        addEanStems(on: root)
        addEanLeaves(on: root)
        addEanBees(on: root)
        addEanDew(on: root)
        addEanGrass(on: root)
        addEanButterfly(on: root)
        addEanStone(on: root)
        addEanSoil(on: root)
        addEanCloth(on: root)
        addEanBase(on: root)
        addEanShadow(on: root)
        polishSoftEchinaceaAngustifoliaCrestMaterials(on: root)
    }

    private static func addEanBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEanBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEanBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softEchinaceaAngustifoliaCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEanStems(on root: SCNNode) {
        if root.childNode(withName: "htEanStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEanStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softEchinaceaAngustifoliaCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEanLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEanLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEanLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softEchinaceaAngustifoliaCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEanBees(on root: SCNNode) {
        if root.childNode(withName: "htEanBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEanBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softEchinaceaAngustifoliaCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEanDew(on root: SCNNode) {
        if root.childNode(withName: "htEanDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEanDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softEchinaceaAngustifoliaCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEanGrass(on root: SCNNode) {
        if root.childNode(withName: "htEanGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEanGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softEchinaceaAngustifoliaCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEanButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEanButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEanButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softEchinaceaAngustifoliaCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEanStone(on root: SCNNode) {
        if root.childNode(withName: "htEanStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEanStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softEchinaceaAngustifoliaCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEanSoil(on root: SCNNode) {
        if root.childNode(withName: "htEanSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEanSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softEchinaceaAngustifoliaCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEanCloth(on root: SCNNode) {
        if root.childNode(withName: "htEanCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEanCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softEchinaceaAngustifoliaCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEanBase(on root: SCNNode) {
        if root.childNode(withName: "htEanBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEanBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softEchinaceaAngustifoliaCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEanShadow(on root: SCNNode) {
        if root.childNode(withName: "htEanShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEanShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softEchinaceaAngustifoliaCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftEchinaceaAngustifoliaCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
