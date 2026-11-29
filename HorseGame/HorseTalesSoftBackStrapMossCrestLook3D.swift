import SceneKit
import UIKit

/// Soft HT SoftBackStrapMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBackStrapMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBXZBlooms(on: root)
        addBXZStems(on: root)
        addBXZLeaves(on: root)
        addBXZBees(on: root)
        addBXZDew(on: root)
        addBXZGrass(on: root)
        addBXZButterfly(on: root)
        addBXZStone(on: root)
        addBXZSoil(on: root)
        addBXZCloth(on: root)
        addBXZBase(on: root)
        addBXZShadow(on: root)
        polishSoftBackStrapMossCrestMaterials(on: root)
    }

    private static func addBXZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBXZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXZBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softBackStrapMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBXZStems(on root: SCNNode) {
        if root.childNode(withName: "htBXZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXZStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softBackStrapMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBXZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBXZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXZLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softBackStrapMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBXZBees(on root: SCNNode) {
        if root.childNode(withName: "htBXZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXZBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softBackStrapMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBXZDew(on root: SCNNode) {
        if root.childNode(withName: "htBXZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXZDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softBackStrapMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBXZGrass(on root: SCNNode) {
        if root.childNode(withName: "htBXZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXZGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softBackStrapMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBXZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBXZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXZButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softBackStrapMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBXZStone(on root: SCNNode) {
        if root.childNode(withName: "htBXZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXZStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softBackStrapMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBXZSoil(on root: SCNNode) {
        if root.childNode(withName: "htBXZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXZSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBackStrapMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBXZCloth(on root: SCNNode) {
        if root.childNode(withName: "htBXZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXZCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBackStrapMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBXZBase(on root: SCNNode) {
        if root.childNode(withName: "htBXZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXZBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBackStrapMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBXZShadow(on root: SCNNode) {
        if root.childNode(withName: "htBXZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXZShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBackStrapMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBackStrapMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
