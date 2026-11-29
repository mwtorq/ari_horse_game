import SceneKit
import UIKit

/// Soft HT SoftStemwareRackMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStemwareRackMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDVZBlooms(on: root)
        addDVZStems(on: root)
        addDVZLeaves(on: root)
        addDVZBees(on: root)
        addDVZDew(on: root)
        addDVZGrass(on: root)
        addDVZButterfly(on: root)
        addDVZStone(on: root)
        addDVZSoil(on: root)
        addDVZCloth(on: root)
        addDVZBase(on: root)
        addDVZShadow(on: root)
        polishSoftStemwareRackMossCrestMaterials(on: root)
    }

    private static func addDVZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDVZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVZBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softStemwareRackMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDVZStems(on root: SCNNode) {
        if root.childNode(withName: "htDVZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVZStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softStemwareRackMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDVZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDVZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVZLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softStemwareRackMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDVZBees(on root: SCNNode) {
        if root.childNode(withName: "htDVZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVZBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softStemwareRackMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDVZDew(on root: SCNNode) {
        if root.childNode(withName: "htDVZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVZDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softStemwareRackMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDVZGrass(on root: SCNNode) {
        if root.childNode(withName: "htDVZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVZGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softStemwareRackMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDVZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDVZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVZButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softStemwareRackMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDVZStone(on root: SCNNode) {
        if root.childNode(withName: "htDVZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVZStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softStemwareRackMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDVZSoil(on root: SCNNode) {
        if root.childNode(withName: "htDVZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVZSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softStemwareRackMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDVZCloth(on root: SCNNode) {
        if root.childNode(withName: "htDVZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVZCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softStemwareRackMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDVZBase(on root: SCNNode) {
        if root.childNode(withName: "htDVZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVZBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softStemwareRackMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDVZShadow(on root: SCNNode) {
        if root.childNode(withName: "htDVZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVZShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softStemwareRackMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStemwareRackMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
