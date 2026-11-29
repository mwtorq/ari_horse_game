import SceneKit
import UIKit

/// Soft HT SoftSwissTumblerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSwissTumblerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBRWBlooms(on: root)
        addBRWStems(on: root)
        addBRWLeaves(on: root)
        addBRWBees(on: root)
        addBRWDew(on: root)
        addBRWGrass(on: root)
        addBRWButterfly(on: root)
        addBRWStone(on: root)
        addBRWSoil(on: root)
        addBRWCloth(on: root)
        addBRWBase(on: root)
        addBRWShadow(on: root)
        polishSoftSwissTumblerMossCrestMaterials(on: root)
    }

    private static func addBRWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBRWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRWBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softSwissTumblerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBRWStems(on root: SCNNode) {
        if root.childNode(withName: "htBRWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRWStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softSwissTumblerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBRWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBRWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRWLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softSwissTumblerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBRWBees(on root: SCNNode) {
        if root.childNode(withName: "htBRWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRWBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softSwissTumblerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBRWDew(on root: SCNNode) {
        if root.childNode(withName: "htBRWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRWDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softSwissTumblerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBRWGrass(on root: SCNNode) {
        if root.childNode(withName: "htBRWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRWGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softSwissTumblerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBRWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBRWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRWButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softSwissTumblerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBRWStone(on root: SCNNode) {
        if root.childNode(withName: "htBRWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRWStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softSwissTumblerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBRWSoil(on root: SCNNode) {
        if root.childNode(withName: "htBRWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRWSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softSwissTumblerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBRWCloth(on root: SCNNode) {
        if root.childNode(withName: "htBRWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRWCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softSwissTumblerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBRWBase(on root: SCNNode) {
        if root.childNode(withName: "htBRWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRWBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softSwissTumblerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBRWShadow(on root: SCNNode) {
        if root.childNode(withName: "htBRWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRWShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softSwissTumblerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSwissTumblerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
