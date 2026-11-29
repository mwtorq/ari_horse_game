import SceneKit
import UIKit

/// Soft HT SoftKingPinMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftKingPinMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addXdwBlooms(on: root)
        addXdwStems(on: root)
        addXdwLeaves(on: root)
        addXdwBees(on: root)
        addXdwDew(on: root)
        addXdwGrass(on: root)
        addXdwButterfly(on: root)
        addXdwStone(on: root)
        addXdwSoil(on: root)
        addXdwCloth(on: root)
        addXdwBase(on: root)
        addXdwShadow(on: root)
        polishSoftKingPinMossCrestMaterials(on: root)
    }

    private static func addXdwBlooms(on root: SCNNode) {
        if root.childNode(withName: "htXdwBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXdwBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softKingPinMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addXdwStems(on root: SCNNode) {
        if root.childNode(withName: "htXdwStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXdwStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softKingPinMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addXdwLeaves(on root: SCNNode) {
        if root.childNode(withName: "htXdwLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXdwLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softKingPinMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addXdwBees(on root: SCNNode) {
        if root.childNode(withName: "htXdwBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXdwBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softKingPinMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addXdwDew(on root: SCNNode) {
        if root.childNode(withName: "htXdwDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXdwDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softKingPinMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addXdwGrass(on root: SCNNode) {
        if root.childNode(withName: "htXdwGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXdwGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softKingPinMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addXdwButterfly(on root: SCNNode) {
        if root.childNode(withName: "htXdwButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXdwButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softKingPinMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addXdwStone(on root: SCNNode) {
        if root.childNode(withName: "htXdwStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXdwStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softKingPinMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addXdwSoil(on root: SCNNode) {
        if root.childNode(withName: "htXdwSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXdwSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softKingPinMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addXdwCloth(on root: SCNNode) {
        if root.childNode(withName: "htXdwCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXdwCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softKingPinMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addXdwBase(on root: SCNNode) {
        if root.childNode(withName: "htXdwBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXdwBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softKingPinMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addXdwShadow(on root: SCNNode) {
        if root.childNode(withName: "htXdwShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXdwShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softKingPinMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftKingPinMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
