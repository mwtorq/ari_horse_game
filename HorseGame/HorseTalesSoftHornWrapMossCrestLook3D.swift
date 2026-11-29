import SceneKit
import UIKit

/// Soft HT SoftHornWrapMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHornWrapMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBUXBlooms(on: root)
        addBUXStems(on: root)
        addBUXLeaves(on: root)
        addBUXBees(on: root)
        addBUXDew(on: root)
        addBUXGrass(on: root)
        addBUXButterfly(on: root)
        addBUXStone(on: root)
        addBUXSoil(on: root)
        addBUXCloth(on: root)
        addBUXBase(on: root)
        addBUXShadow(on: root)
        polishSoftHornWrapMossCrestMaterials(on: root)
    }

    private static func addBUXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBUXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUXBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softHornWrapMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBUXStems(on root: SCNNode) {
        if root.childNode(withName: "htBUXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUXStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softHornWrapMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBUXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBUXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUXLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softHornWrapMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBUXBees(on root: SCNNode) {
        if root.childNode(withName: "htBUXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUXBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softHornWrapMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBUXDew(on root: SCNNode) {
        if root.childNode(withName: "htBUXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUXDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softHornWrapMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBUXGrass(on root: SCNNode) {
        if root.childNode(withName: "htBUXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUXGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softHornWrapMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBUXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBUXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUXButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softHornWrapMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBUXStone(on root: SCNNode) {
        if root.childNode(withName: "htBUXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUXStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softHornWrapMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBUXSoil(on root: SCNNode) {
        if root.childNode(withName: "htBUXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUXSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softHornWrapMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBUXCloth(on root: SCNNode) {
        if root.childNode(withName: "htBUXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUXCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softHornWrapMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBUXBase(on root: SCNNode) {
        if root.childNode(withName: "htBUXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUXBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softHornWrapMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBUXShadow(on root: SCNNode) {
        if root.childNode(withName: "htBUXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUXShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softHornWrapMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHornWrapMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
