import SceneKit
import UIKit

/// Soft HT SoftScrollRedBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftScrollRedBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJIQBlooms(on: root)
        addJIQStems(on: root)
        addJIQLeaves(on: root)
        addJIQBees(on: root)
        addJIQDew(on: root)
        addJIQGrass(on: root)
        addJIQButterfly(on: root)
        addJIQStone(on: root)
        addJIQSoil(on: root)
        addJIQCloth(on: root)
        addJIQBase(on: root)
        addJIQShadow(on: root)
        polishSoftScrollRedBarnMossCrestMaterials(on: root)
    }

    private static func addJIQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJIQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIQBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softScrollRedBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJIQStems(on root: SCNNode) {
        if root.childNode(withName: "htJIQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIQStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softScrollRedBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJIQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJIQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIQLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softScrollRedBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJIQBees(on root: SCNNode) {
        if root.childNode(withName: "htJIQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIQBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softScrollRedBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJIQDew(on root: SCNNode) {
        if root.childNode(withName: "htJIQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIQDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softScrollRedBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJIQGrass(on root: SCNNode) {
        if root.childNode(withName: "htJIQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIQGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softScrollRedBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJIQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJIQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIQButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softScrollRedBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJIQStone(on root: SCNNode) {
        if root.childNode(withName: "htJIQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIQStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softScrollRedBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJIQSoil(on root: SCNNode) {
        if root.childNode(withName: "htJIQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIQSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softScrollRedBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJIQCloth(on root: SCNNode) {
        if root.childNode(withName: "htJIQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIQCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softScrollRedBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJIQBase(on root: SCNNode) {
        if root.childNode(withName: "htJIQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIQBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softScrollRedBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJIQShadow(on root: SCNNode) {
        if root.childNode(withName: "htJIQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIQShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softScrollRedBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftScrollRedBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
