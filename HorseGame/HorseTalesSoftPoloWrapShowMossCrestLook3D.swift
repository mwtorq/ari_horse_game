import SceneKit
import UIKit

/// Soft HT SoftPoloWrapShowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPoloWrapShowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFZXBlooms(on: root)
        addFZXStems(on: root)
        addFZXLeaves(on: root)
        addFZXBees(on: root)
        addFZXDew(on: root)
        addFZXGrass(on: root)
        addFZXButterfly(on: root)
        addFZXStone(on: root)
        addFZXSoil(on: root)
        addFZXCloth(on: root)
        addFZXBase(on: root)
        addFZXShadow(on: root)
        polishSoftPoloWrapShowMossCrestMaterials(on: root)
    }

    private static func addFZXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFZXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZXBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softPoloWrapShowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFZXStems(on root: SCNNode) {
        if root.childNode(withName: "htFZXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZXStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softPoloWrapShowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFZXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFZXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZXLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softPoloWrapShowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFZXBees(on root: SCNNode) {
        if root.childNode(withName: "htFZXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZXBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softPoloWrapShowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFZXDew(on root: SCNNode) {
        if root.childNode(withName: "htFZXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZXDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softPoloWrapShowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFZXGrass(on root: SCNNode) {
        if root.childNode(withName: "htFZXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZXGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softPoloWrapShowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFZXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFZXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZXButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softPoloWrapShowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFZXStone(on root: SCNNode) {
        if root.childNode(withName: "htFZXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZXStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softPoloWrapShowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFZXSoil(on root: SCNNode) {
        if root.childNode(withName: "htFZXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZXSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPoloWrapShowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFZXCloth(on root: SCNNode) {
        if root.childNode(withName: "htFZXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZXCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPoloWrapShowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFZXBase(on root: SCNNode) {
        if root.childNode(withName: "htFZXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZXBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPoloWrapShowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFZXShadow(on root: SCNNode) {
        if root.childNode(withName: "htFZXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZXShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPoloWrapShowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPoloWrapShowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
