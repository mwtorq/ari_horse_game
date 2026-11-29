import SceneKit
import UIKit

/// Soft HT SoftGirthOilMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGirthOilMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHVQBlooms(on: root)
        addHVQStems(on: root)
        addHVQLeaves(on: root)
        addHVQBees(on: root)
        addHVQDew(on: root)
        addHVQGrass(on: root)
        addHVQButterfly(on: root)
        addHVQStone(on: root)
        addHVQSoil(on: root)
        addHVQCloth(on: root)
        addHVQBase(on: root)
        addHVQShadow(on: root)
        polishSoftGirthOilMossCrestMaterials(on: root)
    }

    private static func addHVQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHVQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVQBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softGirthOilMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHVQStems(on root: SCNNode) {
        if root.childNode(withName: "htHVQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVQStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softGirthOilMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHVQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHVQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVQLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softGirthOilMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHVQBees(on root: SCNNode) {
        if root.childNode(withName: "htHVQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVQBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softGirthOilMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHVQDew(on root: SCNNode) {
        if root.childNode(withName: "htHVQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVQDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softGirthOilMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHVQGrass(on root: SCNNode) {
        if root.childNode(withName: "htHVQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVQGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softGirthOilMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHVQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHVQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVQButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softGirthOilMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHVQStone(on root: SCNNode) {
        if root.childNode(withName: "htHVQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVQStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softGirthOilMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHVQSoil(on root: SCNNode) {
        if root.childNode(withName: "htHVQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVQSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softGirthOilMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHVQCloth(on root: SCNNode) {
        if root.childNode(withName: "htHVQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVQCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softGirthOilMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHVQBase(on root: SCNNode) {
        if root.childNode(withName: "htHVQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVQBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softGirthOilMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHVQShadow(on root: SCNNode) {
        if root.childNode(withName: "htHVQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVQShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softGirthOilMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGirthOilMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
