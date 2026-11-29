import SceneKit
import UIKit

/// Soft HT SoftReinRackMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftReinRackMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHULBlooms(on: root)
        addHULStems(on: root)
        addHULLeaves(on: root)
        addHULBees(on: root)
        addHULDew(on: root)
        addHULGrass(on: root)
        addHULButterfly(on: root)
        addHULStone(on: root)
        addHULSoil(on: root)
        addHULCloth(on: root)
        addHULBase(on: root)
        addHULShadow(on: root)
        polishSoftReinRackMossCrestMaterials(on: root)
    }

    private static func addHULBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHULBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHULBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softReinRackMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHULStems(on root: SCNNode) {
        if root.childNode(withName: "htHULStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHULStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softReinRackMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHULLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHULLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHULLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softReinRackMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHULBees(on root: SCNNode) {
        if root.childNode(withName: "htHULBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHULBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softReinRackMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHULDew(on root: SCNNode) {
        if root.childNode(withName: "htHULDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHULDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softReinRackMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHULGrass(on root: SCNNode) {
        if root.childNode(withName: "htHULGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHULGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softReinRackMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHULButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHULButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHULButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softReinRackMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHULStone(on root: SCNNode) {
        if root.childNode(withName: "htHULStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHULStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softReinRackMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHULSoil(on root: SCNNode) {
        if root.childNode(withName: "htHULSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHULSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softReinRackMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHULCloth(on root: SCNNode) {
        if root.childNode(withName: "htHULCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHULCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softReinRackMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHULBase(on root: SCNNode) {
        if root.childNode(withName: "htHULBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHULBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softReinRackMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHULShadow(on root: SCNNode) {
        if root.childNode(withName: "htHULShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHULShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softReinRackMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftReinRackMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
