import SceneKit
import UIKit

/// Soft HT SoftHolyBasilCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHolyBasilCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHobBlooms(on: root)
        addHobStems(on: root)
        addHobLeaves(on: root)
        addHobBees(on: root)
        addHobDew(on: root)
        addHobGrass(on: root)
        addHobButterfly(on: root)
        addHobStone(on: root)
        addHobSoil(on: root)
        addHobCloth(on: root)
        addHobBase(on: root)
        addHobShadow(on: root)
        polishSoftHolyBasilCrestMaterials(on: root)
    }

    private static func addHobBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHobBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHobBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softHolyBasilCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHobStems(on root: SCNNode) {
        if root.childNode(withName: "htHobStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHobStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softHolyBasilCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHobLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHobLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHobLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softHolyBasilCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHobBees(on root: SCNNode) {
        if root.childNode(withName: "htHobBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHobBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softHolyBasilCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHobDew(on root: SCNNode) {
        if root.childNode(withName: "htHobDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHobDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softHolyBasilCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHobGrass(on root: SCNNode) {
        if root.childNode(withName: "htHobGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHobGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softHolyBasilCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHobButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHobButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHobButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softHolyBasilCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHobStone(on root: SCNNode) {
        if root.childNode(withName: "htHobStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHobStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softHolyBasilCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHobSoil(on root: SCNNode) {
        if root.childNode(withName: "htHobSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHobSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softHolyBasilCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHobCloth(on root: SCNNode) {
        if root.childNode(withName: "htHobCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHobCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softHolyBasilCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHobBase(on root: SCNNode) {
        if root.childNode(withName: "htHobBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHobBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softHolyBasilCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHobShadow(on root: SCNNode) {
        if root.childNode(withName: "htHobShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHobShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softHolyBasilCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHolyBasilCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
