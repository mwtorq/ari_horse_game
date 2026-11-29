import SceneKit
import UIKit

/// Soft HT SoftDeadBlowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDeadBlowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDAIBlooms(on: root)
        addDAIStems(on: root)
        addDAILeaves(on: root)
        addDAIBees(on: root)
        addDAIDew(on: root)
        addDAIGrass(on: root)
        addDAIButterfly(on: root)
        addDAIStone(on: root)
        addDAISoil(on: root)
        addDAICloth(on: root)
        addDAIBase(on: root)
        addDAIShadow(on: root)
        polishSoftDeadBlowMossCrestMaterials(on: root)
    }

    private static func addDAIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDAIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDAIBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softDeadBlowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDAIStems(on root: SCNNode) {
        if root.childNode(withName: "htDAIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDAIStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softDeadBlowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDAILeaves(on root: SCNNode) {
        if root.childNode(withName: "htDAILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDAILeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softDeadBlowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDAIBees(on root: SCNNode) {
        if root.childNode(withName: "htDAIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDAIBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softDeadBlowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDAIDew(on root: SCNNode) {
        if root.childNode(withName: "htDAIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDAIDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softDeadBlowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDAIGrass(on root: SCNNode) {
        if root.childNode(withName: "htDAIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDAIGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softDeadBlowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDAIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDAIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDAIButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softDeadBlowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDAIStone(on root: SCNNode) {
        if root.childNode(withName: "htDAIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDAIStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softDeadBlowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDAISoil(on root: SCNNode) {
        if root.childNode(withName: "htDAISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDAISoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softDeadBlowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDAICloth(on root: SCNNode) {
        if root.childNode(withName: "htDAICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDAICloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softDeadBlowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDAIBase(on root: SCNNode) {
        if root.childNode(withName: "htDAIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDAIBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softDeadBlowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDAIShadow(on root: SCNNode) {
        if root.childNode(withName: "htDAIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDAIShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softDeadBlowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDeadBlowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
