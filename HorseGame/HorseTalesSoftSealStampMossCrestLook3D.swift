import SceneKit
import UIKit

/// Soft HT SoftSealStampMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSealStampMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJKQBlooms(on: root)
        addJKQStems(on: root)
        addJKQLeaves(on: root)
        addJKQBees(on: root)
        addJKQDew(on: root)
        addJKQGrass(on: root)
        addJKQButterfly(on: root)
        addJKQStone(on: root)
        addJKQSoil(on: root)
        addJKQCloth(on: root)
        addJKQBase(on: root)
        addJKQShadow(on: root)
        polishSoftSealStampMossCrestMaterials(on: root)
    }

    private static func addJKQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJKQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKQBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softSealStampMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJKQStems(on root: SCNNode) {
        if root.childNode(withName: "htJKQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKQStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softSealStampMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJKQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJKQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKQLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softSealStampMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJKQBees(on root: SCNNode) {
        if root.childNode(withName: "htJKQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKQBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softSealStampMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJKQDew(on root: SCNNode) {
        if root.childNode(withName: "htJKQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKQDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softSealStampMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJKQGrass(on root: SCNNode) {
        if root.childNode(withName: "htJKQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKQGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softSealStampMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJKQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJKQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKQButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softSealStampMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJKQStone(on root: SCNNode) {
        if root.childNode(withName: "htJKQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKQStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softSealStampMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJKQSoil(on root: SCNNode) {
        if root.childNode(withName: "htJKQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKQSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSealStampMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJKQCloth(on root: SCNNode) {
        if root.childNode(withName: "htJKQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKQCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSealStampMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJKQBase(on root: SCNNode) {
        if root.childNode(withName: "htJKQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKQBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSealStampMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJKQShadow(on root: SCNNode) {
        if root.childNode(withName: "htJKQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKQShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSealStampMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSealStampMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
