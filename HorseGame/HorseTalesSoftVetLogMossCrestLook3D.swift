import SceneKit
import UIKit

/// Soft HT SoftVetLogMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftVetLogMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBDWBlooms(on: root)
        addBDWStems(on: root)
        addBDWLeaves(on: root)
        addBDWBees(on: root)
        addBDWDew(on: root)
        addBDWGrass(on: root)
        addBDWButterfly(on: root)
        addBDWStone(on: root)
        addBDWSoil(on: root)
        addBDWCloth(on: root)
        addBDWBase(on: root)
        addBDWShadow(on: root)
        polishSoftVetLogMossCrestMaterials(on: root)
    }

    private static func addBDWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBDWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDWBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softVetLogMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBDWStems(on root: SCNNode) {
        if root.childNode(withName: "htBDWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDWStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softVetLogMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBDWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBDWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDWLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softVetLogMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBDWBees(on root: SCNNode) {
        if root.childNode(withName: "htBDWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDWBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softVetLogMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBDWDew(on root: SCNNode) {
        if root.childNode(withName: "htBDWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDWDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softVetLogMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBDWGrass(on root: SCNNode) {
        if root.childNode(withName: "htBDWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDWGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softVetLogMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBDWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBDWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDWButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softVetLogMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBDWStone(on root: SCNNode) {
        if root.childNode(withName: "htBDWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDWStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softVetLogMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBDWSoil(on root: SCNNode) {
        if root.childNode(withName: "htBDWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDWSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softVetLogMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBDWCloth(on root: SCNNode) {
        if root.childNode(withName: "htBDWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDWCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softVetLogMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBDWBase(on root: SCNNode) {
        if root.childNode(withName: "htBDWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDWBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softVetLogMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBDWShadow(on root: SCNNode) {
        if root.childNode(withName: "htBDWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDWShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softVetLogMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftVetLogMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
