import SceneKit
import UIKit

/// Soft HT SoftBlackCohoshCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBlackCohoshCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBcoBlooms(on: root)
        addBcoStems(on: root)
        addBcoLeaves(on: root)
        addBcoBees(on: root)
        addBcoDew(on: root)
        addBcoGrass(on: root)
        addBcoButterfly(on: root)
        addBcoStone(on: root)
        addBcoSoil(on: root)
        addBcoCloth(on: root)
        addBcoBase(on: root)
        addBcoShadow(on: root)
        polishSoftBlackCohoshCrestMaterials(on: root)
    }

    private static func addBcoBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBcoBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBcoBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softBlackCohoshCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBcoStems(on root: SCNNode) {
        if root.childNode(withName: "htBcoStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBcoStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softBlackCohoshCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBcoLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBcoLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBcoLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softBlackCohoshCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBcoBees(on root: SCNNode) {
        if root.childNode(withName: "htBcoBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBcoBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softBlackCohoshCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBcoDew(on root: SCNNode) {
        if root.childNode(withName: "htBcoDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBcoDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softBlackCohoshCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBcoGrass(on root: SCNNode) {
        if root.childNode(withName: "htBcoGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBcoGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softBlackCohoshCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBcoButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBcoButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBcoButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softBlackCohoshCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBcoStone(on root: SCNNode) {
        if root.childNode(withName: "htBcoStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBcoStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softBlackCohoshCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBcoSoil(on root: SCNNode) {
        if root.childNode(withName: "htBcoSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBcoSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBlackCohoshCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBcoCloth(on root: SCNNode) {
        if root.childNode(withName: "htBcoCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBcoCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBlackCohoshCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBcoBase(on root: SCNNode) {
        if root.childNode(withName: "htBcoBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBcoBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBlackCohoshCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBcoShadow(on root: SCNNode) {
        if root.childNode(withName: "htBcoShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBcoShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBlackCohoshCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBlackCohoshCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
