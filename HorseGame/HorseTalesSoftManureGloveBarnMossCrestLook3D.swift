import SceneKit
import UIKit

/// Soft HT SoftManureGloveBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftManureGloveBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGYIBlooms(on: root)
        addGYIStems(on: root)
        addGYILeaves(on: root)
        addGYIBees(on: root)
        addGYIDew(on: root)
        addGYIGrass(on: root)
        addGYIButterfly(on: root)
        addGYIStone(on: root)
        addGYISoil(on: root)
        addGYICloth(on: root)
        addGYIBase(on: root)
        addGYIShadow(on: root)
        polishSoftManureGloveBarnMossCrestMaterials(on: root)
    }

    private static func addGYIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGYIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYIBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softManureGloveBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGYIStems(on root: SCNNode) {
        if root.childNode(withName: "htGYIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYIStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softManureGloveBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGYILeaves(on root: SCNNode) {
        if root.childNode(withName: "htGYILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYILeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softManureGloveBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGYIBees(on root: SCNNode) {
        if root.childNode(withName: "htGYIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYIBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softManureGloveBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGYIDew(on root: SCNNode) {
        if root.childNode(withName: "htGYIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYIDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softManureGloveBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGYIGrass(on root: SCNNode) {
        if root.childNode(withName: "htGYIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYIGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softManureGloveBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGYIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGYIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYIButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softManureGloveBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGYIStone(on root: SCNNode) {
        if root.childNode(withName: "htGYIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYIStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softManureGloveBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGYISoil(on root: SCNNode) {
        if root.childNode(withName: "htGYISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYISoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softManureGloveBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGYICloth(on root: SCNNode) {
        if root.childNode(withName: "htGYICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYICloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softManureGloveBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGYIBase(on root: SCNNode) {
        if root.childNode(withName: "htGYIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYIBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softManureGloveBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGYIShadow(on root: SCNNode) {
        if root.childNode(withName: "htGYIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYIShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softManureGloveBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftManureGloveBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
