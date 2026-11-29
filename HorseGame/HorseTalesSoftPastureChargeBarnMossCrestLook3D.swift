import SceneKit
import UIKit

/// Soft HT SoftPastureChargeBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPastureChargeBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGZLBlooms(on: root)
        addGZLStems(on: root)
        addGZLLeaves(on: root)
        addGZLBees(on: root)
        addGZLDew(on: root)
        addGZLGrass(on: root)
        addGZLButterfly(on: root)
        addGZLStone(on: root)
        addGZLSoil(on: root)
        addGZLCloth(on: root)
        addGZLBase(on: root)
        addGZLShadow(on: root)
        polishSoftPastureChargeBarnMossCrestMaterials(on: root)
    }

    private static func addGZLBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGZLBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZLBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softPastureChargeBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGZLStems(on root: SCNNode) {
        if root.childNode(withName: "htGZLStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZLStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softPastureChargeBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGZLLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGZLLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZLLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softPastureChargeBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGZLBees(on root: SCNNode) {
        if root.childNode(withName: "htGZLBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZLBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softPastureChargeBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGZLDew(on root: SCNNode) {
        if root.childNode(withName: "htGZLDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZLDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softPastureChargeBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGZLGrass(on root: SCNNode) {
        if root.childNode(withName: "htGZLGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZLGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softPastureChargeBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGZLButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGZLButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZLButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softPastureChargeBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGZLStone(on root: SCNNode) {
        if root.childNode(withName: "htGZLStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZLStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softPastureChargeBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGZLSoil(on root: SCNNode) {
        if root.childNode(withName: "htGZLSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZLSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPastureChargeBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGZLCloth(on root: SCNNode) {
        if root.childNode(withName: "htGZLCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZLCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPastureChargeBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGZLBase(on root: SCNNode) {
        if root.childNode(withName: "htGZLBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZLBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPastureChargeBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGZLShadow(on root: SCNNode) {
        if root.childNode(withName: "htGZLShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZLShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPastureChargeBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPastureChargeBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
