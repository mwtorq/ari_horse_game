import SceneKit
import UIKit

/// Soft HT SoftCavityWaxMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCavityWaxMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addERDBlooms(on: root)
        addERDStems(on: root)
        addERDLeaves(on: root)
        addERDBees(on: root)
        addERDDew(on: root)
        addERDGrass(on: root)
        addERDButterfly(on: root)
        addERDStone(on: root)
        addERDSoil(on: root)
        addERDCloth(on: root)
        addERDBase(on: root)
        addERDShadow(on: root)
        polishSoftCavityWaxMossCrestMaterials(on: root)
    }

    private static func addERDBlooms(on root: SCNNode) {
        if root.childNode(withName: "htERDBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERDBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softCavityWaxMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addERDStems(on root: SCNNode) {
        if root.childNode(withName: "htERDStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERDStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softCavityWaxMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addERDLeaves(on root: SCNNode) {
        if root.childNode(withName: "htERDLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERDLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softCavityWaxMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addERDBees(on root: SCNNode) {
        if root.childNode(withName: "htERDBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERDBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softCavityWaxMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addERDDew(on root: SCNNode) {
        if root.childNode(withName: "htERDDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERDDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softCavityWaxMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addERDGrass(on root: SCNNode) {
        if root.childNode(withName: "htERDGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERDGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softCavityWaxMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addERDButterfly(on root: SCNNode) {
        if root.childNode(withName: "htERDButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERDButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softCavityWaxMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addERDStone(on root: SCNNode) {
        if root.childNode(withName: "htERDStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERDStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softCavityWaxMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addERDSoil(on root: SCNNode) {
        if root.childNode(withName: "htERDSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERDSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCavityWaxMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addERDCloth(on root: SCNNode) {
        if root.childNode(withName: "htERDCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERDCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCavityWaxMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addERDBase(on root: SCNNode) {
        if root.childNode(withName: "htERDBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERDBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCavityWaxMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addERDShadow(on root: SCNNode) {
        if root.childNode(withName: "htERDShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERDShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCavityWaxMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCavityWaxMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
