import SceneKit
import UIKit

/// Soft HT SoftKettleHookMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftKettleHookMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDWDBlooms(on: root)
        addDWDStems(on: root)
        addDWDLeaves(on: root)
        addDWDBees(on: root)
        addDWDDew(on: root)
        addDWDGrass(on: root)
        addDWDButterfly(on: root)
        addDWDStone(on: root)
        addDWDSoil(on: root)
        addDWDCloth(on: root)
        addDWDBase(on: root)
        addDWDShadow(on: root)
        polishSoftKettleHookMossCrestMaterials(on: root)
    }

    private static func addDWDBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDWDBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWDBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softKettleHookMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDWDStems(on root: SCNNode) {
        if root.childNode(withName: "htDWDStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWDStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softKettleHookMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDWDLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDWDLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWDLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softKettleHookMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDWDBees(on root: SCNNode) {
        if root.childNode(withName: "htDWDBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWDBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softKettleHookMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDWDDew(on root: SCNNode) {
        if root.childNode(withName: "htDWDDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWDDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softKettleHookMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDWDGrass(on root: SCNNode) {
        if root.childNode(withName: "htDWDGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWDGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softKettleHookMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDWDButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDWDButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWDButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softKettleHookMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDWDStone(on root: SCNNode) {
        if root.childNode(withName: "htDWDStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWDStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softKettleHookMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDWDSoil(on root: SCNNode) {
        if root.childNode(withName: "htDWDSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWDSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softKettleHookMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDWDCloth(on root: SCNNode) {
        if root.childNode(withName: "htDWDCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWDCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softKettleHookMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDWDBase(on root: SCNNode) {
        if root.childNode(withName: "htDWDBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWDBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softKettleHookMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDWDShadow(on root: SCNNode) {
        if root.childNode(withName: "htDWDShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWDShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softKettleHookMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftKettleHookMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
