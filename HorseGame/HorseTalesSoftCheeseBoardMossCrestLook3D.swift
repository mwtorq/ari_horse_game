import SceneKit
import UIKit

/// Soft HT SoftCheeseBoardMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCheeseBoardMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addYbuBlooms(on: root)
        addYbuStems(on: root)
        addYbuLeaves(on: root)
        addYbuBees(on: root)
        addYbuDew(on: root)
        addYbuGrass(on: root)
        addYbuButterfly(on: root)
        addYbuStone(on: root)
        addYbuSoil(on: root)
        addYbuCloth(on: root)
        addYbuBase(on: root)
        addYbuShadow(on: root)
        polishSoftCheeseBoardMossCrestMaterials(on: root)
    }

    private static func addYbuBlooms(on root: SCNNode) {
        if root.childNode(withName: "htYbuBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYbuBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softCheeseBoardMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addYbuStems(on root: SCNNode) {
        if root.childNode(withName: "htYbuStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYbuStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softCheeseBoardMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addYbuLeaves(on root: SCNNode) {
        if root.childNode(withName: "htYbuLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYbuLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softCheeseBoardMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addYbuBees(on root: SCNNode) {
        if root.childNode(withName: "htYbuBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYbuBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softCheeseBoardMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addYbuDew(on root: SCNNode) {
        if root.childNode(withName: "htYbuDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYbuDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softCheeseBoardMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addYbuGrass(on root: SCNNode) {
        if root.childNode(withName: "htYbuGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYbuGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softCheeseBoardMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addYbuButterfly(on root: SCNNode) {
        if root.childNode(withName: "htYbuButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYbuButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softCheeseBoardMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addYbuStone(on root: SCNNode) {
        if root.childNode(withName: "htYbuStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYbuStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softCheeseBoardMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addYbuSoil(on root: SCNNode) {
        if root.childNode(withName: "htYbuSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYbuSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCheeseBoardMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addYbuCloth(on root: SCNNode) {
        if root.childNode(withName: "htYbuCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYbuCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCheeseBoardMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addYbuBase(on root: SCNNode) {
        if root.childNode(withName: "htYbuBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYbuBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCheeseBoardMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addYbuShadow(on root: SCNNode) {
        if root.childNode(withName: "htYbuShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYbuShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCheeseBoardMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCheeseBoardMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
