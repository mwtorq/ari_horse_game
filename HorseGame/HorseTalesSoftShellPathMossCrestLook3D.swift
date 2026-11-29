import SceneKit
import UIKit

/// Soft HT SoftShellPathMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftShellPathMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addARDBlooms(on: root)
        addARDStems(on: root)
        addARDLeaves(on: root)
        addARDBees(on: root)
        addARDDew(on: root)
        addARDGrass(on: root)
        addARDButterfly(on: root)
        addARDStone(on: root)
        addARDSoil(on: root)
        addARDCloth(on: root)
        addARDBase(on: root)
        addARDShadow(on: root)
        polishSoftShellPathMossCrestMaterials(on: root)
    }

    private static func addARDBlooms(on root: SCNNode) {
        if root.childNode(withName: "htARDBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARDBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softShellPathMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addARDStems(on root: SCNNode) {
        if root.childNode(withName: "htARDStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARDStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softShellPathMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addARDLeaves(on root: SCNNode) {
        if root.childNode(withName: "htARDLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARDLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softShellPathMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addARDBees(on root: SCNNode) {
        if root.childNode(withName: "htARDBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARDBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softShellPathMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addARDDew(on root: SCNNode) {
        if root.childNode(withName: "htARDDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARDDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softShellPathMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addARDGrass(on root: SCNNode) {
        if root.childNode(withName: "htARDGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARDGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softShellPathMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addARDButterfly(on root: SCNNode) {
        if root.childNode(withName: "htARDButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARDButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softShellPathMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addARDStone(on root: SCNNode) {
        if root.childNode(withName: "htARDStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARDStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softShellPathMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addARDSoil(on root: SCNNode) {
        if root.childNode(withName: "htARDSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARDSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softShellPathMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addARDCloth(on root: SCNNode) {
        if root.childNode(withName: "htARDCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARDCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softShellPathMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addARDBase(on root: SCNNode) {
        if root.childNode(withName: "htARDBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARDBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softShellPathMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addARDShadow(on root: SCNNode) {
        if root.childNode(withName: "htARDShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARDShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softShellPathMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftShellPathMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
