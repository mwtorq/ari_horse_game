import SceneKit
import UIKit

/// Soft HT SoftCavePearlMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCavePearlMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBslBlooms(on: root)
        addBslStems(on: root)
        addBslLeaves(on: root)
        addBslBees(on: root)
        addBslDew(on: root)
        addBslGrass(on: root)
        addBslButterfly(on: root)
        addBslStone(on: root)
        addBslSoil(on: root)
        addBslCloth(on: root)
        addBslBase(on: root)
        addBslShadow(on: root)
        polishSoftCavePearlMossCrestMaterials(on: root)
    }

    private static func addBslBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBslBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBslBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softCavePearlMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBslStems(on root: SCNNode) {
        if root.childNode(withName: "htBslStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBslStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softCavePearlMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBslLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBslLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBslLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softCavePearlMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBslBees(on root: SCNNode) {
        if root.childNode(withName: "htBslBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBslBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softCavePearlMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBslDew(on root: SCNNode) {
        if root.childNode(withName: "htBslDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBslDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softCavePearlMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBslGrass(on root: SCNNode) {
        if root.childNode(withName: "htBslGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBslGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softCavePearlMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBslButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBslButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBslButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softCavePearlMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBslStone(on root: SCNNode) {
        if root.childNode(withName: "htBslStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBslStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softCavePearlMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBslSoil(on root: SCNNode) {
        if root.childNode(withName: "htBslSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBslSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softCavePearlMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBslCloth(on root: SCNNode) {
        if root.childNode(withName: "htBslCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBslCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softCavePearlMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBslBase(on root: SCNNode) {
        if root.childNode(withName: "htBslBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBslBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softCavePearlMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBslShadow(on root: SCNNode) {
        if root.childNode(withName: "htBslShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBslShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softCavePearlMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCavePearlMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
