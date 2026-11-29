import SceneKit
import UIKit

/// Soft HT SoftStrapBuckleMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStrapBuckleMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKODBlooms(on: root)
        addKODStems(on: root)
        addKODLeaves(on: root)
        addKODBees(on: root)
        addKODDew(on: root)
        addKODGrass(on: root)
        addKODButterfly(on: root)
        addKODStone(on: root)
        addKODSoil(on: root)
        addKODCloth(on: root)
        addKODBase(on: root)
        addKODShadow(on: root)
        polishSoftStrapBuckleMossCrestMaterials(on: root)
    }

    private static func addKODBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKODBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKODBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softStrapBuckleMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKODStems(on root: SCNNode) {
        if root.childNode(withName: "htKODStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKODStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softStrapBuckleMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKODLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKODLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKODLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softStrapBuckleMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKODBees(on root: SCNNode) {
        if root.childNode(withName: "htKODBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKODBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softStrapBuckleMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKODDew(on root: SCNNode) {
        if root.childNode(withName: "htKODDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKODDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softStrapBuckleMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKODGrass(on root: SCNNode) {
        if root.childNode(withName: "htKODGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKODGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softStrapBuckleMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKODButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKODButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKODButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softStrapBuckleMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKODStone(on root: SCNNode) {
        if root.childNode(withName: "htKODStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKODStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softStrapBuckleMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKODSoil(on root: SCNNode) {
        if root.childNode(withName: "htKODSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKODSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softStrapBuckleMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKODCloth(on root: SCNNode) {
        if root.childNode(withName: "htKODCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKODCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softStrapBuckleMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKODBase(on root: SCNNode) {
        if root.childNode(withName: "htKODBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKODBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softStrapBuckleMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKODShadow(on root: SCNNode) {
        if root.childNode(withName: "htKODShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKODShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softStrapBuckleMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStrapBuckleMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
