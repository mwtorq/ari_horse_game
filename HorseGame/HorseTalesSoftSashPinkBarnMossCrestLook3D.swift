import SceneKit
import UIKit

/// Soft HT SoftSashPinkBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSashPinkBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addISQBlooms(on: root)
        addISQStems(on: root)
        addISQLeaves(on: root)
        addISQBees(on: root)
        addISQDew(on: root)
        addISQGrass(on: root)
        addISQButterfly(on: root)
        addISQStone(on: root)
        addISQSoil(on: root)
        addISQCloth(on: root)
        addISQBase(on: root)
        addISQShadow(on: root)
        polishSoftSashPinkBarnMossCrestMaterials(on: root)
    }

    private static func addISQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htISQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISQBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softSashPinkBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addISQStems(on root: SCNNode) {
        if root.childNode(withName: "htISQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISQStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softSashPinkBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addISQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htISQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISQLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softSashPinkBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addISQBees(on root: SCNNode) {
        if root.childNode(withName: "htISQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISQBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softSashPinkBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addISQDew(on root: SCNNode) {
        if root.childNode(withName: "htISQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISQDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softSashPinkBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addISQGrass(on root: SCNNode) {
        if root.childNode(withName: "htISQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISQGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softSashPinkBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addISQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htISQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISQButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softSashPinkBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addISQStone(on root: SCNNode) {
        if root.childNode(withName: "htISQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISQStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softSashPinkBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addISQSoil(on root: SCNNode) {
        if root.childNode(withName: "htISQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISQSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSashPinkBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addISQCloth(on root: SCNNode) {
        if root.childNode(withName: "htISQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISQCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSashPinkBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addISQBase(on root: SCNNode) {
        if root.childNode(withName: "htISQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISQBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSashPinkBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addISQShadow(on root: SCNNode) {
        if root.childNode(withName: "htISQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISQShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSashPinkBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSashPinkBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
