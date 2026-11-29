import SceneKit
import UIKit

/// Soft HT SoftStirrupPeacockMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStirrupPeacockMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHWLBlooms(on: root)
        addHWLStems(on: root)
        addHWLLeaves(on: root)
        addHWLBees(on: root)
        addHWLDew(on: root)
        addHWLGrass(on: root)
        addHWLButterfly(on: root)
        addHWLStone(on: root)
        addHWLSoil(on: root)
        addHWLCloth(on: root)
        addHWLBase(on: root)
        addHWLShadow(on: root)
        polishSoftStirrupPeacockMossCrestMaterials(on: root)
    }

    private static func addHWLBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHWLBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWLBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softStirrupPeacockMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHWLStems(on root: SCNNode) {
        if root.childNode(withName: "htHWLStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWLStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softStirrupPeacockMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHWLLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHWLLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWLLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softStirrupPeacockMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHWLBees(on root: SCNNode) {
        if root.childNode(withName: "htHWLBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWLBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softStirrupPeacockMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHWLDew(on root: SCNNode) {
        if root.childNode(withName: "htHWLDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWLDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softStirrupPeacockMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHWLGrass(on root: SCNNode) {
        if root.childNode(withName: "htHWLGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWLGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softStirrupPeacockMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHWLButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHWLButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWLButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softStirrupPeacockMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHWLStone(on root: SCNNode) {
        if root.childNode(withName: "htHWLStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWLStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softStirrupPeacockMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHWLSoil(on root: SCNNode) {
        if root.childNode(withName: "htHWLSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWLSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softStirrupPeacockMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHWLCloth(on root: SCNNode) {
        if root.childNode(withName: "htHWLCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWLCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softStirrupPeacockMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHWLBase(on root: SCNNode) {
        if root.childNode(withName: "htHWLBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWLBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softStirrupPeacockMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHWLShadow(on root: SCNNode) {
        if root.childNode(withName: "htHWLShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWLShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softStirrupPeacockMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStirrupPeacockMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
