import SceneKit
import UIKit

/// Soft HT SoftShowSheenMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftShowSheenMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBCIBlooms(on: root)
        addBCIStems(on: root)
        addBCILeaves(on: root)
        addBCIBees(on: root)
        addBCIDew(on: root)
        addBCIGrass(on: root)
        addBCIButterfly(on: root)
        addBCIStone(on: root)
        addBCISoil(on: root)
        addBCICloth(on: root)
        addBCIBase(on: root)
        addBCIShadow(on: root)
        polishSoftShowSheenMossCrestMaterials(on: root)
    }

    private static func addBCIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBCIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCIBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softShowSheenMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBCIStems(on root: SCNNode) {
        if root.childNode(withName: "htBCIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCIStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softShowSheenMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBCILeaves(on root: SCNNode) {
        if root.childNode(withName: "htBCILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCILeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softShowSheenMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBCIBees(on root: SCNNode) {
        if root.childNode(withName: "htBCIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCIBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softShowSheenMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBCIDew(on root: SCNNode) {
        if root.childNode(withName: "htBCIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCIDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softShowSheenMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBCIGrass(on root: SCNNode) {
        if root.childNode(withName: "htBCIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCIGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softShowSheenMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBCIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBCIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCIButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softShowSheenMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBCIStone(on root: SCNNode) {
        if root.childNode(withName: "htBCIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCIStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softShowSheenMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBCISoil(on root: SCNNode) {
        if root.childNode(withName: "htBCISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCISoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softShowSheenMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBCICloth(on root: SCNNode) {
        if root.childNode(withName: "htBCICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCICloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softShowSheenMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBCIBase(on root: SCNNode) {
        if root.childNode(withName: "htBCIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCIBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softShowSheenMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBCIShadow(on root: SCNNode) {
        if root.childNode(withName: "htBCIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCIShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softShowSheenMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftShowSheenMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
