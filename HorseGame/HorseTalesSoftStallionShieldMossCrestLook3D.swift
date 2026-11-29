import SceneKit
import UIKit

/// Soft HT SoftStallionShieldMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStallionShieldMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGDBBlooms(on: root)
        addGDBStems(on: root)
        addGDBLeaves(on: root)
        addGDBBees(on: root)
        addGDBDew(on: root)
        addGDBGrass(on: root)
        addGDBButterfly(on: root)
        addGDBStone(on: root)
        addGDBSoil(on: root)
        addGDBCloth(on: root)
        addGDBBase(on: root)
        addGDBShadow(on: root)
        polishSoftStallionShieldMossCrestMaterials(on: root)
    }

    private static func addGDBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGDBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDBBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softStallionShieldMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGDBStems(on root: SCNNode) {
        if root.childNode(withName: "htGDBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDBStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softStallionShieldMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGDBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGDBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDBLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softStallionShieldMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGDBBees(on root: SCNNode) {
        if root.childNode(withName: "htGDBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDBBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softStallionShieldMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGDBDew(on root: SCNNode) {
        if root.childNode(withName: "htGDBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDBDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softStallionShieldMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGDBGrass(on root: SCNNode) {
        if root.childNode(withName: "htGDBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDBGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softStallionShieldMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGDBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGDBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDBButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softStallionShieldMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGDBStone(on root: SCNNode) {
        if root.childNode(withName: "htGDBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDBStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softStallionShieldMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGDBSoil(on root: SCNNode) {
        if root.childNode(withName: "htGDBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDBSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softStallionShieldMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGDBCloth(on root: SCNNode) {
        if root.childNode(withName: "htGDBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDBCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softStallionShieldMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGDBBase(on root: SCNNode) {
        if root.childNode(withName: "htGDBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDBBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softStallionShieldMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGDBShadow(on root: SCNNode) {
        if root.childNode(withName: "htGDBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDBShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softStallionShieldMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStallionShieldMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
