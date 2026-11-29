import SceneKit
import UIKit

/// Soft HT SoftFenceTapeBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFenceTapeBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFXHBlooms(on: root)
        addFXHStems(on: root)
        addFXHLeaves(on: root)
        addFXHBees(on: root)
        addFXHDew(on: root)
        addFXHGrass(on: root)
        addFXHButterfly(on: root)
        addFXHStone(on: root)
        addFXHSoil(on: root)
        addFXHCloth(on: root)
        addFXHBase(on: root)
        addFXHShadow(on: root)
        polishSoftFenceTapeBarnMossCrestMaterials(on: root)
    }

    private static func addFXHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFXHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXHBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softFenceTapeBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFXHStems(on root: SCNNode) {
        if root.childNode(withName: "htFXHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXHStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softFenceTapeBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFXHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFXHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXHLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softFenceTapeBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFXHBees(on root: SCNNode) {
        if root.childNode(withName: "htFXHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXHBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softFenceTapeBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFXHDew(on root: SCNNode) {
        if root.childNode(withName: "htFXHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXHDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softFenceTapeBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFXHGrass(on root: SCNNode) {
        if root.childNode(withName: "htFXHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXHGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softFenceTapeBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFXHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFXHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXHButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softFenceTapeBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFXHStone(on root: SCNNode) {
        if root.childNode(withName: "htFXHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXHStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softFenceTapeBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFXHSoil(on root: SCNNode) {
        if root.childNode(withName: "htFXHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXHSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softFenceTapeBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFXHCloth(on root: SCNNode) {
        if root.childNode(withName: "htFXHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXHCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softFenceTapeBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFXHBase(on root: SCNNode) {
        if root.childNode(withName: "htFXHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXHBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softFenceTapeBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFXHShadow(on root: SCNNode) {
        if root.childNode(withName: "htFXHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXHShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softFenceTapeBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFenceTapeBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
