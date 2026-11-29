import SceneKit
import UIKit

/// Soft HT SoftBuckleRedBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBuckleRedBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKOQBlooms(on: root)
        addKOQStems(on: root)
        addKOQLeaves(on: root)
        addKOQBees(on: root)
        addKOQDew(on: root)
        addKOQGrass(on: root)
        addKOQButterfly(on: root)
        addKOQStone(on: root)
        addKOQSoil(on: root)
        addKOQCloth(on: root)
        addKOQBase(on: root)
        addKOQShadow(on: root)
        polishSoftBuckleRedBarnMossCrestMaterials(on: root)
    }

    private static func addKOQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKOQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOQBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softBuckleRedBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKOQStems(on root: SCNNode) {
        if root.childNode(withName: "htKOQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOQStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softBuckleRedBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKOQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKOQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOQLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softBuckleRedBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKOQBees(on root: SCNNode) {
        if root.childNode(withName: "htKOQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOQBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softBuckleRedBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKOQDew(on root: SCNNode) {
        if root.childNode(withName: "htKOQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOQDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softBuckleRedBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKOQGrass(on root: SCNNode) {
        if root.childNode(withName: "htKOQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOQGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softBuckleRedBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKOQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKOQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOQButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softBuckleRedBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKOQStone(on root: SCNNode) {
        if root.childNode(withName: "htKOQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOQStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softBuckleRedBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKOQSoil(on root: SCNNode) {
        if root.childNode(withName: "htKOQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOQSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBuckleRedBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKOQCloth(on root: SCNNode) {
        if root.childNode(withName: "htKOQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOQCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBuckleRedBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKOQBase(on root: SCNNode) {
        if root.childNode(withName: "htKOQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOQBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBuckleRedBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKOQShadow(on root: SCNNode) {
        if root.childNode(withName: "htKOQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOQShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBuckleRedBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBuckleRedBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
