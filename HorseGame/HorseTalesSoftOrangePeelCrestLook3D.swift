import SceneKit
import UIKit

/// Soft HT SoftOrangePeelCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftOrangePeelCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKuuBlooms(on: root)
        addKuuStems(on: root)
        addKuuLeaves(on: root)
        addKuuBees(on: root)
        addKuuDew(on: root)
        addKuuGrass(on: root)
        addKuuButterfly(on: root)
        addKuuStone(on: root)
        addKuuSoil(on: root)
        addKuuCloth(on: root)
        addKuuBase(on: root)
        addKuuShadow(on: root)
        polishSoftOrangePeelCrestMaterials(on: root)
    }

    private static func addKuuBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKuuBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKuuBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softOrangePeelCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKuuStems(on root: SCNNode) {
        if root.childNode(withName: "htKuuStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKuuStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softOrangePeelCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKuuLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKuuLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKuuLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softOrangePeelCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKuuBees(on root: SCNNode) {
        if root.childNode(withName: "htKuuBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKuuBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softOrangePeelCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKuuDew(on root: SCNNode) {
        if root.childNode(withName: "htKuuDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKuuDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softOrangePeelCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKuuGrass(on root: SCNNode) {
        if root.childNode(withName: "htKuuGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKuuGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softOrangePeelCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKuuButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKuuButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKuuButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softOrangePeelCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKuuStone(on root: SCNNode) {
        if root.childNode(withName: "htKuuStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKuuStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softOrangePeelCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKuuSoil(on root: SCNNode) {
        if root.childNode(withName: "htKuuSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKuuSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softOrangePeelCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKuuCloth(on root: SCNNode) {
        if root.childNode(withName: "htKuuCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKuuCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softOrangePeelCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKuuBase(on root: SCNNode) {
        if root.childNode(withName: "htKuuBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKuuBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softOrangePeelCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKuuShadow(on root: SCNNode) {
        if root.childNode(withName: "htKuuShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKuuShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softOrangePeelCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftOrangePeelCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
