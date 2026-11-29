import SceneKit
import UIKit

/// Soft HT SoftThreadRedBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftThreadRedBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJYQBlooms(on: root)
        addJYQStems(on: root)
        addJYQLeaves(on: root)
        addJYQBees(on: root)
        addJYQDew(on: root)
        addJYQGrass(on: root)
        addJYQButterfly(on: root)
        addJYQStone(on: root)
        addJYQSoil(on: root)
        addJYQCloth(on: root)
        addJYQBase(on: root)
        addJYQShadow(on: root)
        polishSoftThreadRedBarnMossCrestMaterials(on: root)
    }

    private static func addJYQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJYQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYQBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softThreadRedBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJYQStems(on root: SCNNode) {
        if root.childNode(withName: "htJYQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYQStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softThreadRedBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJYQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJYQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYQLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softThreadRedBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJYQBees(on root: SCNNode) {
        if root.childNode(withName: "htJYQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYQBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softThreadRedBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJYQDew(on root: SCNNode) {
        if root.childNode(withName: "htJYQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYQDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softThreadRedBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJYQGrass(on root: SCNNode) {
        if root.childNode(withName: "htJYQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYQGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softThreadRedBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJYQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJYQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYQButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softThreadRedBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJYQStone(on root: SCNNode) {
        if root.childNode(withName: "htJYQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYQStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softThreadRedBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJYQSoil(on root: SCNNode) {
        if root.childNode(withName: "htJYQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYQSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softThreadRedBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJYQCloth(on root: SCNNode) {
        if root.childNode(withName: "htJYQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYQCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softThreadRedBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJYQBase(on root: SCNNode) {
        if root.childNode(withName: "htJYQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYQBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softThreadRedBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJYQShadow(on root: SCNNode) {
        if root.childNode(withName: "htJYQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYQShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softThreadRedBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftThreadRedBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
