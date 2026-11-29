import SceneKit
import UIKit

/// Soft HT SoftLeadMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLeadMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addYjwBlooms(on: root)
        addYjwStems(on: root)
        addYjwLeaves(on: root)
        addYjwBees(on: root)
        addYjwDew(on: root)
        addYjwGrass(on: root)
        addYjwButterfly(on: root)
        addYjwStone(on: root)
        addYjwSoil(on: root)
        addYjwCloth(on: root)
        addYjwBase(on: root)
        addYjwShadow(on: root)
        polishSoftLeadMossCrestMaterials(on: root)
    }

    private static func addYjwBlooms(on root: SCNNode) {
        if root.childNode(withName: "htYjwBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYjwBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softLeadMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addYjwStems(on root: SCNNode) {
        if root.childNode(withName: "htYjwStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYjwStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softLeadMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addYjwLeaves(on root: SCNNode) {
        if root.childNode(withName: "htYjwLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYjwLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softLeadMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addYjwBees(on root: SCNNode) {
        if root.childNode(withName: "htYjwBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYjwBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softLeadMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addYjwDew(on root: SCNNode) {
        if root.childNode(withName: "htYjwDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYjwDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softLeadMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addYjwGrass(on root: SCNNode) {
        if root.childNode(withName: "htYjwGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYjwGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softLeadMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addYjwButterfly(on root: SCNNode) {
        if root.childNode(withName: "htYjwButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYjwButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softLeadMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addYjwStone(on root: SCNNode) {
        if root.childNode(withName: "htYjwStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYjwStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softLeadMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addYjwSoil(on root: SCNNode) {
        if root.childNode(withName: "htYjwSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYjwSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softLeadMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addYjwCloth(on root: SCNNode) {
        if root.childNode(withName: "htYjwCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYjwCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softLeadMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addYjwBase(on root: SCNNode) {
        if root.childNode(withName: "htYjwBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYjwBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softLeadMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addYjwShadow(on root: SCNNode) {
        if root.childNode(withName: "htYjwShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYjwShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softLeadMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLeadMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
