import SceneKit
import UIKit

/// Soft HT SoftCisternLidMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCisternLidMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addOqeBlooms(on: root)
        addOqeStems(on: root)
        addOqeLeaves(on: root)
        addOqeBees(on: root)
        addOqeDew(on: root)
        addOqeGrass(on: root)
        addOqeButterfly(on: root)
        addOqeStone(on: root)
        addOqeSoil(on: root)
        addOqeCloth(on: root)
        addOqeBase(on: root)
        addOqeShadow(on: root)
        polishSoftCisternLidMossCrestMaterials(on: root)
    }

    private static func addOqeBlooms(on root: SCNNode) {
        if root.childNode(withName: "htOqeBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOqeBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softCisternLidMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addOqeStems(on root: SCNNode) {
        if root.childNode(withName: "htOqeStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOqeStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softCisternLidMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addOqeLeaves(on root: SCNNode) {
        if root.childNode(withName: "htOqeLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOqeLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softCisternLidMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addOqeBees(on root: SCNNode) {
        if root.childNode(withName: "htOqeBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOqeBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softCisternLidMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addOqeDew(on root: SCNNode) {
        if root.childNode(withName: "htOqeDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOqeDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softCisternLidMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addOqeGrass(on root: SCNNode) {
        if root.childNode(withName: "htOqeGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOqeGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softCisternLidMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addOqeButterfly(on root: SCNNode) {
        if root.childNode(withName: "htOqeButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOqeButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softCisternLidMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addOqeStone(on root: SCNNode) {
        if root.childNode(withName: "htOqeStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOqeStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softCisternLidMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addOqeSoil(on root: SCNNode) {
        if root.childNode(withName: "htOqeSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOqeSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCisternLidMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addOqeCloth(on root: SCNNode) {
        if root.childNode(withName: "htOqeCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOqeCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCisternLidMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addOqeBase(on root: SCNNode) {
        if root.childNode(withName: "htOqeBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOqeBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCisternLidMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addOqeShadow(on root: SCNNode) {
        if root.childNode(withName: "htOqeShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOqeShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCisternLidMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCisternLidMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
