import SceneKit
import UIKit

/// Soft HT SoftBobbinFrameBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBobbinFrameBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKELBlooms(on: root)
        addKELStems(on: root)
        addKELLeaves(on: root)
        addKELBees(on: root)
        addKELDew(on: root)
        addKELGrass(on: root)
        addKELButterfly(on: root)
        addKELStone(on: root)
        addKELSoil(on: root)
        addKELCloth(on: root)
        addKELBase(on: root)
        addKELShadow(on: root)
        polishSoftBobbinFrameBarnMossCrestMaterials(on: root)
    }

    private static func addKELBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKELBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKELBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softBobbinFrameBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKELStems(on root: SCNNode) {
        if root.childNode(withName: "htKELStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKELStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softBobbinFrameBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKELLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKELLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKELLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softBobbinFrameBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKELBees(on root: SCNNode) {
        if root.childNode(withName: "htKELBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKELBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softBobbinFrameBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKELDew(on root: SCNNode) {
        if root.childNode(withName: "htKELDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKELDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softBobbinFrameBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKELGrass(on root: SCNNode) {
        if root.childNode(withName: "htKELGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKELGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softBobbinFrameBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKELButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKELButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKELButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softBobbinFrameBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKELStone(on root: SCNNode) {
        if root.childNode(withName: "htKELStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKELStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softBobbinFrameBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKELSoil(on root: SCNNode) {
        if root.childNode(withName: "htKELSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKELSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softBobbinFrameBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKELCloth(on root: SCNNode) {
        if root.childNode(withName: "htKELCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKELCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softBobbinFrameBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKELBase(on root: SCNNode) {
        if root.childNode(withName: "htKELBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKELBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softBobbinFrameBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKELShadow(on root: SCNNode) {
        if root.childNode(withName: "htKELShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKELShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softBobbinFrameBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBobbinFrameBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
