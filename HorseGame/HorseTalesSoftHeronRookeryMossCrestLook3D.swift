import SceneKit
import UIKit

/// Soft HT SoftHeronRookeryMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHeronRookeryMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCbvBlooms(on: root)
        addCbvStems(on: root)
        addCbvLeaves(on: root)
        addCbvBees(on: root)
        addCbvDew(on: root)
        addCbvGrass(on: root)
        addCbvButterfly(on: root)
        addCbvStone(on: root)
        addCbvSoil(on: root)
        addCbvCloth(on: root)
        addCbvBase(on: root)
        addCbvShadow(on: root)
        polishSoftHeronRookeryMossCrestMaterials(on: root)
    }

    private static func addCbvBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCbvBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCbvBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softHeronRookeryMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCbvStems(on root: SCNNode) {
        if root.childNode(withName: "htCbvStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCbvStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softHeronRookeryMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCbvLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCbvLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCbvLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softHeronRookeryMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCbvBees(on root: SCNNode) {
        if root.childNode(withName: "htCbvBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCbvBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softHeronRookeryMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCbvDew(on root: SCNNode) {
        if root.childNode(withName: "htCbvDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCbvDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softHeronRookeryMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCbvGrass(on root: SCNNode) {
        if root.childNode(withName: "htCbvGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCbvGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softHeronRookeryMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCbvButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCbvButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCbvButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softHeronRookeryMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCbvStone(on root: SCNNode) {
        if root.childNode(withName: "htCbvStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCbvStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softHeronRookeryMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCbvSoil(on root: SCNNode) {
        if root.childNode(withName: "htCbvSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCbvSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softHeronRookeryMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCbvCloth(on root: SCNNode) {
        if root.childNode(withName: "htCbvCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCbvCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softHeronRookeryMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCbvBase(on root: SCNNode) {
        if root.childNode(withName: "htCbvBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCbvBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softHeronRookeryMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCbvShadow(on root: SCNNode) {
        if root.childNode(withName: "htCbvShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCbvShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softHeronRookeryMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHeronRookeryMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
