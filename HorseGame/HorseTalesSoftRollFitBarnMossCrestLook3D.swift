import SceneKit
import UIKit

/// Soft HT SoftRollFitBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRollFitBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJSWBlooms(on: root)
        addJSWStems(on: root)
        addJSWLeaves(on: root)
        addJSWBees(on: root)
        addJSWDew(on: root)
        addJSWGrass(on: root)
        addJSWButterfly(on: root)
        addJSWStone(on: root)
        addJSWSoil(on: root)
        addJSWCloth(on: root)
        addJSWBase(on: root)
        addJSWShadow(on: root)
        polishSoftRollFitBarnMossCrestMaterials(on: root)
    }

    private static func addJSWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJSWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSWBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softRollFitBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJSWStems(on root: SCNNode) {
        if root.childNode(withName: "htJSWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSWStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softRollFitBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJSWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJSWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSWLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softRollFitBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJSWBees(on root: SCNNode) {
        if root.childNode(withName: "htJSWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSWBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softRollFitBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJSWDew(on root: SCNNode) {
        if root.childNode(withName: "htJSWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSWDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softRollFitBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJSWGrass(on root: SCNNode) {
        if root.childNode(withName: "htJSWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSWGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softRollFitBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJSWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJSWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSWButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softRollFitBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJSWStone(on root: SCNNode) {
        if root.childNode(withName: "htJSWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSWStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softRollFitBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJSWSoil(on root: SCNNode) {
        if root.childNode(withName: "htJSWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSWSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softRollFitBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJSWCloth(on root: SCNNode) {
        if root.childNode(withName: "htJSWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSWCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softRollFitBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJSWBase(on root: SCNNode) {
        if root.childNode(withName: "htJSWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSWBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softRollFitBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJSWShadow(on root: SCNNode) {
        if root.childNode(withName: "htJSWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSWShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softRollFitBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRollFitBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
