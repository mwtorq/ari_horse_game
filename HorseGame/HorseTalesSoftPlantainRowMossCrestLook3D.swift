import SceneKit
import UIKit

/// Soft HT SoftPlantainRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPlantainRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addANCBlooms(on: root)
        addANCStems(on: root)
        addANCLeaves(on: root)
        addANCBees(on: root)
        addANCDew(on: root)
        addANCGrass(on: root)
        addANCButterfly(on: root)
        addANCStone(on: root)
        addANCSoil(on: root)
        addANCCloth(on: root)
        addANCBase(on: root)
        addANCShadow(on: root)
        polishSoftPlantainRowMossCrestMaterials(on: root)
    }

    private static func addANCBlooms(on root: SCNNode) {
        if root.childNode(withName: "htANCBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANCBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softPlantainRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addANCStems(on root: SCNNode) {
        if root.childNode(withName: "htANCStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANCStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softPlantainRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addANCLeaves(on root: SCNNode) {
        if root.childNode(withName: "htANCLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANCLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softPlantainRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addANCBees(on root: SCNNode) {
        if root.childNode(withName: "htANCBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANCBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softPlantainRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addANCDew(on root: SCNNode) {
        if root.childNode(withName: "htANCDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANCDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softPlantainRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addANCGrass(on root: SCNNode) {
        if root.childNode(withName: "htANCGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANCGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softPlantainRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addANCButterfly(on root: SCNNode) {
        if root.childNode(withName: "htANCButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANCButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softPlantainRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addANCStone(on root: SCNNode) {
        if root.childNode(withName: "htANCStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANCStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softPlantainRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addANCSoil(on root: SCNNode) {
        if root.childNode(withName: "htANCSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANCSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPlantainRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addANCCloth(on root: SCNNode) {
        if root.childNode(withName: "htANCCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANCCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPlantainRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addANCBase(on root: SCNNode) {
        if root.childNode(withName: "htANCBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANCBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPlantainRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addANCShadow(on root: SCNNode) {
        if root.childNode(withName: "htANCShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANCShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPlantainRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPlantainRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
