import SceneKit
import UIKit

/// Soft HT SoftNumberPressMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftNumberPressMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addINCBlooms(on: root)
        addINCStems(on: root)
        addINCLeaves(on: root)
        addINCBees(on: root)
        addINCDew(on: root)
        addINCGrass(on: root)
        addINCButterfly(on: root)
        addINCStone(on: root)
        addINCSoil(on: root)
        addINCCloth(on: root)
        addINCBase(on: root)
        addINCShadow(on: root)
        polishSoftNumberPressMossCrestMaterials(on: root)
    }

    private static func addINCBlooms(on root: SCNNode) {
        if root.childNode(withName: "htINCBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINCBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softNumberPressMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addINCStems(on root: SCNNode) {
        if root.childNode(withName: "htINCStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINCStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softNumberPressMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addINCLeaves(on root: SCNNode) {
        if root.childNode(withName: "htINCLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINCLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softNumberPressMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addINCBees(on root: SCNNode) {
        if root.childNode(withName: "htINCBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINCBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softNumberPressMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addINCDew(on root: SCNNode) {
        if root.childNode(withName: "htINCDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINCDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softNumberPressMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addINCGrass(on root: SCNNode) {
        if root.childNode(withName: "htINCGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINCGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softNumberPressMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addINCButterfly(on root: SCNNode) {
        if root.childNode(withName: "htINCButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINCButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softNumberPressMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addINCStone(on root: SCNNode) {
        if root.childNode(withName: "htINCStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINCStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softNumberPressMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addINCSoil(on root: SCNNode) {
        if root.childNode(withName: "htINCSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINCSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softNumberPressMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addINCCloth(on root: SCNNode) {
        if root.childNode(withName: "htINCCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINCCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softNumberPressMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addINCBase(on root: SCNNode) {
        if root.childNode(withName: "htINCBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINCBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softNumberPressMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addINCShadow(on root: SCNNode) {
        if root.childNode(withName: "htINCShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINCShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softNumberPressMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftNumberPressMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
