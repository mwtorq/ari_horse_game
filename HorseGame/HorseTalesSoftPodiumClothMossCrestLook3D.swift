import SceneKit
import UIKit

/// Soft HT SoftPodiumClothMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPodiumClothMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIYZBlooms(on: root)
        addIYZStems(on: root)
        addIYZLeaves(on: root)
        addIYZBees(on: root)
        addIYZDew(on: root)
        addIYZGrass(on: root)
        addIYZButterfly(on: root)
        addIYZStone(on: root)
        addIYZSoil(on: root)
        addIYZCloth(on: root)
        addIYZBase(on: root)
        addIYZShadow(on: root)
        polishSoftPodiumClothMossCrestMaterials(on: root)
    }

    private static func addIYZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIYZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYZBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softPodiumClothMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIYZStems(on root: SCNNode) {
        if root.childNode(withName: "htIYZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYZStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softPodiumClothMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIYZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIYZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYZLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softPodiumClothMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIYZBees(on root: SCNNode) {
        if root.childNode(withName: "htIYZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYZBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softPodiumClothMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIYZDew(on root: SCNNode) {
        if root.childNode(withName: "htIYZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYZDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softPodiumClothMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIYZGrass(on root: SCNNode) {
        if root.childNode(withName: "htIYZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYZGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softPodiumClothMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIYZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIYZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYZButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softPodiumClothMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIYZStone(on root: SCNNode) {
        if root.childNode(withName: "htIYZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYZStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softPodiumClothMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIYZSoil(on root: SCNNode) {
        if root.childNode(withName: "htIYZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYZSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softPodiumClothMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIYZCloth(on root: SCNNode) {
        if root.childNode(withName: "htIYZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYZCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softPodiumClothMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIYZBase(on root: SCNNode) {
        if root.childNode(withName: "htIYZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYZBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softPodiumClothMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIYZShadow(on root: SCNNode) {
        if root.childNode(withName: "htIYZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYZShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softPodiumClothMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPodiumClothMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
