import SceneKit
import UIKit

/// Soft HT SoftBlendingSolventMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBlendingSolventMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEQDBlooms(on: root)
        addEQDStems(on: root)
        addEQDLeaves(on: root)
        addEQDBees(on: root)
        addEQDDew(on: root)
        addEQDGrass(on: root)
        addEQDButterfly(on: root)
        addEQDStone(on: root)
        addEQDSoil(on: root)
        addEQDCloth(on: root)
        addEQDBase(on: root)
        addEQDShadow(on: root)
        polishSoftBlendingSolventMossCrestMaterials(on: root)
    }

    private static func addEQDBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEQDBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQDBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softBlendingSolventMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEQDStems(on root: SCNNode) {
        if root.childNode(withName: "htEQDStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQDStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softBlendingSolventMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEQDLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEQDLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQDLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softBlendingSolventMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEQDBees(on root: SCNNode) {
        if root.childNode(withName: "htEQDBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQDBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softBlendingSolventMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEQDDew(on root: SCNNode) {
        if root.childNode(withName: "htEQDDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQDDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softBlendingSolventMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEQDGrass(on root: SCNNode) {
        if root.childNode(withName: "htEQDGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQDGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softBlendingSolventMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEQDButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEQDButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQDButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softBlendingSolventMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEQDStone(on root: SCNNode) {
        if root.childNode(withName: "htEQDStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQDStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softBlendingSolventMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEQDSoil(on root: SCNNode) {
        if root.childNode(withName: "htEQDSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQDSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBlendingSolventMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEQDCloth(on root: SCNNode) {
        if root.childNode(withName: "htEQDCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQDCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBlendingSolventMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEQDBase(on root: SCNNode) {
        if root.childNode(withName: "htEQDBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQDBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBlendingSolventMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEQDShadow(on root: SCNNode) {
        if root.childNode(withName: "htEQDShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQDShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBlendingSolventMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBlendingSolventMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
