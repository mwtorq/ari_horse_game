import SceneKit
import UIKit

/// Soft HT SoftFirstAidKitMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFirstAidKitMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBASBlooms(on: root)
        addBASStems(on: root)
        addBASLeaves(on: root)
        addBASBees(on: root)
        addBASDew(on: root)
        addBASGrass(on: root)
        addBASButterfly(on: root)
        addBASStone(on: root)
        addBASSoil(on: root)
        addBASCloth(on: root)
        addBASBase(on: root)
        addBASShadow(on: root)
        polishSoftFirstAidKitMossCrestMaterials(on: root)
    }

    private static func addBASBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBASBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBASBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softFirstAidKitMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBASStems(on root: SCNNode) {
        if root.childNode(withName: "htBASStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBASStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softFirstAidKitMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBASLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBASLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBASLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softFirstAidKitMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBASBees(on root: SCNNode) {
        if root.childNode(withName: "htBASBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBASBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softFirstAidKitMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBASDew(on root: SCNNode) {
        if root.childNode(withName: "htBASDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBASDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softFirstAidKitMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBASGrass(on root: SCNNode) {
        if root.childNode(withName: "htBASGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBASGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softFirstAidKitMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBASButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBASButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBASButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softFirstAidKitMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBASStone(on root: SCNNode) {
        if root.childNode(withName: "htBASStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBASStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softFirstAidKitMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBASSoil(on root: SCNNode) {
        if root.childNode(withName: "htBASSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBASSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softFirstAidKitMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBASCloth(on root: SCNNode) {
        if root.childNode(withName: "htBASCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBASCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softFirstAidKitMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBASBase(on root: SCNNode) {
        if root.childNode(withName: "htBASBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBASBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softFirstAidKitMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBASShadow(on root: SCNNode) {
        if root.childNode(withName: "htBASShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBASShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softFirstAidKitMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFirstAidKitMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
