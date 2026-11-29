import SceneKit
import UIKit

/// Soft HT SoftStableRugMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStableRugMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBTPBlooms(on: root)
        addBTPStems(on: root)
        addBTPLeaves(on: root)
        addBTPBees(on: root)
        addBTPDew(on: root)
        addBTPGrass(on: root)
        addBTPButterfly(on: root)
        addBTPStone(on: root)
        addBTPSoil(on: root)
        addBTPCloth(on: root)
        addBTPBase(on: root)
        addBTPShadow(on: root)
        polishSoftStableRugMossCrestMaterials(on: root)
    }

    private static func addBTPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBTPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTPBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softStableRugMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBTPStems(on root: SCNNode) {
        if root.childNode(withName: "htBTPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTPStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softStableRugMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBTPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBTPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTPLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softStableRugMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBTPBees(on root: SCNNode) {
        if root.childNode(withName: "htBTPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTPBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softStableRugMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBTPDew(on root: SCNNode) {
        if root.childNode(withName: "htBTPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTPDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softStableRugMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBTPGrass(on root: SCNNode) {
        if root.childNode(withName: "htBTPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTPGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softStableRugMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBTPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBTPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTPButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softStableRugMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBTPStone(on root: SCNNode) {
        if root.childNode(withName: "htBTPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTPStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softStableRugMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBTPSoil(on root: SCNNode) {
        if root.childNode(withName: "htBTPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTPSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softStableRugMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBTPCloth(on root: SCNNode) {
        if root.childNode(withName: "htBTPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTPCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softStableRugMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBTPBase(on root: SCNNode) {
        if root.childNode(withName: "htBTPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTPBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softStableRugMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBTPShadow(on root: SCNNode) {
        if root.childNode(withName: "htBTPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTPShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softStableRugMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStableRugMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
