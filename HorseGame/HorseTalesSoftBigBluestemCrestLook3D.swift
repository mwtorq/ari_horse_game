import SceneKit
import UIKit

/// Soft HT SoftBigBluestemCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBigBluestemCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBbuBlooms(on: root)
        addBbuStems(on: root)
        addBbuLeaves(on: root)
        addBbuBees(on: root)
        addBbuDew(on: root)
        addBbuGrass(on: root)
        addBbuButterfly(on: root)
        addBbuStone(on: root)
        addBbuSoil(on: root)
        addBbuCloth(on: root)
        addBbuBase(on: root)
        addBbuShadow(on: root)
        polishSoftBigBluestemCrestMaterials(on: root)
    }

    private static func addBbuBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBbuBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBbuBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softBigBluestemCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBbuStems(on root: SCNNode) {
        if root.childNode(withName: "htBbuStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBbuStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softBigBluestemCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBbuLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBbuLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBbuLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softBigBluestemCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBbuBees(on root: SCNNode) {
        if root.childNode(withName: "htBbuBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBbuBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softBigBluestemCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBbuDew(on root: SCNNode) {
        if root.childNode(withName: "htBbuDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBbuDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softBigBluestemCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBbuGrass(on root: SCNNode) {
        if root.childNode(withName: "htBbuGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBbuGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softBigBluestemCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBbuButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBbuButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBbuButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softBigBluestemCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBbuStone(on root: SCNNode) {
        if root.childNode(withName: "htBbuStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBbuStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softBigBluestemCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBbuSoil(on root: SCNNode) {
        if root.childNode(withName: "htBbuSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBbuSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBigBluestemCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBbuCloth(on root: SCNNode) {
        if root.childNode(withName: "htBbuCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBbuCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBigBluestemCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBbuBase(on root: SCNNode) {
        if root.childNode(withName: "htBbuBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBbuBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBigBluestemCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBbuShadow(on root: SCNNode) {
        if root.childNode(withName: "htBbuShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBbuShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBigBluestemCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBigBluestemCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
