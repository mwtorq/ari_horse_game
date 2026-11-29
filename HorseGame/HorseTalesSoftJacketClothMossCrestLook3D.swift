import SceneKit
import UIKit

/// Soft HT SoftJacketClothMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftJacketClothMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIJCBlooms(on: root)
        addIJCStems(on: root)
        addIJCLeaves(on: root)
        addIJCBees(on: root)
        addIJCDew(on: root)
        addIJCGrass(on: root)
        addIJCButterfly(on: root)
        addIJCStone(on: root)
        addIJCSoil(on: root)
        addIJCCloth(on: root)
        addIJCBase(on: root)
        addIJCShadow(on: root)
        polishSoftJacketClothMossCrestMaterials(on: root)
    }

    private static func addIJCBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIJCBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJCBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softJacketClothMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIJCStems(on root: SCNNode) {
        if root.childNode(withName: "htIJCStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJCStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softJacketClothMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIJCLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIJCLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJCLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softJacketClothMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIJCBees(on root: SCNNode) {
        if root.childNode(withName: "htIJCBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJCBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softJacketClothMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIJCDew(on root: SCNNode) {
        if root.childNode(withName: "htIJCDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJCDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softJacketClothMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIJCGrass(on root: SCNNode) {
        if root.childNode(withName: "htIJCGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJCGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softJacketClothMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIJCButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIJCButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJCButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softJacketClothMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIJCStone(on root: SCNNode) {
        if root.childNode(withName: "htIJCStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJCStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softJacketClothMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIJCSoil(on root: SCNNode) {
        if root.childNode(withName: "htIJCSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJCSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softJacketClothMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIJCCloth(on root: SCNNode) {
        if root.childNode(withName: "htIJCCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJCCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softJacketClothMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIJCBase(on root: SCNNode) {
        if root.childNode(withName: "htIJCBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJCBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softJacketClothMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIJCShadow(on root: SCNNode) {
        if root.childNode(withName: "htIJCShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJCShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softJacketClothMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftJacketClothMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
