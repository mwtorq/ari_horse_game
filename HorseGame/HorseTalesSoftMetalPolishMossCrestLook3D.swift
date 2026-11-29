import SceneKit
import UIKit

/// Soft HT SoftMetalPolishMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMetalPolishMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBFHBlooms(on: root)
        addBFHStems(on: root)
        addBFHLeaves(on: root)
        addBFHBees(on: root)
        addBFHDew(on: root)
        addBFHGrass(on: root)
        addBFHButterfly(on: root)
        addBFHStone(on: root)
        addBFHSoil(on: root)
        addBFHCloth(on: root)
        addBFHBase(on: root)
        addBFHShadow(on: root)
        polishSoftMetalPolishMossCrestMaterials(on: root)
    }

    private static func addBFHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBFHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFHBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softMetalPolishMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBFHStems(on root: SCNNode) {
        if root.childNode(withName: "htBFHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFHStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softMetalPolishMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBFHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBFHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFHLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softMetalPolishMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBFHBees(on root: SCNNode) {
        if root.childNode(withName: "htBFHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFHBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softMetalPolishMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBFHDew(on root: SCNNode) {
        if root.childNode(withName: "htBFHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFHDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softMetalPolishMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBFHGrass(on root: SCNNode) {
        if root.childNode(withName: "htBFHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFHGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softMetalPolishMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBFHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBFHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFHButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softMetalPolishMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBFHStone(on root: SCNNode) {
        if root.childNode(withName: "htBFHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFHStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softMetalPolishMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBFHSoil(on root: SCNNode) {
        if root.childNode(withName: "htBFHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFHSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softMetalPolishMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBFHCloth(on root: SCNNode) {
        if root.childNode(withName: "htBFHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFHCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softMetalPolishMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBFHBase(on root: SCNNode) {
        if root.childNode(withName: "htBFHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFHBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softMetalPolishMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBFHShadow(on root: SCNNode) {
        if root.childNode(withName: "htBFHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFHShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softMetalPolishMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMetalPolishMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
