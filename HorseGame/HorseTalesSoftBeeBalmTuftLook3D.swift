import SceneKit
import UIKit

/// Soft HT SoftBeeBalmTuft accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBeeBalmTuftLook3D {

    static func applyAll(on root: SCNNode) {
        addBbtBlooms(on: root)
        addBbtStems(on: root)
        addBbtLeaves(on: root)
        addBbtBees(on: root)
        addBbtDew(on: root)
        addBbtGrass(on: root)
        addBbtButterfly(on: root)
        addBbtStone(on: root)
        addBbtSoil(on: root)
        addBbtCloth(on: root)
        addBbtBase(on: root)
        addBbtShadow(on: root)
        polishSoftBeeBalmTuftMaterials(on: root)
    }

    private static func addBbtBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBbtBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBbtBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softBeeBalmTuftBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.51 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBbtStems(on root: SCNNode) {
        if root.childNode(withName: "htBbtStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBbtStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softBeeBalmTuftStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.51 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBbtLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBbtLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBbtLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softBeeBalmTuftLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.46)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBbtBees(on root: SCNNode) {
        if root.childNode(withName: "htBbtBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBbtBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softBeeBalmTuftBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.61)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBbtDew(on root: SCNNode) {
        if root.childNode(withName: "htBbtDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBbtDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softBeeBalmTuftDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.56)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBbtGrass(on root: SCNNode) {
        if root.childNode(withName: "htBbtGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBbtGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softBeeBalmTuftGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.41)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBbtButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBbtButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBbtButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softBeeBalmTuftButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.66)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBbtStone(on root: SCNNode) {
        if root.childNode(withName: "htBbtStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBbtStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softBeeBalmTuftStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.66)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBbtSoil(on root: SCNNode) {
        if root.childNode(withName: "htBbtSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBbtSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBeeBalmTuftSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.56)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBbtCloth(on root: SCNNode) {
        if root.childNode(withName: "htBbtCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBbtCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBeeBalmTuftCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.56)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBbtBase(on root: SCNNode) {
        if root.childNode(withName: "htBbtBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBbtBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBeeBalmTuftBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.56)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBbtShadow(on root: SCNNode) {
        if root.childNode(withName: "htBbtShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBbtShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBeeBalmTuftShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.56)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBeeBalmTuftMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
