import SceneKit
import UIKit

/// Soft HT SoftGuineaFowlMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGuineaFowlMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBNIBlooms(on: root)
        addBNIStems(on: root)
        addBNILeaves(on: root)
        addBNIBees(on: root)
        addBNIDew(on: root)
        addBNIGrass(on: root)
        addBNIButterfly(on: root)
        addBNIStone(on: root)
        addBNISoil(on: root)
        addBNICloth(on: root)
        addBNIBase(on: root)
        addBNIShadow(on: root)
        polishSoftGuineaFowlMossCrestMaterials(on: root)
    }

    private static func addBNIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBNIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNIBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softGuineaFowlMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBNIStems(on root: SCNNode) {
        if root.childNode(withName: "htBNIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNIStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softGuineaFowlMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBNILeaves(on root: SCNNode) {
        if root.childNode(withName: "htBNILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNILeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softGuineaFowlMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBNIBees(on root: SCNNode) {
        if root.childNode(withName: "htBNIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNIBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softGuineaFowlMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBNIDew(on root: SCNNode) {
        if root.childNode(withName: "htBNIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNIDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softGuineaFowlMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBNIGrass(on root: SCNNode) {
        if root.childNode(withName: "htBNIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNIGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softGuineaFowlMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBNIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBNIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNIButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softGuineaFowlMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBNIStone(on root: SCNNode) {
        if root.childNode(withName: "htBNIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNIStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softGuineaFowlMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBNISoil(on root: SCNNode) {
        if root.childNode(withName: "htBNISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNISoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softGuineaFowlMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBNICloth(on root: SCNNode) {
        if root.childNode(withName: "htBNICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNICloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softGuineaFowlMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBNIBase(on root: SCNNode) {
        if root.childNode(withName: "htBNIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNIBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softGuineaFowlMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBNIShadow(on root: SCNNode) {
        if root.childNode(withName: "htBNIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNIShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softGuineaFowlMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGuineaFowlMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
