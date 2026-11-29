import SceneKit
import UIKit

/// Soft HT SoftIceHorseGelMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftIceHorseGelMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFDCBlooms(on: root)
        addFDCStems(on: root)
        addFDCLeaves(on: root)
        addFDCBees(on: root)
        addFDCDew(on: root)
        addFDCGrass(on: root)
        addFDCButterfly(on: root)
        addFDCStone(on: root)
        addFDCSoil(on: root)
        addFDCCloth(on: root)
        addFDCBase(on: root)
        addFDCShadow(on: root)
        polishSoftIceHorseGelMossCrestMaterials(on: root)
    }

    private static func addFDCBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFDCBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDCBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softIceHorseGelMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFDCStems(on root: SCNNode) {
        if root.childNode(withName: "htFDCStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDCStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softIceHorseGelMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFDCLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFDCLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDCLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softIceHorseGelMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFDCBees(on root: SCNNode) {
        if root.childNode(withName: "htFDCBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDCBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softIceHorseGelMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFDCDew(on root: SCNNode) {
        if root.childNode(withName: "htFDCDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDCDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softIceHorseGelMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFDCGrass(on root: SCNNode) {
        if root.childNode(withName: "htFDCGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDCGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softIceHorseGelMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFDCButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFDCButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDCButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softIceHorseGelMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFDCStone(on root: SCNNode) {
        if root.childNode(withName: "htFDCStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDCStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softIceHorseGelMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFDCSoil(on root: SCNNode) {
        if root.childNode(withName: "htFDCSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDCSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softIceHorseGelMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFDCCloth(on root: SCNNode) {
        if root.childNode(withName: "htFDCCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDCCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softIceHorseGelMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFDCBase(on root: SCNNode) {
        if root.childNode(withName: "htFDCBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDCBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softIceHorseGelMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFDCShadow(on root: SCNNode) {
        if root.childNode(withName: "htFDCShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDCShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softIceHorseGelMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftIceHorseGelMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
