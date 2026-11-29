import SceneKit
import UIKit

/// Soft HT SoftCanningShelfMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCanningShelfMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addARWBlooms(on: root)
        addARWStems(on: root)
        addARWLeaves(on: root)
        addARWBees(on: root)
        addARWDew(on: root)
        addARWGrass(on: root)
        addARWButterfly(on: root)
        addARWStone(on: root)
        addARWSoil(on: root)
        addARWCloth(on: root)
        addARWBase(on: root)
        addARWShadow(on: root)
        polishSoftCanningShelfMossCrestMaterials(on: root)
    }

    private static func addARWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htARWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARWBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softCanningShelfMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addARWStems(on root: SCNNode) {
        if root.childNode(withName: "htARWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARWStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softCanningShelfMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addARWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htARWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARWLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softCanningShelfMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addARWBees(on root: SCNNode) {
        if root.childNode(withName: "htARWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARWBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softCanningShelfMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addARWDew(on root: SCNNode) {
        if root.childNode(withName: "htARWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARWDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softCanningShelfMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addARWGrass(on root: SCNNode) {
        if root.childNode(withName: "htARWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARWGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softCanningShelfMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addARWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htARWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARWButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softCanningShelfMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addARWStone(on root: SCNNode) {
        if root.childNode(withName: "htARWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARWStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softCanningShelfMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addARWSoil(on root: SCNNode) {
        if root.childNode(withName: "htARWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARWSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softCanningShelfMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addARWCloth(on root: SCNNode) {
        if root.childNode(withName: "htARWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARWCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softCanningShelfMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addARWBase(on root: SCNNode) {
        if root.childNode(withName: "htARWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARWBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softCanningShelfMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addARWShadow(on root: SCNNode) {
        if root.childNode(withName: "htARWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARWShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softCanningShelfMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCanningShelfMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
