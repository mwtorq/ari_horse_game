import SceneKit
import UIKit

/// Soft HT SoftStirrupAngleMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStirrupAngleMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHXLBlooms(on: root)
        addHXLStems(on: root)
        addHXLLeaves(on: root)
        addHXLBees(on: root)
        addHXLDew(on: root)
        addHXLGrass(on: root)
        addHXLButterfly(on: root)
        addHXLStone(on: root)
        addHXLSoil(on: root)
        addHXLCloth(on: root)
        addHXLBase(on: root)
        addHXLShadow(on: root)
        polishSoftStirrupAngleMossCrestMaterials(on: root)
    }

    private static func addHXLBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHXLBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXLBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softStirrupAngleMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHXLStems(on root: SCNNode) {
        if root.childNode(withName: "htHXLStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXLStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softStirrupAngleMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHXLLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHXLLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXLLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softStirrupAngleMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHXLBees(on root: SCNNode) {
        if root.childNode(withName: "htHXLBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXLBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softStirrupAngleMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHXLDew(on root: SCNNode) {
        if root.childNode(withName: "htHXLDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXLDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softStirrupAngleMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHXLGrass(on root: SCNNode) {
        if root.childNode(withName: "htHXLGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXLGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softStirrupAngleMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHXLButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHXLButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXLButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softStirrupAngleMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHXLStone(on root: SCNNode) {
        if root.childNode(withName: "htHXLStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXLStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softStirrupAngleMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHXLSoil(on root: SCNNode) {
        if root.childNode(withName: "htHXLSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXLSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softStirrupAngleMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHXLCloth(on root: SCNNode) {
        if root.childNode(withName: "htHXLCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXLCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softStirrupAngleMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHXLBase(on root: SCNNode) {
        if root.childNode(withName: "htHXLBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXLBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softStirrupAngleMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHXLShadow(on root: SCNNode) {
        if root.childNode(withName: "htHXLShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXLShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softStirrupAngleMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStirrupAngleMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
