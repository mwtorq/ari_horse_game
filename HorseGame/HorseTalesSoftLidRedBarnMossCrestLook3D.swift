import SceneKit
import UIKit

/// Soft HT SoftLidRedBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLidRedBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJZWBlooms(on: root)
        addJZWStems(on: root)
        addJZWLeaves(on: root)
        addJZWBees(on: root)
        addJZWDew(on: root)
        addJZWGrass(on: root)
        addJZWButterfly(on: root)
        addJZWStone(on: root)
        addJZWSoil(on: root)
        addJZWCloth(on: root)
        addJZWBase(on: root)
        addJZWShadow(on: root)
        polishSoftLidRedBarnMossCrestMaterials(on: root)
    }

    private static func addJZWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJZWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZWBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softLidRedBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJZWStems(on root: SCNNode) {
        if root.childNode(withName: "htJZWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZWStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softLidRedBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJZWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJZWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZWLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softLidRedBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJZWBees(on root: SCNNode) {
        if root.childNode(withName: "htJZWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZWBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softLidRedBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJZWDew(on root: SCNNode) {
        if root.childNode(withName: "htJZWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZWDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softLidRedBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJZWGrass(on root: SCNNode) {
        if root.childNode(withName: "htJZWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZWGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softLidRedBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJZWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJZWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZWButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softLidRedBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJZWStone(on root: SCNNode) {
        if root.childNode(withName: "htJZWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZWStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softLidRedBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJZWSoil(on root: SCNNode) {
        if root.childNode(withName: "htJZWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZWSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softLidRedBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJZWCloth(on root: SCNNode) {
        if root.childNode(withName: "htJZWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZWCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softLidRedBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJZWBase(on root: SCNNode) {
        if root.childNode(withName: "htJZWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZWBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softLidRedBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJZWShadow(on root: SCNNode) {
        if root.childNode(withName: "htJZWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZWShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softLidRedBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLidRedBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
