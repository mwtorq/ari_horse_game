import SceneKit
import UIKit

/// Soft HT SoftRootBarrierMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRootBarrierMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDOABlooms(on: root)
        addDOAStems(on: root)
        addDOALeaves(on: root)
        addDOABees(on: root)
        addDOADew(on: root)
        addDOAGrass(on: root)
        addDOAButterfly(on: root)
        addDOAStone(on: root)
        addDOASoil(on: root)
        addDOACloth(on: root)
        addDOABase(on: root)
        addDOAShadow(on: root)
        polishSoftRootBarrierMossCrestMaterials(on: root)
    }

    private static func addDOABlooms(on root: SCNNode) {
        if root.childNode(withName: "htDOABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOABlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softRootBarrierMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDOAStems(on root: SCNNode) {
        if root.childNode(withName: "htDOAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOAStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softRootBarrierMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDOALeaves(on root: SCNNode) {
        if root.childNode(withName: "htDOALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOALeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softRootBarrierMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDOABees(on root: SCNNode) {
        if root.childNode(withName: "htDOABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOABees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softRootBarrierMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDOADew(on root: SCNNode) {
        if root.childNode(withName: "htDOADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOADew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softRootBarrierMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDOAGrass(on root: SCNNode) {
        if root.childNode(withName: "htDOAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOAGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softRootBarrierMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDOAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDOAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOAButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softRootBarrierMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDOAStone(on root: SCNNode) {
        if root.childNode(withName: "htDOAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOAStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softRootBarrierMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDOASoil(on root: SCNNode) {
        if root.childNode(withName: "htDOASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOASoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softRootBarrierMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDOACloth(on root: SCNNode) {
        if root.childNode(withName: "htDOACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOACloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softRootBarrierMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDOABase(on root: SCNNode) {
        if root.childNode(withName: "htDOABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOABase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softRootBarrierMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDOAShadow(on root: SCNNode) {
        if root.childNode(withName: "htDOAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOAShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softRootBarrierMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRootBarrierMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
