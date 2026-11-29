import SceneKit
import UIKit

/// Soft HT SoftTongsPickupMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTongsPickupMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEYMBlooms(on: root)
        addEYMStems(on: root)
        addEYMLeaves(on: root)
        addEYMBees(on: root)
        addEYMDew(on: root)
        addEYMGrass(on: root)
        addEYMButterfly(on: root)
        addEYMStone(on: root)
        addEYMSoil(on: root)
        addEYMCloth(on: root)
        addEYMBase(on: root)
        addEYMShadow(on: root)
        polishSoftTongsPickupMossCrestMaterials(on: root)
    }

    private static func addEYMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEYMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYMBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softTongsPickupMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEYMStems(on root: SCNNode) {
        if root.childNode(withName: "htEYMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYMStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softTongsPickupMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEYMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEYMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYMLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softTongsPickupMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEYMBees(on root: SCNNode) {
        if root.childNode(withName: "htEYMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYMBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softTongsPickupMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEYMDew(on root: SCNNode) {
        if root.childNode(withName: "htEYMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYMDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softTongsPickupMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEYMGrass(on root: SCNNode) {
        if root.childNode(withName: "htEYMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYMGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softTongsPickupMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEYMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEYMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYMButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softTongsPickupMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEYMStone(on root: SCNNode) {
        if root.childNode(withName: "htEYMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYMStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softTongsPickupMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEYMSoil(on root: SCNNode) {
        if root.childNode(withName: "htEYMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYMSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softTongsPickupMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEYMCloth(on root: SCNNode) {
        if root.childNode(withName: "htEYMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYMCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softTongsPickupMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEYMBase(on root: SCNNode) {
        if root.childNode(withName: "htEYMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYMBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softTongsPickupMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEYMShadow(on root: SCNNode) {
        if root.childNode(withName: "htEYMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYMShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softTongsPickupMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTongsPickupMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
