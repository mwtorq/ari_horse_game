import SceneKit
import UIKit

/// Soft HT SoftFarrierHammerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFarrierHammerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHMNBlooms(on: root)
        addHMNStems(on: root)
        addHMNLeaves(on: root)
        addHMNBees(on: root)
        addHMNDew(on: root)
        addHMNGrass(on: root)
        addHMNButterfly(on: root)
        addHMNStone(on: root)
        addHMNSoil(on: root)
        addHMNCloth(on: root)
        addHMNBase(on: root)
        addHMNShadow(on: root)
        polishSoftFarrierHammerMossCrestMaterials(on: root)
    }

    private static func addHMNBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHMNBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMNBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softFarrierHammerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHMNStems(on root: SCNNode) {
        if root.childNode(withName: "htHMNStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMNStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softFarrierHammerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHMNLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHMNLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMNLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softFarrierHammerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHMNBees(on root: SCNNode) {
        if root.childNode(withName: "htHMNBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMNBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softFarrierHammerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHMNDew(on root: SCNNode) {
        if root.childNode(withName: "htHMNDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMNDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softFarrierHammerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHMNGrass(on root: SCNNode) {
        if root.childNode(withName: "htHMNGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMNGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softFarrierHammerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHMNButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHMNButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMNButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softFarrierHammerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHMNStone(on root: SCNNode) {
        if root.childNode(withName: "htHMNStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMNStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softFarrierHammerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHMNSoil(on root: SCNNode) {
        if root.childNode(withName: "htHMNSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMNSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softFarrierHammerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHMNCloth(on root: SCNNode) {
        if root.childNode(withName: "htHMNCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMNCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softFarrierHammerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHMNBase(on root: SCNNode) {
        if root.childNode(withName: "htHMNBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMNBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softFarrierHammerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHMNShadow(on root: SCNNode) {
        if root.childNode(withName: "htHMNShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMNShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softFarrierHammerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFarrierHammerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
