import SceneKit
import UIKit

/// Soft HT SoftHyaluronicVialMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHyaluronicVialMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFELBlooms(on: root)
        addFELStems(on: root)
        addFELLeaves(on: root)
        addFELBees(on: root)
        addFELDew(on: root)
        addFELGrass(on: root)
        addFELButterfly(on: root)
        addFELStone(on: root)
        addFELSoil(on: root)
        addFELCloth(on: root)
        addFELBase(on: root)
        addFELShadow(on: root)
        polishSoftHyaluronicVialMossCrestMaterials(on: root)
    }

    private static func addFELBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFELBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFELBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softHyaluronicVialMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFELStems(on root: SCNNode) {
        if root.childNode(withName: "htFELStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFELStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softHyaluronicVialMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFELLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFELLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFELLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softHyaluronicVialMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFELBees(on root: SCNNode) {
        if root.childNode(withName: "htFELBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFELBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softHyaluronicVialMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFELDew(on root: SCNNode) {
        if root.childNode(withName: "htFELDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFELDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softHyaluronicVialMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFELGrass(on root: SCNNode) {
        if root.childNode(withName: "htFELGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFELGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softHyaluronicVialMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFELButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFELButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFELButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softHyaluronicVialMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFELStone(on root: SCNNode) {
        if root.childNode(withName: "htFELStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFELStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softHyaluronicVialMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFELSoil(on root: SCNNode) {
        if root.childNode(withName: "htFELSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFELSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softHyaluronicVialMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFELCloth(on root: SCNNode) {
        if root.childNode(withName: "htFELCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFELCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softHyaluronicVialMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFELBase(on root: SCNNode) {
        if root.childNode(withName: "htFELBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFELBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softHyaluronicVialMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFELShadow(on root: SCNNode) {
        if root.childNode(withName: "htFELShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFELShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softHyaluronicVialMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHyaluronicVialMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
