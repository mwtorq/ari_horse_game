import SceneKit
import UIKit

/// Soft HT SoftCrupperStrapMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCrupperStrapMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBXXBlooms(on: root)
        addBXXStems(on: root)
        addBXXLeaves(on: root)
        addBXXBees(on: root)
        addBXXDew(on: root)
        addBXXGrass(on: root)
        addBXXButterfly(on: root)
        addBXXStone(on: root)
        addBXXSoil(on: root)
        addBXXCloth(on: root)
        addBXXBase(on: root)
        addBXXShadow(on: root)
        polishSoftCrupperStrapMossCrestMaterials(on: root)
    }

    private static func addBXXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBXXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXXBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softCrupperStrapMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBXXStems(on root: SCNNode) {
        if root.childNode(withName: "htBXXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXXStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softCrupperStrapMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBXXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBXXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXXLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softCrupperStrapMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBXXBees(on root: SCNNode) {
        if root.childNode(withName: "htBXXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXXBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softCrupperStrapMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBXXDew(on root: SCNNode) {
        if root.childNode(withName: "htBXXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXXDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softCrupperStrapMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBXXGrass(on root: SCNNode) {
        if root.childNode(withName: "htBXXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXXGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softCrupperStrapMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBXXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBXXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXXButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softCrupperStrapMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBXXStone(on root: SCNNode) {
        if root.childNode(withName: "htBXXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXXStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softCrupperStrapMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBXXSoil(on root: SCNNode) {
        if root.childNode(withName: "htBXXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXXSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCrupperStrapMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBXXCloth(on root: SCNNode) {
        if root.childNode(withName: "htBXXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXXCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCrupperStrapMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBXXBase(on root: SCNNode) {
        if root.childNode(withName: "htBXXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXXBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCrupperStrapMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBXXShadow(on root: SCNNode) {
        if root.childNode(withName: "htBXXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXXShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCrupperStrapMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCrupperStrapMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
