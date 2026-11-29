import SceneKit
import UIKit

/// Soft HT SoftHalterFoalMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHalterFoalMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHSLBlooms(on: root)
        addHSLStems(on: root)
        addHSLLeaves(on: root)
        addHSLBees(on: root)
        addHSLDew(on: root)
        addHSLGrass(on: root)
        addHSLButterfly(on: root)
        addHSLStone(on: root)
        addHSLSoil(on: root)
        addHSLCloth(on: root)
        addHSLBase(on: root)
        addHSLShadow(on: root)
        polishSoftHalterFoalMossCrestMaterials(on: root)
    }

    private static func addHSLBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHSLBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSLBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softHalterFoalMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHSLStems(on root: SCNNode) {
        if root.childNode(withName: "htHSLStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSLStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softHalterFoalMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHSLLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHSLLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSLLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softHalterFoalMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHSLBees(on root: SCNNode) {
        if root.childNode(withName: "htHSLBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSLBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softHalterFoalMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHSLDew(on root: SCNNode) {
        if root.childNode(withName: "htHSLDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSLDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softHalterFoalMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHSLGrass(on root: SCNNode) {
        if root.childNode(withName: "htHSLGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSLGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softHalterFoalMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHSLButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHSLButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSLButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softHalterFoalMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHSLStone(on root: SCNNode) {
        if root.childNode(withName: "htHSLStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSLStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softHalterFoalMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHSLSoil(on root: SCNNode) {
        if root.childNode(withName: "htHSLSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSLSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softHalterFoalMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHSLCloth(on root: SCNNode) {
        if root.childNode(withName: "htHSLCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSLCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softHalterFoalMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHSLBase(on root: SCNNode) {
        if root.childNode(withName: "htHSLBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSLBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softHalterFoalMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHSLShadow(on root: SCNNode) {
        if root.childNode(withName: "htHSLShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSLShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softHalterFoalMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHalterFoalMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
