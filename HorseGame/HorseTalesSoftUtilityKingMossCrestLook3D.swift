import SceneKit
import UIKit

/// Soft HT SoftUtilityKingMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftUtilityKingMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBQFBlooms(on: root)
        addBQFStems(on: root)
        addBQFLeaves(on: root)
        addBQFBees(on: root)
        addBQFDew(on: root)
        addBQFGrass(on: root)
        addBQFButterfly(on: root)
        addBQFStone(on: root)
        addBQFSoil(on: root)
        addBQFCloth(on: root)
        addBQFBase(on: root)
        addBQFShadow(on: root)
        polishSoftUtilityKingMossCrestMaterials(on: root)
    }

    private static func addBQFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBQFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQFBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softUtilityKingMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBQFStems(on root: SCNNode) {
        if root.childNode(withName: "htBQFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQFStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softUtilityKingMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBQFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBQFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQFLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softUtilityKingMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBQFBees(on root: SCNNode) {
        if root.childNode(withName: "htBQFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQFBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softUtilityKingMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBQFDew(on root: SCNNode) {
        if root.childNode(withName: "htBQFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQFDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softUtilityKingMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBQFGrass(on root: SCNNode) {
        if root.childNode(withName: "htBQFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQFGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softUtilityKingMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBQFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBQFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQFButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softUtilityKingMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBQFStone(on root: SCNNode) {
        if root.childNode(withName: "htBQFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQFStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softUtilityKingMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBQFSoil(on root: SCNNode) {
        if root.childNode(withName: "htBQFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQFSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softUtilityKingMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBQFCloth(on root: SCNNode) {
        if root.childNode(withName: "htBQFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQFCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softUtilityKingMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBQFBase(on root: SCNNode) {
        if root.childNode(withName: "htBQFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQFBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softUtilityKingMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBQFShadow(on root: SCNNode) {
        if root.childNode(withName: "htBQFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQFShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softUtilityKingMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftUtilityKingMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
