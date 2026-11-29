import SceneKit
import UIKit

/// Soft HT SoftNibblerBodyMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftNibblerBodyMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEVIBlooms(on: root)
        addEVIStems(on: root)
        addEVILeaves(on: root)
        addEVIBees(on: root)
        addEVIDew(on: root)
        addEVIGrass(on: root)
        addEVIButterfly(on: root)
        addEVIStone(on: root)
        addEVISoil(on: root)
        addEVICloth(on: root)
        addEVIBase(on: root)
        addEVIShadow(on: root)
        polishSoftNibblerBodyMossCrestMaterials(on: root)
    }

    private static func addEVIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEVIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVIBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softNibblerBodyMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEVIStems(on root: SCNNode) {
        if root.childNode(withName: "htEVIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVIStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softNibblerBodyMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEVILeaves(on root: SCNNode) {
        if root.childNode(withName: "htEVILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVILeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softNibblerBodyMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEVIBees(on root: SCNNode) {
        if root.childNode(withName: "htEVIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVIBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softNibblerBodyMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEVIDew(on root: SCNNode) {
        if root.childNode(withName: "htEVIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVIDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softNibblerBodyMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEVIGrass(on root: SCNNode) {
        if root.childNode(withName: "htEVIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVIGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softNibblerBodyMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEVIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEVIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVIButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softNibblerBodyMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEVIStone(on root: SCNNode) {
        if root.childNode(withName: "htEVIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVIStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softNibblerBodyMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEVISoil(on root: SCNNode) {
        if root.childNode(withName: "htEVISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVISoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softNibblerBodyMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEVICloth(on root: SCNNode) {
        if root.childNode(withName: "htEVICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVICloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softNibblerBodyMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEVIBase(on root: SCNNode) {
        if root.childNode(withName: "htEVIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVIBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softNibblerBodyMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEVIShadow(on root: SCNNode) {
        if root.childNode(withName: "htEVIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVIShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softNibblerBodyMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftNibblerBodyMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
