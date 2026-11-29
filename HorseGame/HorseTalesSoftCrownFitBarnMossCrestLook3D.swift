import SceneKit
import UIKit

/// Soft HT SoftCrownFitBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCrownFitBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJGOBlooms(on: root)
        addJGOStems(on: root)
        addJGOLeaves(on: root)
        addJGOBees(on: root)
        addJGODew(on: root)
        addJGOGrass(on: root)
        addJGOButterfly(on: root)
        addJGOStone(on: root)
        addJGOSoil(on: root)
        addJGOCloth(on: root)
        addJGOBase(on: root)
        addJGOShadow(on: root)
        polishSoftCrownFitBarnMossCrestMaterials(on: root)
    }

    private static func addJGOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJGOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGOBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softCrownFitBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJGOStems(on root: SCNNode) {
        if root.childNode(withName: "htJGOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGOStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softCrownFitBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJGOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJGOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGOLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softCrownFitBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJGOBees(on root: SCNNode) {
        if root.childNode(withName: "htJGOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGOBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softCrownFitBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJGODew(on root: SCNNode) {
        if root.childNode(withName: "htJGODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGODew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softCrownFitBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJGOGrass(on root: SCNNode) {
        if root.childNode(withName: "htJGOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGOGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softCrownFitBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJGOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJGOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGOButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softCrownFitBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJGOStone(on root: SCNNode) {
        if root.childNode(withName: "htJGOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGOStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softCrownFitBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJGOSoil(on root: SCNNode) {
        if root.childNode(withName: "htJGOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGOSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCrownFitBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJGOCloth(on root: SCNNode) {
        if root.childNode(withName: "htJGOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGOCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCrownFitBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJGOBase(on root: SCNNode) {
        if root.childNode(withName: "htJGOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGOBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCrownFitBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJGOShadow(on root: SCNNode) {
        if root.childNode(withName: "htJGOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGOShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCrownFitBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCrownFitBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
