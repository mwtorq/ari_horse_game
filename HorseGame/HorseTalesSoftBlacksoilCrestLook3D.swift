import SceneKit
import UIKit

/// Soft HT SoftBlacksoilCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBlacksoilCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBsjBlooms(on: root)
        addBsjStems(on: root)
        addBsjLeaves(on: root)
        addBsjBees(on: root)
        addBsjDew(on: root)
        addBsjGrass(on: root)
        addBsjButterfly(on: root)
        addBsjStone(on: root)
        addBsjSoil(on: root)
        addBsjCloth(on: root)
        addBsjBase(on: root)
        addBsjShadow(on: root)
        polishSoftBlacksoilCrestMaterials(on: root)
    }

    private static func addBsjBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBsjBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBsjBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softBlacksoilCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBsjStems(on root: SCNNode) {
        if root.childNode(withName: "htBsjStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBsjStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softBlacksoilCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBsjLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBsjLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBsjLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softBlacksoilCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBsjBees(on root: SCNNode) {
        if root.childNode(withName: "htBsjBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBsjBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softBlacksoilCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBsjDew(on root: SCNNode) {
        if root.childNode(withName: "htBsjDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBsjDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softBlacksoilCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBsjGrass(on root: SCNNode) {
        if root.childNode(withName: "htBsjGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBsjGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softBlacksoilCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBsjButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBsjButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBsjButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softBlacksoilCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBsjStone(on root: SCNNode) {
        if root.childNode(withName: "htBsjStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBsjStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softBlacksoilCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBsjSoil(on root: SCNNode) {
        if root.childNode(withName: "htBsjSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBsjSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBlacksoilCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBsjCloth(on root: SCNNode) {
        if root.childNode(withName: "htBsjCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBsjCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBlacksoilCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBsjBase(on root: SCNNode) {
        if root.childNode(withName: "htBsjBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBsjBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBlacksoilCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBsjShadow(on root: SCNNode) {
        if root.childNode(withName: "htBsjShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBsjShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBlacksoilCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBlacksoilCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
