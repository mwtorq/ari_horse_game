import SceneKit
import UIKit

/// Soft HT SoftKaolinPoulticeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftKaolinPoulticeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFDWBlooms(on: root)
        addFDWStems(on: root)
        addFDWLeaves(on: root)
        addFDWBees(on: root)
        addFDWDew(on: root)
        addFDWGrass(on: root)
        addFDWButterfly(on: root)
        addFDWStone(on: root)
        addFDWSoil(on: root)
        addFDWCloth(on: root)
        addFDWBase(on: root)
        addFDWShadow(on: root)
        polishSoftKaolinPoulticeMossCrestMaterials(on: root)
    }

    private static func addFDWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFDWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDWBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softKaolinPoulticeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFDWStems(on root: SCNNode) {
        if root.childNode(withName: "htFDWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDWStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softKaolinPoulticeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFDWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFDWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDWLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softKaolinPoulticeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFDWBees(on root: SCNNode) {
        if root.childNode(withName: "htFDWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDWBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softKaolinPoulticeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFDWDew(on root: SCNNode) {
        if root.childNode(withName: "htFDWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDWDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softKaolinPoulticeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFDWGrass(on root: SCNNode) {
        if root.childNode(withName: "htFDWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDWGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softKaolinPoulticeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFDWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFDWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDWButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softKaolinPoulticeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFDWStone(on root: SCNNode) {
        if root.childNode(withName: "htFDWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDWStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softKaolinPoulticeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFDWSoil(on root: SCNNode) {
        if root.childNode(withName: "htFDWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDWSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softKaolinPoulticeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFDWCloth(on root: SCNNode) {
        if root.childNode(withName: "htFDWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDWCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softKaolinPoulticeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFDWBase(on root: SCNNode) {
        if root.childNode(withName: "htFDWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDWBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softKaolinPoulticeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFDWShadow(on root: SCNNode) {
        if root.childNode(withName: "htFDWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDWShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softKaolinPoulticeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftKaolinPoulticeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
