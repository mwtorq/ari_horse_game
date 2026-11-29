import SceneKit
import UIKit

/// Soft HT SoftFernFossilMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFernFossilMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addOeiBlooms(on: root)
        addOeiStems(on: root)
        addOeiLeaves(on: root)
        addOeiBees(on: root)
        addOeiDew(on: root)
        addOeiGrass(on: root)
        addOeiButterfly(on: root)
        addOeiStone(on: root)
        addOeiSoil(on: root)
        addOeiCloth(on: root)
        addOeiBase(on: root)
        addOeiShadow(on: root)
        polishSoftFernFossilMossCrestMaterials(on: root)
    }

    private static func addOeiBlooms(on root: SCNNode) {
        if root.childNode(withName: "htOeiBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOeiBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softFernFossilMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addOeiStems(on root: SCNNode) {
        if root.childNode(withName: "htOeiStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOeiStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softFernFossilMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addOeiLeaves(on root: SCNNode) {
        if root.childNode(withName: "htOeiLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOeiLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softFernFossilMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addOeiBees(on root: SCNNode) {
        if root.childNode(withName: "htOeiBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOeiBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softFernFossilMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addOeiDew(on root: SCNNode) {
        if root.childNode(withName: "htOeiDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOeiDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softFernFossilMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addOeiGrass(on root: SCNNode) {
        if root.childNode(withName: "htOeiGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOeiGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softFernFossilMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addOeiButterfly(on root: SCNNode) {
        if root.childNode(withName: "htOeiButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOeiButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softFernFossilMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addOeiStone(on root: SCNNode) {
        if root.childNode(withName: "htOeiStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOeiStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softFernFossilMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addOeiSoil(on root: SCNNode) {
        if root.childNode(withName: "htOeiSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOeiSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softFernFossilMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addOeiCloth(on root: SCNNode) {
        if root.childNode(withName: "htOeiCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOeiCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softFernFossilMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addOeiBase(on root: SCNNode) {
        if root.childNode(withName: "htOeiBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOeiBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softFernFossilMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addOeiShadow(on root: SCNNode) {
        if root.childNode(withName: "htOeiShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOeiShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softFernFossilMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFernFossilMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
