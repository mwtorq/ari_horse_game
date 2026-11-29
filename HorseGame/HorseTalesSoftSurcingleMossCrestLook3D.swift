import SceneKit
import UIKit

/// Soft HT SoftSurcingleMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSurcingleMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBbfBlooms(on: root)
        addBbfStems(on: root)
        addBbfLeaves(on: root)
        addBbfBees(on: root)
        addBbfDew(on: root)
        addBbfGrass(on: root)
        addBbfButterfly(on: root)
        addBbfStone(on: root)
        addBbfSoil(on: root)
        addBbfCloth(on: root)
        addBbfBase(on: root)
        addBbfShadow(on: root)
        polishSoftSurcingleMossCrestMaterials(on: root)
    }

    private static func addBbfBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBbfBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBbfBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softSurcingleMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBbfStems(on root: SCNNode) {
        if root.childNode(withName: "htBbfStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBbfStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softSurcingleMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBbfLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBbfLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBbfLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softSurcingleMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBbfBees(on root: SCNNode) {
        if root.childNode(withName: "htBbfBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBbfBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softSurcingleMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBbfDew(on root: SCNNode) {
        if root.childNode(withName: "htBbfDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBbfDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softSurcingleMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBbfGrass(on root: SCNNode) {
        if root.childNode(withName: "htBbfGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBbfGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softSurcingleMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBbfButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBbfButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBbfButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softSurcingleMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBbfStone(on root: SCNNode) {
        if root.childNode(withName: "htBbfStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBbfStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softSurcingleMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBbfSoil(on root: SCNNode) {
        if root.childNode(withName: "htBbfSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBbfSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softSurcingleMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBbfCloth(on root: SCNNode) {
        if root.childNode(withName: "htBbfCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBbfCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softSurcingleMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBbfBase(on root: SCNNode) {
        if root.childNode(withName: "htBbfBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBbfBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softSurcingleMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBbfShadow(on root: SCNNode) {
        if root.childNode(withName: "htBbfShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBbfShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softSurcingleMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSurcingleMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
