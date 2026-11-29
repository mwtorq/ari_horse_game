import SceneKit
import UIKit

/// Soft HT SoftMouseHoleMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMouseHoleMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBGIBlooms(on: root)
        addBGIStems(on: root)
        addBGILeaves(on: root)
        addBGIBees(on: root)
        addBGIDew(on: root)
        addBGIGrass(on: root)
        addBGIButterfly(on: root)
        addBGIStone(on: root)
        addBGISoil(on: root)
        addBGICloth(on: root)
        addBGIBase(on: root)
        addBGIShadow(on: root)
        polishSoftMouseHoleMossCrestMaterials(on: root)
    }

    private static func addBGIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBGIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGIBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softMouseHoleMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBGIStems(on root: SCNNode) {
        if root.childNode(withName: "htBGIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGIStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softMouseHoleMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBGILeaves(on root: SCNNode) {
        if root.childNode(withName: "htBGILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGILeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softMouseHoleMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBGIBees(on root: SCNNode) {
        if root.childNode(withName: "htBGIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGIBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softMouseHoleMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBGIDew(on root: SCNNode) {
        if root.childNode(withName: "htBGIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGIDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softMouseHoleMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBGIGrass(on root: SCNNode) {
        if root.childNode(withName: "htBGIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGIGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softMouseHoleMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBGIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBGIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGIButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softMouseHoleMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBGIStone(on root: SCNNode) {
        if root.childNode(withName: "htBGIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGIStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softMouseHoleMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBGISoil(on root: SCNNode) {
        if root.childNode(withName: "htBGISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGISoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softMouseHoleMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBGICloth(on root: SCNNode) {
        if root.childNode(withName: "htBGICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGICloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softMouseHoleMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBGIBase(on root: SCNNode) {
        if root.childNode(withName: "htBGIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGIBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softMouseHoleMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBGIShadow(on root: SCNNode) {
        if root.childNode(withName: "htBGIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGIShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softMouseHoleMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMouseHoleMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
