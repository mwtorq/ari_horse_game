import SceneKit
import UIKit

/// Soft HT SoftBolsterSetMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBolsterSetMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCBIBlooms(on: root)
        addCBIStems(on: root)
        addCBILeaves(on: root)
        addCBIBees(on: root)
        addCBIDew(on: root)
        addCBIGrass(on: root)
        addCBIButterfly(on: root)
        addCBIStone(on: root)
        addCBISoil(on: root)
        addCBICloth(on: root)
        addCBIBase(on: root)
        addCBIShadow(on: root)
        polishSoftBolsterSetMossCrestMaterials(on: root)
    }

    private static func addCBIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCBIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBIBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softBolsterSetMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCBIStems(on root: SCNNode) {
        if root.childNode(withName: "htCBIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBIStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softBolsterSetMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCBILeaves(on root: SCNNode) {
        if root.childNode(withName: "htCBILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBILeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softBolsterSetMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCBIBees(on root: SCNNode) {
        if root.childNode(withName: "htCBIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBIBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softBolsterSetMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCBIDew(on root: SCNNode) {
        if root.childNode(withName: "htCBIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBIDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softBolsterSetMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCBIGrass(on root: SCNNode) {
        if root.childNode(withName: "htCBIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBIGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softBolsterSetMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCBIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCBIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBIButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softBolsterSetMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCBIStone(on root: SCNNode) {
        if root.childNode(withName: "htCBIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBIStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softBolsterSetMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCBISoil(on root: SCNNode) {
        if root.childNode(withName: "htCBISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBISoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBolsterSetMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCBICloth(on root: SCNNode) {
        if root.childNode(withName: "htCBICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBICloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBolsterSetMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCBIBase(on root: SCNNode) {
        if root.childNode(withName: "htCBIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBIBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBolsterSetMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCBIShadow(on root: SCNNode) {
        if root.childNode(withName: "htCBIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBIShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBolsterSetMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBolsterSetMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
