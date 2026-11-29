import SceneKit
import UIKit

/// Soft HT SoftArrowMagnetMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftArrowMagnetMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEUWBlooms(on: root)
        addEUWStems(on: root)
        addEUWLeaves(on: root)
        addEUWBees(on: root)
        addEUWDew(on: root)
        addEUWGrass(on: root)
        addEUWButterfly(on: root)
        addEUWStone(on: root)
        addEUWSoil(on: root)
        addEUWCloth(on: root)
        addEUWBase(on: root)
        addEUWShadow(on: root)
        polishSoftArrowMagnetMossCrestMaterials(on: root)
    }

    private static func addEUWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEUWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUWBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softArrowMagnetMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEUWStems(on root: SCNNode) {
        if root.childNode(withName: "htEUWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUWStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softArrowMagnetMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEUWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEUWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUWLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softArrowMagnetMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEUWBees(on root: SCNNode) {
        if root.childNode(withName: "htEUWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUWBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softArrowMagnetMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEUWDew(on root: SCNNode) {
        if root.childNode(withName: "htEUWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUWDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softArrowMagnetMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEUWGrass(on root: SCNNode) {
        if root.childNode(withName: "htEUWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUWGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softArrowMagnetMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEUWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEUWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUWButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softArrowMagnetMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEUWStone(on root: SCNNode) {
        if root.childNode(withName: "htEUWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUWStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softArrowMagnetMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEUWSoil(on root: SCNNode) {
        if root.childNode(withName: "htEUWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUWSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softArrowMagnetMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEUWCloth(on root: SCNNode) {
        if root.childNode(withName: "htEUWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUWCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softArrowMagnetMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEUWBase(on root: SCNNode) {
        if root.childNode(withName: "htEUWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUWBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softArrowMagnetMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEUWShadow(on root: SCNNode) {
        if root.childNode(withName: "htEUWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUWShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softArrowMagnetMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftArrowMagnetMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
