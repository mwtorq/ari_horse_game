import SceneKit
import UIKit

/// Soft HT SoftMedalBlueBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMedalBlueBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIQDBlooms(on: root)
        addIQDStems(on: root)
        addIQDLeaves(on: root)
        addIQDBees(on: root)
        addIQDDew(on: root)
        addIQDGrass(on: root)
        addIQDButterfly(on: root)
        addIQDStone(on: root)
        addIQDSoil(on: root)
        addIQDCloth(on: root)
        addIQDBase(on: root)
        addIQDShadow(on: root)
        polishSoftMedalBlueBarnMossCrestMaterials(on: root)
    }

    private static func addIQDBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIQDBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQDBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softMedalBlueBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIQDStems(on root: SCNNode) {
        if root.childNode(withName: "htIQDStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQDStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softMedalBlueBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIQDLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIQDLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQDLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softMedalBlueBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIQDBees(on root: SCNNode) {
        if root.childNode(withName: "htIQDBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQDBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softMedalBlueBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIQDDew(on root: SCNNode) {
        if root.childNode(withName: "htIQDDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQDDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softMedalBlueBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIQDGrass(on root: SCNNode) {
        if root.childNode(withName: "htIQDGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQDGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softMedalBlueBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIQDButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIQDButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQDButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softMedalBlueBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIQDStone(on root: SCNNode) {
        if root.childNode(withName: "htIQDStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQDStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softMedalBlueBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIQDSoil(on root: SCNNode) {
        if root.childNode(withName: "htIQDSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQDSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softMedalBlueBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIQDCloth(on root: SCNNode) {
        if root.childNode(withName: "htIQDCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQDCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softMedalBlueBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIQDBase(on root: SCNNode) {
        if root.childNode(withName: "htIQDBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQDBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softMedalBlueBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIQDShadow(on root: SCNNode) {
        if root.childNode(withName: "htIQDShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQDShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softMedalBlueBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMedalBlueBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
