import SceneKit
import UIKit

/// Soft HT SoftGourPoolMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGourPoolMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIgyBlooms(on: root)
        addIgyStems(on: root)
        addIgyLeaves(on: root)
        addIgyBees(on: root)
        addIgyDew(on: root)
        addIgyGrass(on: root)
        addIgyButterfly(on: root)
        addIgyStone(on: root)
        addIgySoil(on: root)
        addIgyCloth(on: root)
        addIgyBase(on: root)
        addIgyShadow(on: root)
        polishSoftGourPoolMossCrestMaterials(on: root)
    }

    private static func addIgyBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIgyBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIgyBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softGourPoolMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIgyStems(on root: SCNNode) {
        if root.childNode(withName: "htIgyStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIgyStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softGourPoolMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIgyLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIgyLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIgyLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softGourPoolMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIgyBees(on root: SCNNode) {
        if root.childNode(withName: "htIgyBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIgyBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softGourPoolMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIgyDew(on root: SCNNode) {
        if root.childNode(withName: "htIgyDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIgyDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softGourPoolMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIgyGrass(on root: SCNNode) {
        if root.childNode(withName: "htIgyGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIgyGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softGourPoolMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIgyButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIgyButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIgyButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softGourPoolMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIgyStone(on root: SCNNode) {
        if root.childNode(withName: "htIgyStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIgyStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softGourPoolMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIgySoil(on root: SCNNode) {
        if root.childNode(withName: "htIgySoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIgySoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softGourPoolMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIgyCloth(on root: SCNNode) {
        if root.childNode(withName: "htIgyCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIgyCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softGourPoolMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIgyBase(on root: SCNNode) {
        if root.childNode(withName: "htIgyBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIgyBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softGourPoolMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIgyShadow(on root: SCNNode) {
        if root.childNode(withName: "htIgyShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIgyShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softGourPoolMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGourPoolMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
