import SceneKit
import UIKit

/// Soft HT SoftFenceBraceBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFenceBraceBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGVLBlooms(on: root)
        addGVLStems(on: root)
        addGVLLeaves(on: root)
        addGVLBees(on: root)
        addGVLDew(on: root)
        addGVLGrass(on: root)
        addGVLButterfly(on: root)
        addGVLStone(on: root)
        addGVLSoil(on: root)
        addGVLCloth(on: root)
        addGVLBase(on: root)
        addGVLShadow(on: root)
        polishSoftFenceBraceBarnMossCrestMaterials(on: root)
    }

    private static func addGVLBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGVLBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVLBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softFenceBraceBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGVLStems(on root: SCNNode) {
        if root.childNode(withName: "htGVLStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVLStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softFenceBraceBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGVLLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGVLLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVLLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softFenceBraceBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGVLBees(on root: SCNNode) {
        if root.childNode(withName: "htGVLBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVLBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softFenceBraceBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGVLDew(on root: SCNNode) {
        if root.childNode(withName: "htGVLDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVLDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softFenceBraceBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGVLGrass(on root: SCNNode) {
        if root.childNode(withName: "htGVLGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVLGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softFenceBraceBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGVLButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGVLButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVLButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softFenceBraceBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGVLStone(on root: SCNNode) {
        if root.childNode(withName: "htGVLStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVLStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softFenceBraceBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGVLSoil(on root: SCNNode) {
        if root.childNode(withName: "htGVLSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVLSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softFenceBraceBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGVLCloth(on root: SCNNode) {
        if root.childNode(withName: "htGVLCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVLCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softFenceBraceBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGVLBase(on root: SCNNode) {
        if root.childNode(withName: "htGVLBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVLBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softFenceBraceBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGVLShadow(on root: SCNNode) {
        if root.childNode(withName: "htGVLShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVLShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softFenceBraceBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFenceBraceBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
