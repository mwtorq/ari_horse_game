import SceneKit
import UIKit

/// Soft HT SoftLingonberryMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLingonberryMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addMoyBlooms(on: root)
        addMoyStems(on: root)
        addMoyLeaves(on: root)
        addMoyBees(on: root)
        addMoyDew(on: root)
        addMoyGrass(on: root)
        addMoyButterfly(on: root)
        addMoyStone(on: root)
        addMoySoil(on: root)
        addMoyCloth(on: root)
        addMoyBase(on: root)
        addMoyShadow(on: root)
        polishSoftLingonberryMossCrestMaterials(on: root)
    }

    private static func addMoyBlooms(on root: SCNNode) {
        if root.childNode(withName: "htMoyBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMoyBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softLingonberryMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMoyStems(on root: SCNNode) {
        if root.childNode(withName: "htMoyStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMoyStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softLingonberryMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMoyLeaves(on root: SCNNode) {
        if root.childNode(withName: "htMoyLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMoyLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softLingonberryMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addMoyBees(on root: SCNNode) {
        if root.childNode(withName: "htMoyBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMoyBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softLingonberryMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMoyDew(on root: SCNNode) {
        if root.childNode(withName: "htMoyDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMoyDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softLingonberryMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addMoyGrass(on root: SCNNode) {
        if root.childNode(withName: "htMoyGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMoyGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softLingonberryMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addMoyButterfly(on root: SCNNode) {
        if root.childNode(withName: "htMoyButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMoyButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softLingonberryMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMoyStone(on root: SCNNode) {
        if root.childNode(withName: "htMoyStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMoyStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softLingonberryMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMoySoil(on root: SCNNode) {
        if root.childNode(withName: "htMoySoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMoySoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLingonberryMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMoyCloth(on root: SCNNode) {
        if root.childNode(withName: "htMoyCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMoyCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLingonberryMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMoyBase(on root: SCNNode) {
        if root.childNode(withName: "htMoyBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMoyBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLingonberryMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMoyShadow(on root: SCNNode) {
        if root.childNode(withName: "htMoyShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMoyShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLingonberryMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLingonberryMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
