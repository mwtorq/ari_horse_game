import SceneKit
import UIKit

/// Soft HT SoftPritchelHoleMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPritchelHoleMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCCIBlooms(on: root)
        addCCIStems(on: root)
        addCCILeaves(on: root)
        addCCIBees(on: root)
        addCCIDew(on: root)
        addCCIGrass(on: root)
        addCCIButterfly(on: root)
        addCCIStone(on: root)
        addCCISoil(on: root)
        addCCICloth(on: root)
        addCCIBase(on: root)
        addCCIShadow(on: root)
        polishSoftPritchelHoleMossCrestMaterials(on: root)
    }

    private static func addCCIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCCIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCIBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softPritchelHoleMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCCIStems(on root: SCNNode) {
        if root.childNode(withName: "htCCIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCIStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softPritchelHoleMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCCILeaves(on root: SCNNode) {
        if root.childNode(withName: "htCCILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCILeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softPritchelHoleMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCCIBees(on root: SCNNode) {
        if root.childNode(withName: "htCCIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCIBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softPritchelHoleMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCCIDew(on root: SCNNode) {
        if root.childNode(withName: "htCCIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCIDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softPritchelHoleMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCCIGrass(on root: SCNNode) {
        if root.childNode(withName: "htCCIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCIGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softPritchelHoleMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCCIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCCIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCIButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softPritchelHoleMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCCIStone(on root: SCNNode) {
        if root.childNode(withName: "htCCIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCIStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softPritchelHoleMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCCISoil(on root: SCNNode) {
        if root.childNode(withName: "htCCISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCISoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPritchelHoleMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCCICloth(on root: SCNNode) {
        if root.childNode(withName: "htCCICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCICloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPritchelHoleMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCCIBase(on root: SCNNode) {
        if root.childNode(withName: "htCCIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCIBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPritchelHoleMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCCIShadow(on root: SCNNode) {
        if root.childNode(withName: "htCCIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCIShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPritchelHoleMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPritchelHoleMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
