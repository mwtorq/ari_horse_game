import SceneKit
import UIKit

/// Soft HT SoftDeodorizerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDeodorizerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBFWBlooms(on: root)
        addBFWStems(on: root)
        addBFWLeaves(on: root)
        addBFWBees(on: root)
        addBFWDew(on: root)
        addBFWGrass(on: root)
        addBFWButterfly(on: root)
        addBFWStone(on: root)
        addBFWSoil(on: root)
        addBFWCloth(on: root)
        addBFWBase(on: root)
        addBFWShadow(on: root)
        polishSoftDeodorizerMossCrestMaterials(on: root)
    }

    private static func addBFWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBFWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFWBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softDeodorizerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBFWStems(on root: SCNNode) {
        if root.childNode(withName: "htBFWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFWStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softDeodorizerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBFWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBFWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFWLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softDeodorizerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBFWBees(on root: SCNNode) {
        if root.childNode(withName: "htBFWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFWBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softDeodorizerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBFWDew(on root: SCNNode) {
        if root.childNode(withName: "htBFWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFWDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softDeodorizerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBFWGrass(on root: SCNNode) {
        if root.childNode(withName: "htBFWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFWGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softDeodorizerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBFWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBFWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFWButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softDeodorizerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBFWStone(on root: SCNNode) {
        if root.childNode(withName: "htBFWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFWStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softDeodorizerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBFWSoil(on root: SCNNode) {
        if root.childNode(withName: "htBFWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFWSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softDeodorizerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBFWCloth(on root: SCNNode) {
        if root.childNode(withName: "htBFWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFWCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softDeodorizerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBFWBase(on root: SCNNode) {
        if root.childNode(withName: "htBFWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFWBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softDeodorizerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBFWShadow(on root: SCNNode) {
        if root.childNode(withName: "htBFWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFWShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softDeodorizerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDeodorizerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
