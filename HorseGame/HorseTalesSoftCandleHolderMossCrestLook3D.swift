import SceneKit
import UIKit

/// Soft HT SoftCandleHolderMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCandleHolderMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDWOBlooms(on: root)
        addDWOStems(on: root)
        addDWOLeaves(on: root)
        addDWOBees(on: root)
        addDWODew(on: root)
        addDWOGrass(on: root)
        addDWOButterfly(on: root)
        addDWOStone(on: root)
        addDWOSoil(on: root)
        addDWOCloth(on: root)
        addDWOBase(on: root)
        addDWOShadow(on: root)
        polishSoftCandleHolderMossCrestMaterials(on: root)
    }

    private static func addDWOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDWOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWOBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softCandleHolderMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDWOStems(on root: SCNNode) {
        if root.childNode(withName: "htDWOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWOStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softCandleHolderMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDWOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDWOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWOLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softCandleHolderMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDWOBees(on root: SCNNode) {
        if root.childNode(withName: "htDWOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWOBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softCandleHolderMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDWODew(on root: SCNNode) {
        if root.childNode(withName: "htDWODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWODew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softCandleHolderMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDWOGrass(on root: SCNNode) {
        if root.childNode(withName: "htDWOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWOGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softCandleHolderMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDWOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDWOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWOButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softCandleHolderMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDWOStone(on root: SCNNode) {
        if root.childNode(withName: "htDWOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWOStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softCandleHolderMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDWOSoil(on root: SCNNode) {
        if root.childNode(withName: "htDWOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWOSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCandleHolderMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDWOCloth(on root: SCNNode) {
        if root.childNode(withName: "htDWOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWOCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCandleHolderMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDWOBase(on root: SCNNode) {
        if root.childNode(withName: "htDWOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWOBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCandleHolderMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDWOShadow(on root: SCNNode) {
        if root.childNode(withName: "htDWOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWOShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCandleHolderMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCandleHolderMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
