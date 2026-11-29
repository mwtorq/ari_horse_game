import SceneKit
import UIKit

/// Soft HT SoftRockMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRockMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addRoeBlooms(on: root)
        addRoeStems(on: root)
        addRoeLeaves(on: root)
        addRoeBees(on: root)
        addRoeDew(on: root)
        addRoeGrass(on: root)
        addRoeButterfly(on: root)
        addRoeStone(on: root)
        addRoeSoil(on: root)
        addRoeCloth(on: root)
        addRoeBase(on: root)
        addRoeShadow(on: root)
        polishSoftRockMossCrestMaterials(on: root)
    }

    private static func addRoeBlooms(on root: SCNNode) {
        if root.childNode(withName: "htRoeBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRoeBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softRockMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRoeStems(on root: SCNNode) {
        if root.childNode(withName: "htRoeStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRoeStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softRockMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addRoeLeaves(on root: SCNNode) {
        if root.childNode(withName: "htRoeLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRoeLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softRockMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addRoeBees(on root: SCNNode) {
        if root.childNode(withName: "htRoeBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRoeBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softRockMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRoeDew(on root: SCNNode) {
        if root.childNode(withName: "htRoeDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRoeDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softRockMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addRoeGrass(on root: SCNNode) {
        if root.childNode(withName: "htRoeGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRoeGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softRockMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addRoeButterfly(on root: SCNNode) {
        if root.childNode(withName: "htRoeButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRoeButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softRockMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRoeStone(on root: SCNNode) {
        if root.childNode(withName: "htRoeStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRoeStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softRockMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addRoeSoil(on root: SCNNode) {
        if root.childNode(withName: "htRoeSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRoeSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softRockMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRoeCloth(on root: SCNNode) {
        if root.childNode(withName: "htRoeCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRoeCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softRockMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRoeBase(on root: SCNNode) {
        if root.childNode(withName: "htRoeBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRoeBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softRockMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRoeShadow(on root: SCNNode) {
        if root.childNode(withName: "htRoeShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRoeShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softRockMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRockMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
