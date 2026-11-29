import SceneKit
import UIKit

/// Soft HT SoftSwiftTowerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSwiftTowerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBKUBlooms(on: root)
        addBKUStems(on: root)
        addBKULeaves(on: root)
        addBKUBees(on: root)
        addBKUDew(on: root)
        addBKUGrass(on: root)
        addBKUButterfly(on: root)
        addBKUStone(on: root)
        addBKUSoil(on: root)
        addBKUCloth(on: root)
        addBKUBase(on: root)
        addBKUShadow(on: root)
        polishSoftSwiftTowerMossCrestMaterials(on: root)
    }

    private static func addBKUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBKUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKUBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softSwiftTowerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBKUStems(on root: SCNNode) {
        if root.childNode(withName: "htBKUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKUStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softSwiftTowerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBKULeaves(on root: SCNNode) {
        if root.childNode(withName: "htBKULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKULeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softSwiftTowerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBKUBees(on root: SCNNode) {
        if root.childNode(withName: "htBKUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKUBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softSwiftTowerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBKUDew(on root: SCNNode) {
        if root.childNode(withName: "htBKUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKUDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softSwiftTowerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBKUGrass(on root: SCNNode) {
        if root.childNode(withName: "htBKUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKUGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softSwiftTowerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBKUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBKUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKUButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softSwiftTowerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBKUStone(on root: SCNNode) {
        if root.childNode(withName: "htBKUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKUStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softSwiftTowerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBKUSoil(on root: SCNNode) {
        if root.childNode(withName: "htBKUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKUSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softSwiftTowerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBKUCloth(on root: SCNNode) {
        if root.childNode(withName: "htBKUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKUCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softSwiftTowerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBKUBase(on root: SCNNode) {
        if root.childNode(withName: "htBKUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKUBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softSwiftTowerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBKUShadow(on root: SCNNode) {
        if root.childNode(withName: "htBKUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKUShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softSwiftTowerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSwiftTowerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
