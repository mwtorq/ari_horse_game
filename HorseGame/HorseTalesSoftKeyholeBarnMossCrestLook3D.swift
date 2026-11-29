import SceneKit
import UIKit

/// Soft HT SoftKeyholeBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftKeyholeBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFOEBlooms(on: root)
        addFOEStems(on: root)
        addFOELeaves(on: root)
        addFOEBees(on: root)
        addFOEDew(on: root)
        addFOEGrass(on: root)
        addFOEButterfly(on: root)
        addFOEStone(on: root)
        addFOESoil(on: root)
        addFOECloth(on: root)
        addFOEBase(on: root)
        addFOEShadow(on: root)
        polishSoftKeyholeBarnMossCrestMaterials(on: root)
    }

    private static func addFOEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFOEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOEBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softKeyholeBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFOEStems(on root: SCNNode) {
        if root.childNode(withName: "htFOEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOEStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softKeyholeBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFOELeaves(on root: SCNNode) {
        if root.childNode(withName: "htFOELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOELeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softKeyholeBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFOEBees(on root: SCNNode) {
        if root.childNode(withName: "htFOEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOEBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softKeyholeBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFOEDew(on root: SCNNode) {
        if root.childNode(withName: "htFOEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOEDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softKeyholeBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFOEGrass(on root: SCNNode) {
        if root.childNode(withName: "htFOEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOEGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softKeyholeBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFOEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFOEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOEButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softKeyholeBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFOEStone(on root: SCNNode) {
        if root.childNode(withName: "htFOEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOEStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softKeyholeBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFOESoil(on root: SCNNode) {
        if root.childNode(withName: "htFOESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOESoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softKeyholeBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFOECloth(on root: SCNNode) {
        if root.childNode(withName: "htFOECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOECloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softKeyholeBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFOEBase(on root: SCNNode) {
        if root.childNode(withName: "htFOEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOEBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softKeyholeBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFOEShadow(on root: SCNNode) {
        if root.childNode(withName: "htFOEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOEShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softKeyholeBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftKeyholeBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
