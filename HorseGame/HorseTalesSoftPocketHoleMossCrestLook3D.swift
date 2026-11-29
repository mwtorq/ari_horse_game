import SceneKit
import UIKit

/// Soft HT SoftPocketHoleMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPocketHoleMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDFLBlooms(on: root)
        addDFLStems(on: root)
        addDFLLeaves(on: root)
        addDFLBees(on: root)
        addDFLDew(on: root)
        addDFLGrass(on: root)
        addDFLButterfly(on: root)
        addDFLStone(on: root)
        addDFLSoil(on: root)
        addDFLCloth(on: root)
        addDFLBase(on: root)
        addDFLShadow(on: root)
        polishSoftPocketHoleMossCrestMaterials(on: root)
    }

    private static func addDFLBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDFLBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFLBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softPocketHoleMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDFLStems(on root: SCNNode) {
        if root.childNode(withName: "htDFLStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFLStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softPocketHoleMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDFLLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDFLLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFLLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softPocketHoleMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDFLBees(on root: SCNNode) {
        if root.childNode(withName: "htDFLBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFLBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softPocketHoleMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDFLDew(on root: SCNNode) {
        if root.childNode(withName: "htDFLDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFLDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softPocketHoleMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDFLGrass(on root: SCNNode) {
        if root.childNode(withName: "htDFLGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFLGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softPocketHoleMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDFLButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDFLButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFLButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softPocketHoleMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDFLStone(on root: SCNNode) {
        if root.childNode(withName: "htDFLStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFLStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softPocketHoleMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDFLSoil(on root: SCNNode) {
        if root.childNode(withName: "htDFLSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFLSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softPocketHoleMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDFLCloth(on root: SCNNode) {
        if root.childNode(withName: "htDFLCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFLCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softPocketHoleMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDFLBase(on root: SCNNode) {
        if root.childNode(withName: "htDFLBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFLBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softPocketHoleMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDFLShadow(on root: SCNNode) {
        if root.childNode(withName: "htDFLShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFLShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softPocketHoleMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPocketHoleMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
