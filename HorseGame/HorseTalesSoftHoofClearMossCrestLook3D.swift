import SceneKit
import UIKit

/// Soft HT SoftHoofClearMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHoofClearMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBCQBlooms(on: root)
        addBCQStems(on: root)
        addBCQLeaves(on: root)
        addBCQBees(on: root)
        addBCQDew(on: root)
        addBCQGrass(on: root)
        addBCQButterfly(on: root)
        addBCQStone(on: root)
        addBCQSoil(on: root)
        addBCQCloth(on: root)
        addBCQBase(on: root)
        addBCQShadow(on: root)
        polishSoftHoofClearMossCrestMaterials(on: root)
    }

    private static func addBCQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBCQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCQBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softHoofClearMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBCQStems(on root: SCNNode) {
        if root.childNode(withName: "htBCQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCQStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softHoofClearMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBCQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBCQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCQLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softHoofClearMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBCQBees(on root: SCNNode) {
        if root.childNode(withName: "htBCQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCQBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softHoofClearMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBCQDew(on root: SCNNode) {
        if root.childNode(withName: "htBCQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCQDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softHoofClearMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBCQGrass(on root: SCNNode) {
        if root.childNode(withName: "htBCQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCQGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softHoofClearMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBCQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBCQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCQButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softHoofClearMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBCQStone(on root: SCNNode) {
        if root.childNode(withName: "htBCQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCQStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softHoofClearMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBCQSoil(on root: SCNNode) {
        if root.childNode(withName: "htBCQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCQSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softHoofClearMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBCQCloth(on root: SCNNode) {
        if root.childNode(withName: "htBCQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCQCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softHoofClearMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBCQBase(on root: SCNNode) {
        if root.childNode(withName: "htBCQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCQBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softHoofClearMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBCQShadow(on root: SCNNode) {
        if root.childNode(withName: "htBCQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCQShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softHoofClearMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHoofClearMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
