import SceneKit
import UIKit

/// Soft HT SoftTubeFitBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTubeFitBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJRQBlooms(on: root)
        addJRQStems(on: root)
        addJRQLeaves(on: root)
        addJRQBees(on: root)
        addJRQDew(on: root)
        addJRQGrass(on: root)
        addJRQButterfly(on: root)
        addJRQStone(on: root)
        addJRQSoil(on: root)
        addJRQCloth(on: root)
        addJRQBase(on: root)
        addJRQShadow(on: root)
        polishSoftTubeFitBarnMossCrestMaterials(on: root)
    }

    private static func addJRQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJRQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRQBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softTubeFitBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJRQStems(on root: SCNNode) {
        if root.childNode(withName: "htJRQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRQStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softTubeFitBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJRQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJRQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRQLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softTubeFitBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJRQBees(on root: SCNNode) {
        if root.childNode(withName: "htJRQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRQBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softTubeFitBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJRQDew(on root: SCNNode) {
        if root.childNode(withName: "htJRQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRQDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softTubeFitBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJRQGrass(on root: SCNNode) {
        if root.childNode(withName: "htJRQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRQGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softTubeFitBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJRQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJRQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRQButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softTubeFitBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJRQStone(on root: SCNNode) {
        if root.childNode(withName: "htJRQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRQStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softTubeFitBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJRQSoil(on root: SCNNode) {
        if root.childNode(withName: "htJRQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRQSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softTubeFitBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJRQCloth(on root: SCNNode) {
        if root.childNode(withName: "htJRQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRQCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softTubeFitBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJRQBase(on root: SCNNode) {
        if root.childNode(withName: "htJRQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRQBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softTubeFitBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJRQShadow(on root: SCNNode) {
        if root.childNode(withName: "htJRQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRQShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softTubeFitBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTubeFitBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
